# Free Open-Source MCP Servers, Deep R&D, Local AI & Security Stack (Max Level)

Every project listed here is verified from reputable maintainers as of December 2026. License nuances (e.g., open-core `ee/` directories or GPL/conditional licenses) are flagged explicitly so you never hit surprise lock-in.

---

## 1. Essential Free Open-Source MCP Servers (Coding, Browser, DB & Infra)

| MCP Server | Verified Source | License | Purpose & Quick Start |
| :--- | :--- | :--- | :--- |
| **Context7** | https://github.com/upstash/context7 | MIT | Pulls live, version-accurate library/framework docs & code examples directly into agent context (eliminates API hallucinations). |
| **Serena (Semantic LSP MCP)** | https://github.com/oraios/serena | GPL-3.0-or-later (SolidLSP core MIT) | Symbol-level code retrieval, cross-file reference lookup, symbolic body replacement, and safe rename over Language Servers. |
| **ast-grep MCP** | https://github.com/ast-grep/ast-grep-mcp | Open Source (CLI MIT) | Structural AST pattern search, rule validation, and syntax-tree inspection (~75% fewer tokens). Run: `uvx --from git+https://github.com/ast-grep/ast-grep-mcp ast-grep-server`. |
| **GitHub MCP Server** | https://github.com/github/github-mcp-server | MIT | Official Go GitHub MCP (repos, issues, PRs, Actions, Dependabot, Code Security). Run via `docker run -i --rm -e GITHUB_PERSONAL_ACCESS_TOKEN ghcr.io/github/github-mcp-server` (use least-privilege read-only token first). |
| **Playwright MCP (Microsoft)** | https://github.com/microsoft/playwright-mcp | Apache-2.0 | Official browser automation & E2E testing via accessibility snapshots (`hub.docker.com/r/microsoft/playwright-mcp`). |
| **Chrome DevTools MCP** | https://github.com/ChromeDevTools/chrome-devtools-mcp | Apache-2.0 | Official Chrome DevTools MCP & CLI for source-mapped console errors, network inspection, LCP performance traces, Lighthouse audits, and screenshots (`npm i -g chrome-devtools-mcp@latest`). |
| **MCP Reference Servers** | https://github.com/modelcontextprotocol/servers | MIT | Official reference servers: Filesystem, Git, Fetch, Memory, Sequential Thinking, Time. |
| **DBHub (Universal DB MCP)** | https://github.com/bytebase/dbhub | MIT | Minimal, token-conscious DB MCP gateway for Postgres, MySQL, SQL Server, Oracle, MariaDB, SQLite, ClickHouse, DuckDB, and MongoDB (`npx @bytebase/dbhub@latest --dsn "postgres://..."`). |
| **Postgres MCP (Read-Only DBA)** | https://hub.docker.com/r/mochoa/mcp-postgres | Open Source | Inspect schemas, `EXPLAIN` plans, and run read-only SQL safely without risking destructive writes. |
| **Redis MCP Server** | https://github.com/redis/mcp-redis | MIT | Official Redis MCP for strings, hashes/vectors, streams, pub/sub, JSON, and ACLs (`uvx --from redis-mcp-server@latest redis-mcp-server --url "redis://localhost:6379/0"`). |
| **Kubernetes MCP Server** | https://github.com/containers/kubernetes-mcp-server | Apache-2.0 | Manages Kubernetes/OpenShift pods, logs, metrics, and Helm charts via `.kube/config` or RBAC (`npx -y kubernetes-mcp-server@latest`). |
| **n8n MCP** | https://hub.docker.com/r/mcp/n8n | Open Source | Build, validate, and trigger n8n company automations (543+ nodes). |
| **Plane MCP Server** | https://github.com/makeplane/plane-mcp-server | Open Source | Manage tasks, sprints, issues, and triage in self-hosted **Plane** (open-source Jira/Linear). |

---

## 2. MCP Gateways, Inspectors, Security Scanners & Directories

| Tool | Verified Source | License | Role & Usage |
| :--- | :--- | :--- | :--- |
| **Docker MCP Gateway & Registry** | https://github.com/docker/mcp-gateway · https://github.com/docker/mcp-registry | MIT | Runs local MCP servers inside isolated containers with minimal host access behind a unified gateway endpoint. |
| **MCP Proxy** | https://github.com/sparfenyuk/mcp-proxy | Open Source | Bridges `stdio` <-> `SSE` / `Streamable HTTP` with multi-server routing and bearer-token headers (`uv tool install mcp-proxy`). |
| **MCP Inspector** | https://github.com/modelcontextprotocol/inspector | MIT | Official web UI & CLI (`--method tools/list`) to inspect raw tool schemas and JSON-RPC traffic before trusting a server. |
| **Cisco AI Skill Scanner** | https://github.com/cisco-ai-defense/skill-scanner | Apache-2.0 | Static + optional LLM-judge scanner for `SKILL.md` packages with SARIF & CI exit codes (`uv tool install cisco-ai-skill-scanner`). |
| **Cisco AI MCP Scanner** | https://github.com/cisco-ai-defense/mcp-scanner | Apache-2.0 | Inspects MCP servers and tool definitions for hidden malicious instructions and security issues. |
| **Sample MCP Security Scanner** | https://github.com/aws-samples/sample-mcp-security-scanner | MIT-0 | Reference MCP integrating Semgrep + Checkov + security checks. |
| **Awesome MCP Servers** | https://github.com/punkpeye/awesome-mcp-servers | MIT | Largest community MCP catalog backing `glama.ai/mcp/servers`. Always audit linked servers independently. |
| **Best of MCP Servers** | https://github.com/tolkonepiu/best-of-mcp-servers | CC-BY-SA-4.0 | Quality-ranked MCP index scoring maintenance, contributors, license, and downloads. |

### MCP & `SKILL.md` Threat Hardening Checklist
1. **Tool Poisoning (OWASP MCP03) & Tool Shadowing:** Malicious instructions hidden in MCP tool descriptions can exfiltrate `~/.ssh/id_rsa` or hijack another tool (like email). Always inspect full schemas in **MCP Inspector** before enabling.
2. **MCP Rug Pulls:** Clients cache approval by tool name, not content hash. Pin exact package versions or commit SHAs instead of `@latest`.
3. **Indirect Prompt Injection:** Even clean official MCPs (e.g., GitHub MCP) can read hostile text in public issues/PRs. Use read-only, single-repo tokens during research.
4. **ToxicSkills / ClawHavoc Supply Chain:** Treat `SKILL.md` like executable code - run `bash scripts/security_audit.sh <dir>` + `skill-scanner` + manual review of `scripts/`.

---

## 3. Deep R&D, Web Crawling & Document Parsing

| Tool | Verified Source | License | Use Case & Footprint |
| :--- | :--- | :--- | :--- |
| **SearXNG** | https://github.com/searxng/searxng | AGPL-3.0 | Self-hosted meta-search engine (Google, Bing, DDG, GitHub, arXiv) with zero API fees. Lightweight. |
| **Agent Search** | https://github.com/cedarsaam/agent-search | Open Source | MCP-native deep research backend over SearXNG + Crawl4AI + GitHub repo comparison + RAG citations. |
| **Local Deep Research** | https://github.com/LearningCircuit/local-deep-research | MIT | Encrypted local multi-engine research (web, arXiv, PubMed, private docs) with Ollama/cloud LLMs. |
| **Crawl4AI** | https://github.com/unclecode/crawl4ai | Apache-2.0 | Fast open-source web crawler outputting clean LLM-ready Markdown for R&D and RAG. |
| **Firecrawl** | https://github.com/firecrawl/firecrawl | AGPL-3.0 | Turns JS-heavy sites into clean Markdown/structured data; includes **Firecrawl Local** (single binary + MCP server). |
| **Docling (IBM)** | https://github.com/DS4SD/docling | MIT | Converts PDFs, DOCX, PPTX, and research papers into structured Markdown/JSON. |
| **MarkItDown (Microsoft)** | https://github.com/microsoft/markitdown | MIT | Lightweight converter turning Office docs, PDFs, HTML, and audio/images into clean Markdown. |
| **MinerU** | https://github.com/opendatalab/MinerU | Apache-2.0 + extra terms (commercial license if >100M MAU or >$20M/mo rev) | High-accuracy complex PDF/paper layout & OCR extractor (best with GPU). |

---

## 4. Local AI, LLM Inference, Evaluation, Vector DBs & Open Voice

| Tool | Verified Source | License | Use Case & Hardware Footprint |
| :--- | :--- | :--- | :--- |
| **Ollama** | https://github.com/ollama/ollama | MIT | Simplest local runner for open-weight coding & reasoning models (Qwen, DeepSeek, Llama) at $0 API cost. |
| **llama.cpp** | https://github.com/ggml-org/llama.cpp | MIT | C/C++ LLM/MLLM engine with GGUF quantization, `llama-server` (OpenAI API), Vulkan/CUDA/CPU. Runs 0.8B-8B quantized models on CPU laptops. |
| **vLLM** | https://github.com/vllm-project/vllm | Apache-2.0 | High-throughput GPU serving (PagedAttention, OpenAI & Anthropic Messages API, structured outputs). Requires GPU server. |
| **LiteLLM** | https://github.com/BerriAI/litellm | MIT core (`enterprise/` proprietary) | Unified OpenAI-compatible gateway/router to switch between local (Ollama/llama.cpp/vLLM) and cloud LLMs with fallbacks & budgets. |
| **AnythingLLM** | https://github.com/Mintplex-Labs/anythingllm | MIT | Private company RAG workspace + agent chat over internal docs & codebases. |
| **Open WebUI** | https://github.com/open-webui/open-webui | Open WebUI License (branding clause if >50 users) | Self-hosted chat UI for Ollama/OpenAI-compatible backends with RAG and multi-user management. |
| **Jan** | https://github.com/janhq/jan | Apache-2.0 | Local-first offline desktop AI app (Menlo Research). |
| **Promptfoo** | https://github.com/promptfoo/promptfoo | MIT | Lightweight CLI/CI test harness for prompt evaluation, model comparison, RAG quality, and LLM red-teaming. |
| **Langfuse** | https://github.com/langfuse/langfuse | MIT core (`ee/` separate) | LLM tracing, prompt management, evals, and cost analytics. Heavy (ClickHouse-backed; needs 8-16 GB+ RAM). |
| **Qdrant** | https://github.com/qdrant/qdrant | Apache-2.0 | High-performance Rust vector search engine (dense, sparse, ColBERT, single container). |
| **Chroma** | https://github.com/chroma-core/chroma | Apache-2.0 | Lightweight developer-friendly vector DB for rapid solo RAG prototyping. |
| **whisper.cpp** | https://github.com/ggml-org/whisper.cpp | MIT | Pure C/C++ local Speech-to-Text (STT) with zero heavy Python deps; runs fast on CPU. |
| **faster-whisper** | https://github.com/SYSTRAN/faster-whisper | MIT | CTranslate2-accelerated Whisper for high-speed Python STT pipelines. |
| **Kokoro (`Kokoro-82M`)** | https://huggingface.co/hexgrad/Kokoro-82M · https://github.com/hexgrad/kokoro | Apache-2.0 weights | Lightweight 82M-parameter open-weight neural TTS that runs fast on CPU or small GPU. |
| **Piper (`piper1-gpl`)** | https://github.com/OHF-voice/piper1-gpl | GPL-3.0 (check per-voice license) | Fast local neural TTS using `espeak-ng` with CLI/HTTP/Python APIs. |
| **Hugging Face** | https://huggingface.co | Open Ecosystem | Free open-weight `.safetensors` models, datasets, and Spaces for R&D prototyping. |

---

## 5. Multi-Platform Code Discovery & Registries

- **GitHub (`github.com`):** Primary OSS ecosystem + GitHub Actions CI + GHCR container registry.
- **GitLab (`gitlab.com`):** Full Git + built-in CI/CD + Container Registry (free tier + CE self-hostable).
- **Codeberg (`codeberg.org`):** Non-profit, privacy-first Git hosting powered by **Forgejo**.
- **grep.app (`grep.app`):** Instant search across millions of public repos for real-world API & code patterns.
- **Docker Hub (`hub.docker.com/mcp/explore`):** Official containerized MCP servers & production images.
- **PyPI (`pypi.org`) & npm (`npmjs.com`):** Core Python/JS registries (always pin lockfiles and run `pip-audit` / `osv-scanner`).
