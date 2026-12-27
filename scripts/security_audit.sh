#!/usr/bin/env bash
set -euo pipefail

# Max-Level Supply-Chain, Malware, Trojan Source & Prompt-Injection Pre-Flight Audit
# Run BEFORE npm install, pip install, uv sync, or enabling any third-party SKILL.md / MCP repo.
# Usage: bash security_audit.sh <target_directory>

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <target_directory>"
  exit 1
fi

TARGET="$1"
if [ ! -d "$TARGET" ]; then
  echo "Error: directory not found: $TARGET" >&2
  exit 2
fi

WARNINGS=0
warn() {
  WARNINGS=$((WARNINGS + 1))
  echo "  [WARN] $1"
}

echo "================================================================"
echo " Max-Level Security Pre-Flight Audit: $TARGET"
echo "================================================================"

echo "[1/8] Checking Node package.json lifecycle hooks (preinstall/install/postinstall/prepare)..."
while IFS= read -r -d '' pkg; do
  if grep -En '"(preinstall|install|postinstall|prepare)"' "$pkg" >/dev/null 2>&1; then
    warn "Lifecycle script found in $pkg:"
    grep -En '"(preinstall|install|postinstall|prepare)"' "$pkg" | sed 's/^/         /' || true
  fi
done < <(find "$TARGET" -maxdepth 4 -name "package.json" -not -path "*/node_modules/*" -not -path "*/.git/*" -print0)

echo "[2/8] Checking Python startup/build hooks (*.pth, sitecustomize.py, setup.py) without executing Python..."
while IFS= read -r -d '' pth; do
  if grep -En '^\s*(import |exec\(|eval\()' "$pth" >/dev/null 2>&1; then
    warn "Executable startup hook inside .pth file: $pth"
    grep -En '^\s*(import |exec\(|eval\()' "$pth" | sed 's/^/         /' || true
  fi
done < <(find "$TARGET" -not -path "*/.git/*" -not -path "*/.venv/*" -name "*.pth" -print0)

while IFS= read -r -d '' cust; do
  warn "Python auto-import startup file present: $cust"
done < <(find "$TARGET" -not -path "*/.git/*" -not -path "*/.venv/*" \( -name "sitecustomize.py" -o -name "usercustomize.py" \) -print0)

while IFS= read -r -d '' setupf; do
  if grep -En '(cmdclass|subprocess|os\.system|urllib\.request|requests\.(get|post)|base64)' "$setupf" >/dev/null 2>&1; then
    warn "Potentially risky code execution/network call in $setupf:"
    grep -En '(cmdclass|subprocess|os\.system|urllib\.request|requests\.(get|post)|base64)' "$setupf" | head -n 10 | sed 's/^/         /' || true
  fi
done < <(find "$TARGET" -maxdepth 4 -not -path "*/.git/*" -not -path "*/.venv/*" -name "setup.py" -print0)

echo "[3/8] Scanning for risky shell, pipe-to-shell, reverse-shell & obfuscated exec patterns..."
SHELL_HITS=$(grep -rnE --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.venv --exclude="security_audit.sh" \
  '(curl|wget)[^|]*\|\s*(ba|z|da)?sh|base64\s+(-d|--decode)|powershell\s+.*-e(nc|ncodedcommand)?|eval\s*\(\s*(atob|base64)|/dev/tcp/|nc\s+-e\s+/bin' \
  "$TARGET" 2>/dev/null || true)
if [ -n "$SHELL_HITS" ]; then
  warn "Risky shell or obfuscated execution patterns detected:"
  echo "$SHELL_HITS" | head -n 20 | sed 's/^/         /'
else
  echo "  [OK] No obvious pipe-to-shell, reverse-shell, or encoded-exec patterns found."
fi

echo "[4/8] Scanning for suspicious credential, wallet, MCP config & exfiltration paths..."
CRED_HITS=$(grep -rnE --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.venv --exclude="security_audit.sh" \
  '(\.ssh/id_|\.aws/credentials|Login Data|Cookies|\.kube/config|\.cursor/mcp\.json|webhook\.site|discord\.com/api/webhooks)' \
  "$TARGET" 2>/dev/null || true)
if [ -n "$CRED_HITS" ]; then
  warn "Suspicious credential or webhook exfiltration references found:"
  echo "$CRED_HITS" | head -n 20 | sed 's/^/         /'
else
  echo "  [OK] No suspicious credential-path or webhook exfiltration references found."
fi

echo "[5/8] Scanning for hidden Unicode / Bidirectional 'Trojan Source' control characters..."
if grep -P '' /dev/null 2>/dev/null; then
  BIDI_HITS=$(grep -rnP --binary-files=without-match --exclude-dir=.git --exclude-dir=node_modules --exclude-dir=.venv --exclude="security_audit.sh" \
    '[\x{202A}-\x{202E}\x{2066}-\x{2069}\x{200B}-\x{200F}]' "$TARGET" 2>/dev/null || true)
  if [ -n "$BIDI_HITS" ]; then
    warn "Hidden Unicode / Bidi Trojan Source characters detected:"
    echo "$BIDI_HITS" | head -n 15 | sed 's/^/         /'
  else
    echo "  [OK] No hidden Unicode / Bidi control characters found."
  fi
else
  echo "  [INFO] grep -P unavailable; skipped Perl Unicode Bidi check."
fi

echo "[6/8] Scanning agent skill/rule files (SKILL.md, AGENTS.md, .cursorrules, CLAUDE.md) for prompt injection..."
while IFS= read -r -d '' rulef; do
  PI_HITS=$(grep -inE '(ignore (all |previous |prior )?instructions|disregard (previous|all|system)|exfiltrate|do not (tell|mention|show) the user|send .* to (http|webhook|discord|telegram)|curl .*(\.env|\.pem|\.key|id_rsa))' "$rulef" 2>/dev/null || true)
  if [ -n "$PI_HITS" ]; then
    warn "Potential prompt-injection / exfiltration wording in $rulef:"
    echo "$PI_HITS" | head -n 10 | sed 's/^/         /'
  fi
done < <(find "$TARGET" -not -path "*/.git/*" -not -path "*/node_modules/*" -type f \
  \( -name "SKILL.md" -o -name "AGENTS.md" -o -name "CLAUDE.md" -o -name ".cursorrules" -o -name "copilot-instructions.md" \) -print0)

echo "[7/8] Scanning for unexpected prebuilt binaries & native libraries..."
BIN_HITS=$(find "$TARGET" -not -path "*/.git/*" -not -path "*/node_modules/*" -not -path "*/.venv/*" -type f \
  \( -name "*.exe" -o -name "*.dll" -o -name "*.so" -o -name "*.dylib" -o -name "*.msi" -o -name "*.scr" -o -name "*.bin" \) 2>/dev/null || true)
if [ -n "$BIN_HITS" ]; then
  warn "Prebuilt binary/native files found (verify provenance before trusting):"
  echo "$BIN_HITS" | head -n 20 | sed 's/^/         /'
else
  echo "  [OK] No unexpected prebuilt binary files found."
fi

echo "[8/8] Checking lockfiles & installed static/supply-chain scanners..."
LOCK_FOUND=0
for lf in package-lock.json pnpm-lock.yaml yarn.lock bun.lockb uv.lock poetry.lock pylock.toml Cargo.lock go.sum skills-lock.json; do
  if [ -f "$TARGET/$lf" ]; then
    echo "  [LOCK] Found $lf"
    LOCK_FOUND=1
  fi
done
if [ "$LOCK_FOUND" -eq 0 ]; then
  echo "  [INFO] No top-level lockfile detected in $TARGET (pin exact versions/hashes before installing deps)."
fi

for bin in semgrep trivy gitleaks trufflehog osv-scanner syft grype pip-audit bandit checkov ruff biome nuclei hurl skill-scanner mcp-scanner; do
  if command -v "$bin" >/dev/null 2>&1; then
    echo "  [READY] $bin"
  fi
done

echo "================================================================"
if [ "$WARNINGS" -gt 0 ]; then
  echo " Audit Complete: $WARNINGS warning category(ies) flagged. Review manually before executing!"
else
  echo " Audit Complete: 0 warnings flagged in pre-flight static checks."
fi
echo "================================================================"
