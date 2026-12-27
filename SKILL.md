---
name: coding-and-development
description: Use this skill (also matching /coding&development) when the user wants to run end-to-end software engineering, deep R&D, system design, frontend/backend/DB development, AI agent orchestration, TDD/E2E/load testing, AppSec/MCP/skill security auditing, CI/CD, self-hosted PaaS deployment, observability, or complete company tech-stack operations using 100% free, open-source, malware-filtered skills, repos, coding agents, and MCP servers across GitHub, GitLab, Codeberg, Hugging Face, Docker Hub, PyPI, npm, Glama, and Smithery.
---
# Max-Level Engineering, R&D & Company Ops (`coding-and-development`)

An end-to-end engineering harness for running a complete solo studio or tech company's online operations - from Deep Research to Spec and Architecture, Full-Stack and AI Build, TDD/E2E/Load QA, Security and Supply-Chain Gate, Zero-Downtime Self-Hosted Deploy, and Lightweight Observability and Company Ops - using 100% free, open-source, malware-filtered tools.

## When to Use

- Building a new full-stack app, SaaS product, API, automation pipeline, or AI agent from scratch.
- Running deep technical R&D, repo comparisons, document parsing, or local LLM/voice prototyping.
- Selecting free, self-hostable open-source replacements for paid SaaS (PaaS, DB, Auth, Monitoring, CRM, Wiki, Mail, Billing, Analytics).
- Auditing third-party GitHub repos, `SKILL.md` packages, or MCP servers for malware, supply-chain traps, and prompt injection before installing them.
- Setting up CI/CD, IaC, containers, testing suites, or zero-downtime VPS deployments.

## Non-Negotiable Engineering & Security Rules

1. **100% Free & Open-Source First:** Prefer OSI-approved OSS licenses (MIT, Apache-2.0, BSD, MPL-2.0, GPL/AGPL) that run locally or self-hosted with zero vendor lock-in. Explicitly flag source-available or open-core `ee/` splits before adopting a tool.
2. **Malware, MCP & Supply-Chain Zero Trust:** Never run unverified repos, `curl | bash` installers, random `.exe` binaries, or unpinned `@latest` packages blindly. Always run `bash scripts/security_audit.sh <dir>` first, inspect `package.json` (`postinstall`), Python `*.pth`/`setup.py`, `Dockerfile`, and `SKILL.md`, and run `cisco-ai-defense/skill-scanner` or `mcp-scanner` on new skills and MCPs.
3. **Spec Before Code (`grill-me` / HLD+LLD):** Clarify requirements, data models, API contracts, RAM/hosting budget, and acceptance criteria before writing implementation code.
4. **Live Docs & AST Over Memory:** Pull current framework/library docs via **Context7** and use **Serena** (LSP) or **ast-grep** for exact symbol-level code navigation instead of guessing deprecated APIs.
5. **Closed-Loop Verification:** Never declare a task done without passing build/typecheck, unit/integration tests (`Vitest`/`pytest`), API tests (`Hurl`/`Bruno`), browser QA (`Playwright`/`Chrome DevTools MCP`), and security scans (`security_audit.sh`, `semgrep`, `trivy`, `osv-scanner`, `gitleaks`/`trufflehog`).
6. **Hardware-Aware Deployment:** Match the stack to available RAM. Never put heavy ClickHouse/Kafka stacks (PostHog, SigNoz, Langfuse, GitLab) on a 2-4 GB VPS or 8 GB non-GPU laptop; use lightweight alternatives (**Beszel**, **Dozzle**, **Umami**, **PocketBase**, **Listmonk**, **llama.cpp**) or offload heavy workloads to cloud CI/Colab.
7. **Compounding Harness Memory:** Whenever a bug, production incident, or agent mistake happens, fix the root cause and add a regression test, linter rule (`Ruff`/`Biome`), or project rule so it cannot repeat.

## Max-Level 8-Stage SDLC Router

| Stage | Objective | Primary Skills, Tools & Reference |
| :--- | :--- | :--- |
| **0. Intake & Context** | Map codebase, pack context, isolate workspace, load rules | `obra/superpowers`, `Jeffallan/claude-skills`, `Repomix`, `Gitingest`, `Serena`, `ast-grep`, `OpenCode`/`Aider`/`Cline`/`goose` -> [sdlc-skills-catalog.md](./references/sdlc-skills-catalog.md) |
| **1. Deep Research & R&D** | Multi-source web/arXiv/PDF/repo research & local AI eval | `SearXNG`, `agent-search`, `Crawl4AI`, `Firecrawl Local`, `Docling`, `MarkItDown`, `llama.cpp`, `Ollama`, `Promptfoo`, `Qdrant` -> [coding-rnd-and-mcps.md](./references/coding-rnd-and-mcps.md) |
| **2. Architecture & DB Design** | HLD/LLD, Clean/DDD boundaries, normalized schemas, vector/OLAP | `tylerpayne/system-design-skill`, `supabase/agent-skills`, `neondatabase/agent-skills`, `prisma/skills`, `pgvector`, `DuckDB`, `Excalidraw` -> [sdlc-skills-catalog.md](./references/sdlc-skills-catalog.md) |
| **3. Full-Stack & AI Build** | Frontend, Backend APIs, Auth, Storage, Payments, Automations | `vercel-labs/agent-skills`, `stripe/ai`, `expo/skills`, `Better Auth`, `Valkey`, `Garage`/`SeaweedFS`, `upstash/context7`, `bytebase/dbhub` -> [sdlc-skills-catalog.md](./references/sdlc-skills-catalog.md) |
| **4. TDD, E2E & Load QA** | RED-GREEN-REFACTOR, API chains, browser/perf/a11y, load tests | `tdd-workflow`, `Vitest`, `pytest`, `microsoft/playwright-mcp`, `chrome-devtools-mcp`, `Bruno`, `Hurl`, `Grafana k6`, `axe-core`, `Lighthouse CI` -> [deployment-security-and-company-ops.md](./references/deployment-security-and-company-ops.md) |
| **5. Security & Malware Gate** | SAST, DAST, SBOM/CVE, secret leaks, MCP/skill supply-chain audit | [scripts/security_audit.sh](./scripts/security_audit.sh), `trailofbits/skills`, `skill-scanner`, `mcp-scanner`, `semgrep`, `trivy`, `osv-scanner`, `trufflehog`, `syft`/`grype`, `checkov`, `nuclei` -> [deployment-security-and-company-ops.md](./references/deployment-security-and-company-ops.md) |
| **6. CI/CD, IaC & Deploy** | Rootless containers, local CI, IaC, zero-downtime self-hosted PaaS | `docker/skills`, `cloudflare/skills`, `hashicorp/agent-skills`, `Coolify`, `Dokploy`, `Kamal`, `Forgejo`, `nektos/act`, `Mise`, `Caddy`/`Traefik`, `OpenBao`, `Headscale` -> [deployment-security-and-company-ops.md](./references/deployment-security-and-company-ops.md) |
| **7. Observability & Company Ops** | Lightweight server/log monitoring, errors, BI, CRM, Mail, Support | `Beszel`, `Dozzle`, `Uptime Kuma`, `GlitchTip`, `VictoriaMetrics`, `Umami`, `Plane`, `Docmost`, `Listmonk`, `Chatwoot`, `Cal.diy`, `Penpot`, `Windmill`, `n8n`, `Twenty` -> [deployment-security-and-company-ops.md](./references/deployment-security-and-company-ops.md) |

## Execution Playbook

1. **New Feature or Product Build:**
   - **Intake & Research:** Pack repo context (`Repomix`) or query symbols (`Serena`), verify current SDK docs (`Context7`, `stripe/ai`, `supabase/agent-skills`, `neondatabase/agent-skills`), and write a crisp spec + schema before coding.
   - **Build & Test (TDD):** Follow RED-GREEN-REFACTOR (`Vitest`/`pytest`), verify HTTP endpoints with `Hurl`/`Bruno`, and inspect UI, console errors, LCP, and a11y via `playwright-mcp` + `chrome-devtools-mcp` + `axe-core`.
   - **Security Gate:** Run `bash scripts/security_audit.sh .` plus `osv-scanner scan source -r .`, `gitleaks`/`trufflehog`, `semgrep`, and `trivy` before merging.
   - **Ship & Monitor:** Test GitHub Actions locally with `nektos/act`, build multi-stage Docker/Podman images, deploy via **Coolify**, **Dokploy**, or **Kamal**, and attach **Beszel**, **Uptime Kuma**, and **GlitchTip**.

2. **Evaluating or Installing Any External Repo, Skill, or MCP Server:**
   - Clone or inspect first without running install hooks.
   - Run `bash scripts/security_audit.sh <dir>` to catch `postinstall` hooks, Python `.pth` exploits, Trojan Source Unicode, prompt injection in `SKILL.md`, and hidden binaries.
   - For skills and MCPs, scan with `cisco-ai-defense/skill-scanner` / `mcp-scanner`, inspect raw tool schemas in `modelcontextprotocol/inspector`, pin exact versions/SHAs, and isolate local MCPs inside `docker/mcp-gateway`.

3. **Production Incidents & Debugging:**
   - Pull live error traces from **GlitchTip** and container logs from **Dozzle** / **Beszel** / **OpenObserve**.
   - Reproduce with a failing unit or `.hurl` test, apply the minimal root-cause fix, re-run the full verification gate, deploy, and record a regression guard.

## Gotchas & 2026 Ecosystem Alerts

- **MinIO Archived (Apr 2026):** Do not start new projects on MinIO (`minio/minio` is archived/read-only). Use **Garage** (AGPL-3.0), **SeaweedFS** (Apache-2.0), or **RustFS** (Apache-2.0) for self-hosted S3 storage.
- **License Traps (Source-Available / Open-Core):** Watch for non-OSI or restricted commercial terms on `Directus` (MSCL 1.0), `Outline` (BSL 1.1), `Airbyte` (ELv2), `Invoice Ninja` (Elastic License), `Open WebUI` (branding clause >50 users), `MinerU` (revenue/MAU cap), and `ee/` folders in `Infisical`, `Dokploy`, `Langfuse`, `Chatwoot`, `PostHog`, `Formbricks`, and `Activepieces`.
- **MCP & Skill Supply-Chain Attacks:** Tool Poisoning (OWASP MCP03), MCP rug pulls (tool descriptions changing after approval), and ToxicSkills (`SKILL.md` prompt injection) are active threats. Always pin hashes/SHAs, inspect full tool descriptions, and never grant broad write tokens to read-only research agents.
- **Small VPS OOM Traps:** Never deploy PostHog (needs 16 GB RAM), GitLab CE (8-16 GB RAM), or full ClickHouse/Elasticsearch stacks on a 2-4 GB VPS. Stick to Tier-1 lightweight tools listed in [deployment-security-and-company-ops.md](./references/deployment-security-and-company-ops.md).