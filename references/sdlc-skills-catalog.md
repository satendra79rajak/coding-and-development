# End-to-End SDLC Skills, Vendor Skills & OSS Coding Agents Catalog (Max Level)

Curated, malware-filtered, actively maintained open-source `SKILL.md` repositories, official vendor skill packs, open-source AI coding agents, and codebase-intelligence tools covering every stage of software engineering.

> **Install Safely:** Use `npx skills add <owner/repo>` (`vercel-labs/skills`, which tracks SHA-256 hashes in `skills-lock.json`) or `agy plugin install <repo>`. Always run `bash scripts/security_audit.sh <dir>` and `cisco-ai-defense/skill-scanner` on third-party skills before enabling them.

---

## 0. Standards, Skill Managers & Master Orchestration

| Name | Repo / Source | License | What It Provides |
| :--- | :--- | :--- | :--- |
| **Agent Skills Specification** | https://agentskills.io/home | Open Standard (LF Projects) | Official open standard defining `SKILL.md` YAML frontmatter, `scripts/`, `references/`, and progressive disclosure across agent clients. |
| **Vercel Skills CLI** | https://github.com/vercel-labs/skills | MIT | Open Agent Skills package manager for installing, discovering, and locking `SKILL.md` packages (`npx skills add <owner/repo>`). |
| **Superpowers** | https://github.com/obra/superpowers | MIT | Brainstorming, specs, subagent-driven development, TDD, systematic debugging (`agy plugin install https://github.com/obra/superpowers`). |
| **Anthropic Agent Skills** | https://github.com/anthropics/skills | Open Source | Official reference skills for coding, documents, testing, and custom skill creation. |
| **alirezarezvani/claude-skills** | https://github.com/alirezarezvani/claude-skills | Open Source | 410+ skills: Engineering, PM, C-suite, FinOps, `grill-me` (plan interrogator), `karpathy-coder`, `self-improving-agent`, `skill-security-auditor`. |
| **Jeffallan/claude-skills** | https://github.com/jeffallan/claude-skills | Open Source | 71+ full-stack skills: `/common-ground` context engineering, codebase intake, and spec-driven goal runs. |
| **Awesome Claude Skills** | https://github.com/ComposioHQ/awesome-claude-skills | Open Source | Curated directory of dev, data, PM, and automation skills. |
| **Agentic Awesome Skills** | https://github.com/sickn33/agentic-awesome-skills | Open Source | 3,946+ searchable skills catalog with risk filters and selective-activation guidance. |

---

## 1. Official Vendor Agent Skills (`SKILL.md` Packs)

| Vendor / Skill Pack | Repo | License | Best For & Install |
| :--- | :--- | :--- | :--- |
| **Vercel Agent Skills** | https://github.com/vercel-labs/agent-skills | MIT | `react-best-practices` (40+ React/Next.js perf rules), `web-design-guidelines` (100+ UI/a11y/UX rules), `vercel-react-view-transitions`. |
| **Supabase Agent Skills** | https://github.com/supabase/agent-skills | Apache-2.0 | Postgres query performance, connection pooling, schema design, locking/concurrency, and Row-Level Security (RLS). |
| **Neon Agent Skills** | https://github.com/neondatabase/agent-skills | Apache-2.0 | Neon Serverless/Lakebase Postgres, branching, Managed Better Auth, Realtime, Functions (`npx skills add neondatabase/agent-skills`). |
| **Prisma Skills** | https://github.com/prisma/skills | MIT | Prisma ORM v6-v8 migrations, driver adapters, `prisma.config.ts`, Prisma Postgres (`npx skills add prisma/skills`). |
| **Stripe AI Skills** | https://github.com/stripe/ai | MIT | Official `stripe-best-practices` (sandboxes, webhooks, Checkout, Connect v2) and `stripe-docs` terminal docs lookup. |
| **Sentry Skills** | https://github.com/getsentry/skills | Apache-2.0 | Sentry's internal engineering skills (`find-bugs`, `review-loop`, `code-simplifier`, `secret-serialization`, `document-api-endpoint`). |
| **Expo Skills** | https://github.com/expo/skills | Open Source | Official Expo / React Native & EAS workflows (`npx skills@latest add expo/skills --skill '*'`). |
| **HashiCorp Agent Skills** | https://github.com/hashicorp/agent-skills | MPL-2.0 | 20 official Terraform & Packer skills (`terraform-style-guide`, `aws-ami-builder`; `npx skills add hashicorp/agent-skills`). |
| **Docker Skills** | https://github.com/docker/skills | Open Source | Official Dockerfiles, multi-stage builds, Compose, and container security. |
| **Cloudflare Skills** | https://github.com/cloudflare/skills | Open Source | Official Workers, Agents SDK, R2/D1/KV, and edge deployment. |
| **Microsoft Skills** | https://github.com/microsoft/skills | MIT | 175 official skills, `AGENTS.md` templates, Azure SDKs, Foundry, Copilot SDK, and `mcp-builder`. |
| **Google Skills** | https://github.com/google/skills | Open Source | Official Google Cloud, Gemini API, Genkit (JS/Py/Go/Dart), BigQuery AI/ML, GKE, and Agent Gateway skills. |

---

## 2. Free Open-Source AI Coding Agents, Harnesses & Codebase Intelligence

| Tool | Repo | License | Use Case & Install |
| :--- | :--- | :--- | :--- |
| **OpenCode** | https://github.com/anomalyco/opencode | MIT | Leading MIT coding agent with TUI/desktop/SDK and built-in `build` + read-only `plan` modes across 30+ providers (`npm i -g @opencode/cli@latest`). |
| **Aider** | https://github.com/Aider-AI/aider-install | Apache-2.0 | Terminal AI pair programmer with automatic git commits and `/undo`, supporting cloud and local Ollama models (`pip install aider-install && aider-install`). |
| **Cline** | https://github.com/cline/cline | Apache-2.0 | Autonomous coding agent for VS Code/JetBrains/CLI with BYOK support (pure Apache-2.0 when using BYOK). |
| **Roo Code** | https://github.com/RooCodeInc/Roo-Code | Apache-2.0 | Multi-agent IDE coding extension with specialized dev modes inside VS Code. |
| **Continue** | https://github.com/continuedev/continue | Apache-2.0 | Open-source IDE assistant for local/cloud autocomplete, chat, and agent workflows. |
| **goose** | https://github.com/block/goose | Apache-2.0 | Linux Foundation Rust-based coding agent with desktop app, CLI, MCP extensions, and ACP server mode (`goose acp`). |
| **Repomix** | https://github.com/yamadashy/repomix | MIT | Packs any local/remote Git repo into token-counted, `.gitignore`-aware XML/Markdown (`npx repomix@latest`). |
| **Gitingest** | https://github.com/cyclotruc/gitingest | Open Source | Turns any Git URL or folder into an LLM-ready text digest with file tree and token counts (`pip install gitingest && gitingest <path>`). |
| **ast-grep** | https://github.com/ast-grep/ast-grep | MIT | Fast Rust tree-sitter CLI for structural AST search, YAML linting, and automated codemod rewrites (`npm i -g @ast-grep/cli`). |
| **PR-Agent** | https://github.com/Codium-ai/pr-agent | MIT | Automated OSS PR reviewer (`/review`, `/describe`, `/improve`) for GitHub, GitLab, Bitbucket, Gitea (`pip install "pr-agent[github]"`). |

---

## 3. Domain-Specific SDLC Skill Repos (Stages 1 to 6)

### Stage 1: Deep Research & R&D
- **[Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills)** (`deep-research/SKILL.md`) - Structured multi-source research, synthesis, and peer-review workflow.
- **[Orchestra-Research/AI-Research-SKILLs](https://github.com/orchestra-research/AI-Research-SKILLs)** - End-to-end AI/ML research & experimentation workflows.
- **[k-dense-ai/scientific-agent-skills](https://github.com/k-dense-ai/scientific-agent-skills)** - Quantitative analysis, data pipelines, and scientific R&D.

### Stage 2: System Design, Architecture & Database Modeling
- **[tylerpayne/system-design-skill](https://github.com/tylerpayne/system-design-skill)** - HLD/LLD architecture design, trade-off analysis, and scaling plans.
- **[davila7/claude-code-templates (`software-architecture`)](https://github.com/davila7/claude-code-templates/blob/main/cli-tool/components/skills/development/software-architecture/SKILL.md)** - Clean Architecture & Domain-Driven Design (DDD) rules.
- **[alirezarezvani/claude-skills (`database-schema-designer`)](https://github.com/alirezarezvani/claude-skills)** - Normalized schema design, indexing, and migrations.

### Stage 3: Backend & Database Tuning
- **[CJHarmath/claude-agents-skills (`postgres-performance`)](https://github.com/CJHarmath/claude-agents-skills/blob/main/skills/postgres-performance/SKILL.md)** - Deep Postgres index & `EXPLAIN ANALYZE` tuning.
- **[borghei/Claude-Skills (`senior-backend`, `api-test-suite-builder`)](https://github.com/borghei/Claude-Skills)** - Production API design, auth, error handling, and backend testing.

### Stage 4: TDD & Testing Workflows
- **[FlorianBruniaux/claude-code-ultimate-guide (`tdd-workflow`)](https://github.com/FlorianBruniaux/claude-code-ultimate-guide/blob/main/examples/skills/tdd-workflow/SKILL.md)** - Strict RED -> GREEN -> REFACTOR test-driven loop.
- **[ChrisWiles/claude-code-showcase (`testing-patterns`)](https://github.com/ChrisWiles/claude-code-showcase/blob/main/.claude/skills/testing-patterns/SKILL.md)** - Unit, integration, mocking, and CI test patterns.

### Stage 5: Security Research & AppSec Audit Skills
- **[trailofbits/skills](https://github.com/trailofbits/skills)** & **[trailofbits/skills-curated](https://github.com/trailofbits/skills-curated)** *(Official Trail of Bits)* - Static/dynamic vulnerability hunting and code auditing.
- **[WorldFlowAI/everything-claude-code (`security-review`)](https://github.com/WorldFlowAI/everything-claude-code/blob/main/skills/security-review/SKILL.md)** - Mandatory checklist for auth, file uploads, secrets, payments, and API endpoints.
- **[netresearch/security-audit-skill](https://github.com/netresearch/security-audit-skill)** - OWASP pattern & vulnerability auditing.
- **[UnitOneAI/SecuritySkills](https://github.com/UnitOneAI/SecuritySkills)** & **[Security-Phoenix-demo/security-skills-claude-code](https://github.com/Security-Phoenix-demo/security-skills-claude-code)** - Threat modeling, DevSecOps, and production incident response.
- **[mukul975/anthropic-cybersecurity-skills](https://github.com/mukul975/anthropic-cybersecurity-skills)** - 817 structured cybersecurity & DevSecOps skills.

### Stage 6: DevOps, Containers & IaC Skills
- **[antonbabenko/terraform-skill](https://github.com/antonbabenko/terraform-skill)** - Community-standard Terraform & OpenTofu IaC patterns.
- **[arjunprabhulal/devops-skills](https://github.com/arjunprabhulal/devops-skills)** - 88 field guides for CI/CD, Docker, Kubernetes, monitoring, and FinOps.
- **[rohitg00/awesome-claude-code-toolkit (`ci-cd-pipelines`)](https://github.com/rohitg00/awesome-claude-code-toolkit/blob/main/skills/ci-cd-pipelines/SKILL.md)** - GitHub Actions & GitLab CI pipelines.
- **[borghei/Claude-Skills (`senior-devops`)](https://github.com/borghei/Claude-Skills/blob/main/engineering/senior-devops/SKILL.md)** - Blue-green/canary deploys, K8s, and infra incident response.
