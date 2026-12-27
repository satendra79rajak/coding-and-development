# Free Open-Source Deployment, DevSecOps, Testing & Company Operations Stack (Max Level)

Run an entire tech studio or company's engineering, security, testing, hosting, and internal operations on **free, self-hostable open-source software**. License nuances and VPS RAM footprints are verified as of December 2026.

---

## 1. Self-Hosted PaaS, Git Hosting, CI/CD, IaC & Dev Environments

| Tool | Verified Repo / Source | License | Best For & Usage |
| :--- | :--- | :--- | :--- |
| **Coolify** | https://github.com/coollabsio/coolify | Apache-2.0 | Self-hosted Vercel/Heroku/Netlify alternative (360+ one-click services, Git auto-deploy, PR previews, SSL, DB backups, MCP). |
| **Dokploy** | https://github.com/Dokploy/dokploy | Apache-2.0 core (`/proprietary` excluded) | Lightweight Docker/Swarm + Traefik PaaS with clean web UI on port 3000. |
| **Kamal** | https://github.com/basecamp/kamal | MIT | Zero-downtime Docker deployments to any Linux VPS over SSH (`kamal-proxy`). |
| **Dokku** | https://github.com/dokku/dokku | MIT | Minimal CLI `git push` PaaS on a single low-RAM server. |
| **CapRover** | https://github.com/caprover/caprover | Apache-2.0 | Easy Docker Swarm PaaS with web UI. |
| **OpenTofu** | https://github.com/opentofu/opentofu | MPL-2.0 | Community open-source Infrastructure-as-Code (Terraform fork). |
| **Forgejo** | https://forgejo.org/docs/latest/license/ (`codeberg.org/forgejo/forgejo`) | GPL-3.0-or-later | Community-governed self-hosted Git forge powering Codeberg. |
| **Gitea** | https://github.com/go-gitea/gitea | MIT | Lightweight self-hosted Git service with built-in Actions CI and package registry. |
| **Woodpecker CI** | https://github.com/woodpecker-ci/woodpecker | Apache-2.0 | Simple container-native CI/CD engine integrating with GitHub, GitLab, Gitea, and Forgejo. |
| **nektos/act** | https://github.com/nektos/act | MIT | Runs GitHub Actions workflows locally in Docker before pushing (`gh act push`). |
| **Dagger** | https://docs.dagger.io/getting-started/install | Open Source | Programmable containerized CI/CD pipelines running identically locally and in CI. |
| **Mise** | https://github.com/jdx/mise | MIT | Polyglot runtime/tool version manager, env loader, task runner, and lockfile/SBOM tool (`mise install --locked`, `mise audit`). |
| **Devbox** | https://github.com/jetify-com/devbox | Apache-2.0 | Nix-powered reproducible dev shells via `devbox.json` (400k+ packages, exportable to Dockerfiles). |
| **Caddy** | https://github.com/caddyserver/caddy | Apache-2.0 (source) | Automatic-HTTPS web server and reverse proxy. |
| **Traefik** | https://github.com/traefik/traefik | MIT | Cloud-native reverse proxy and Docker/K8s ingress with automatic TLS. |
| **Podman** | https://github.com/containers/podman | Apache-2.0 | Daemonless, rootless OCI container engine (safer drop-in Docker alternative). |
| **k3s** | https://github.com/k3s-io/k3s | Apache-2.0 | Single-binary, low-RAM Kubernetes for edge, CI, and small production VPS clusters. |
| **Headscale** | https://github.com/juanfont/headscale | BSD-3-Clause | Self-hosted Tailscale control server for private WireGuard mesh networking across VPS/dev machines. |
| **Renovate** | https://github.com/renovatebot/renovate | AGPL-3.0 | Automated dependency-update PRs across 90+ package managers (`npx renovate`). |

---

## 2. Security, Malware, SBOM, Secret Scanning & AppSec Scanners

| Tool | Verified Repo | License | What It Catches & Quick CLI |
| :--- | :--- | :--- | :--- |
| **Semgrep** | https://github.com/semgrep/semgrep | LGPL-2.1 | Multi-language SAST for bugs, SQLi, XSS, insecure auth (+ MCP support). |
| **Trivy** | https://github.com/aquasecurity/trivy | Apache-2.0 | Scans repos, Docker images, lockfiles, and IaC for CVEs and misconfigurations. |
| **Google OSV-Scanner** | https://github.com/google/osv-scanner | Apache-2.0 | CVE & license compliance scanner backed by OSV.dev (`osv-scanner scan source -r .`). |
| **Gitleaks** | https://github.com/gitleaks/gitleaks | MIT | Fast regex/entropy detector for leaked API keys and secrets in Git history. |
| **TruffleHog** | https://github.com/trufflesecurity/trufflehog | AGPL-3.0 | Finds AND live-verifies leaked credentials across Git repos, orgs, and Hugging Face (`trufflehog git <url> --results=verified`). |
| **Syft + Grype** | https://github.com/anchore/syft · https://github.com/anchore/grype | Apache-2.0 | Generates SPDX/CycloneDX SBOMs (`syft . -o cyclonedx-json`) and scans SBOMs/images for CVEs (`grype`). |
| **Checkov** | https://github.com/bridgecrewio/checkov | Apache-2.0 | Scans Terraform/OpenTofu, Dockerfiles, and K8s manifests for cloud misconfigs (`checkov -d .`). |
| **OWASP ZAP** | https://github.com/zaproxy/zaproxy | Apache-2.0 | Industry-standard DAST scanner for runtime XSS, injection, and auth flaws. |
| **Nuclei** | https://github.com/projectdiscovery/nuclei | MIT | Fast YAML-template vulnerability scanner across HTTP/DNS/SSL/APIs for CI security regression checks. |
| **pip-audit** | https://github.com/pypa/pip-audit | Apache-2.0 | Audits Python lockfiles & `requirements.txt` against PyPI/OSV (`pip-audit --locked .`). |
| **Bandit** | https://github.com/PyCQA/bandit | Apache-2.0 | Python SAST for shell injection, weak crypto, unsafe deserialization (`bandit -r . -lll`). |
| **Ruff** | https://github.com/astral-sh/ruff | MIT | Ultra-fast Rust Python linter & formatter (`uvx ruff check`). |
| **Biome** | https://github.com/biomejs/biome | MIT / Apache-2.0 | Fast unified JS/TS/JSON/CSS linter & formatter replacing ESLint + Prettier. |
| **CrowdSec** | https://github.com/crowdsecurity/crowdsec | MIT | Collaborative self-hosted IDS/IPS and WAF engine protecting VPS servers. |
| **OpenBao** | https://github.com/openbao/openbao | MPL-2.0 | Truly open-source community fork of HashiCorp Vault for dynamic secrets & PKI. |
| **Infisical** | https://github.com/Infisical/infisical | MIT core (`ee/` commercial) | Developer-friendly self-hosted secrets & `.env` manager. |

### Supply-Chain & Malware Filtering Rules
1. Always run `bash scripts/security_audit.sh <dir>` before `npm install`, `pip install`, or `uv sync`.
2. In Python projects, add `[tool.uv] exclude-newer = "3 days"` in `pyproject.toml` to shield against zero-day PyPI `.pth` / `sitecustomize.py` supply-chain compromises.
3. Reject repos with obfuscated base64 payloads, `curl | bash` one-liners, unsigned `.exe`/`.dll` binaries, or unverified `SKILL.md` prompt-injection directives.

---

## 3. Testing, QA, API Clients & Load Testing

| Tool | Verified Repo | License | Best For & Quick CLI |
| :--- | :--- | :--- | :--- |
| **Vitest** | https://github.com/vitest-dev/vitest | MIT | Fast Vite-native JS/TS unit & integration test runner. |
| **pytest** | https://github.com/pytest-dev/pytest | MIT | Standard Python unit/integration test framework. |
| **Bruno** | https://github.com/usebruno/bruno | MIT | Offline-only, Git-native API client storing collections as YAML (`bru run`). |
| **Hoppscotch** | https://github.com/hoppscotch/hoppscotch | MIT | Self-hosted web API development ecosystem (Postman alternative). |
| **Hurl** | https://github.com/Orange-OpenSource/hurl | Apache-2.0 | Single-binary HTTP chaining & assertion CLI from plain-text `.hurl` files (`hurl --test api.hurl`). |
| **Grafana k6** | https://github.com/grafana/k6 | AGPL-3.0 | Scriptable JS load & stress testing for CI/CD API benchmarks. |
| **Locust** | https://github.com/locustio/locust | MIT | Python-based distributed user-workflow load testing. |
| **Lighthouse CI** | https://github.com/GoogleChrome/lighthouse-ci | Apache-2.0 | Automated performance, SEO, and Core Web Vitals budgets in CI. |
| **axe-core** | https://github.com/dequelabs/axe-core | MPL-2.0 | Automated WCAG accessibility testing embeddable in Playwright/CI. |
| **Storybook** | https://github.com/storybookjs/storybook | MIT | Isolated UI component workshop, docs, and interaction testing. |

---

## 4. Backend, Databases, Search, Caching, S3 Storage & Auth

| Category | Tool | Verified Repo | License | Notes |
| :--- | :--- | :--- | :--- | :--- |
| **BaaS** | **Supabase** · **PocketBase** · **Appwrite** | `supabase/supabase` · `pocketbase/pocketbase` · https://github.com/appwrite/appwrite | Apache-2.0 / MIT / BSD-3 | PocketBase is a single Go binary (ultra-low RAM); Supabase & Appwrite offer full Postgres/BaaS stacks. |
| **Vector & OLAP DB** | **pgvector** · **DuckDB** · **libSQL** | https://github.com/pgvector/pgvector · https://github.com/duckdb/duckdb · https://github.com/tursodatabase/libsql | PostgreSQL / MIT / MIT | Vector search inside Postgres, in-process Parquet/CSV analytics, and edge SQLite. |
| **Cache / KV** | **Valkey** | https://valkey-admin.valkey.io/reference/license/ | BSD-3-Clause | Drop-in, truly open-source Redis replacement under the Linux Foundation. |
| **Search** | **Meilisearch** · **Typesense** | https://github.com/meilisearch/meilisearch · https://github.com/typesense/typesense | MIT core / GPL-3.0 | Typo-tolerant instant & hybrid search (Algolia/Elasticsearch replacements). |
| **S3 Storage** | **Garage** · **SeaweedFS** · **RustFS** | https://github.com/deuxfleurs-org/garage · https://github.com/seaweedfs/seaweedfs · https://github.com/rustfs/rustfs | AGPL-3.0 / Apache-2.0 / Apache-2.0 | **Alert:** MinIO (`minio/minio`) was archived/read-only on Apr 25, 2026. Use Garage, SeaweedFS, or RustFS instead. |
| **Auth / IAM** | **Better Auth** · **authentik** · **Keycloak** · **ZITADEL** | https://github.com/better-auth/better-auth · https://github.com/goauthentik/authentik · https://github.com/keycloak/keycloak · https://github.com/zitadel/zitadel | MIT / MIT-ish OSS / Apache-2.0 / AGPL-3.0 | Better Auth embeds cleanly in TypeScript apps; authentik/Keycloak/ZITADEL handle enterprise SSO/OIDC. |

---

## 5. Observability, Monitoring, Logs & Analytics

| Tool | Verified Repo | License | Footprint | Replaces |
| :--- | :--- | :--- | :--- | :--- |
| **Beszel** | https://github.com/henrygd/beszel | MIT | **Very Light** | Server & Docker/Podman CPU, RAM, S.M.A.R.T., GPU monitoring + alerts (top pick for $5 VPS). |
| **Dozzle** | https://github.com/amir20/dozzle | MIT | **Very Light** | Real-time Docker/Swarm/K8s container log viewer (`--no-analytics` to disable GA). |
| **Uptime Kuma** | https://github.com/louislam/uptime-kuma | MIT | **Very Light** | Pingdom / Better Stack uptime & status pages. |
| **Netdata** | https://github.com/netdata/netdata | GPL-3.0+ (Agent) | **Light** (~100-150 MiB RAM) | Per-second infra telemetry & anomaly alerts. |
| **VictoriaMetrics** | https://github.com/VictoriaMetrics/VictoriaMetrics | Apache-2.0 | **Light** | Drop-in low-RAM Prometheus/OTLP time-series DB. |
| **OpenObserve** | https://github.com/openobserve/openobserve | AGPL-3.0 | **Light-Med** | Rust logs, metrics, and traces (far lighter than Elastic). |
| **GlitchTip** | https://gitlab.com/glitchtip/glitchtip-backend | MIT | **Light-Med** | Sentry drop-in error tracking (compatible with Sentry SDKs). |
| **Umami** | https://github.com/umami-software/umami | MIT | **Very Light** | Privacy-first Google Analytics replacement. |
| **Plausible** | https://github.com/plausible/analytics | AGPL-3.0 | **Light-Med** | Cookieless web analytics (Elixir + ClickHouse). |
| **Grafana / SigNoz** | `grafana/grafana` · `SigNoz/signoz` | AGPL-3.0 / Apache-2.0 | **Heavy** (8-16 GB+) | Datadog / New Relic full-stack APM. |
| **PostHog** | https://github.com/PostHog/posthog | MIT core (`ee/` prop.) | **Very Heavy** (16 GB RAM min) | Product analytics, session replay, feature flags (use Cloud free tier until 16 GB+ VPS). |

---

## 6. Complete Free Company Operations Stack (SaaS Replacements)

| Category | Tool | Verified Repo | License | Replaces |
| :--- | :--- | :--- | :--- | :--- |
| **Project Mgmt** | **Plane** | https://github.com/makeplane/plane | AGPL-3.0 | Jira / Linear |
| **Company Wiki** | **Docmost** · **AFFiNE** · **Wiki.js** | `docmost/docmost` · `toeverything/AFFiNE` · https://github.com/requarks/wiki | AGPL-3.0 / MIT | Notion / Confluence *(Note: `outline/outline` uses BSL 1.1 source-available)* |
| **CRM** | **Twenty** | https://github.com/twentyhq/twenty | AGPL-3.0 | Salesforce / HubSpot |
| **Support / Helpdesk** | **Chatwoot** · **Zammad** | https://github.com/chatwoot/chatwoot · https://github.com/zammad/zammad | MIT core / AGPL-3.0 | Intercom / Zendesk |
| **Scheduling & Forms** | **Cal.diy (Cal.com CE)** · **Formbricks** | https://github.com/calcom/cal.diy · https://github.com/formbricks/formbricks | MIT / AGPL-3.0 core | Calendly / Typeform |
| **Email & Newsletters** | **Listmonk** · **Postal** · **Stalwart** | https://github.com/knadh/listmonk · https://github.com/postalserver/postal · https://github.com/stalwartlabs/stalwart | AGPL-3.0 / MIT / AGPL-3.0 CE | Mailchimp / SendGrid / Mail Server |
| **Design & Diagrams** | **Penpot** · **Excalidraw** | https://github.com/penpot/penpot · https://github.com/excalidraw/excalidraw | MPL-2.0 / MIT | Figma / Miro |
| **Publishing / CMS** | **Ghost** · **Payload CMS** | https://github.com/tryghost/ghost · https://github.com/payloadcms/payload | MIT / MIT | Substack / Contentful *(Note: Directus is MSCL 1.0 source-available)* |
| **BI & Dashboards** | **Metabase** | https://github.com/metabase/metabase | AGPL-3.0 | Tableau / Looker |
| **Feature Flags** | **GrowthBook** | https://github.com/growthbook/growthbook | MIT core (`enterprise/` prop.) | LaunchDarkly / Optimizely |
| **Automation & Scripts** | **n8n** · **Windmill** · **Activepieces** | `n8n-io/n8n` · https://github.com/windmill-labs/windmill · https://github.com/activepieces/activepieces | Fair-code / AGPL-3.0 / MIT CE | Zapier / Make / Retool |
| **Team Chat & Video** | **Zulip** · **Mattermost** · **Jitsi Meet** · **LiveKit** | https://github.com/zulip/zulip · https://github.com/mattermost/mattermost · https://github.com/jitsi/jitsi-meet · https://github.com/livekit/livekit | Apache-2.0 / AGPL-3.0 core | Slack / Zoom / WebRTC Voice AI |
| **Billing & ERP** | **Lago** · **ERPNext** | https://github.com/getlago/lago · https://github.com/frappe/erpnext | AGPL-3.0 / GPL-3.0 | Stripe Billing / NetSuite *(Note: Invoice Ninja uses Elastic License)* |

---

## 7. Hardware & VPS Sizing Tiers (Avoid OOM Crashes)

- **Tier 1 - $4-$6/mo VPS (2-4 GB RAM) or 8 GB Non-GPU Laptop:** Run **Beszel**, **Dozzle**, **Uptime Kuma**, **Umami**, **PocketBase**, **Listmonk**, **Excalidraw**, **Ghost**, **Payload CMS**, **Wiki.js**, **GrowthBook**, **Stalwart**, **llama.cpp** (small GGUF), **whisper.cpp**, **Kokoro-82M**, **Chroma/Qdrant** (small), **Promptfoo**, **Firecrawl Local**. *(Windmill minimum is 2 vCPU / 4 GB RAM.)*
- **Tier 2 - 8 GB RAM VPS:** Comfortable for **Coolify/Dokploy** hosting **Chatwoot**, **Cal.diy**, **Formbricks**, **Penpot**, **Activepieces**, **Zulip**, **Mattermost**, **Plausible**, **ERPNext** (4-8 GB recommended), **Lago**, **LiteLLM**, **Open WebUI**.
- **Tier 3 - 16 GB+ RAM (or Dedicated GPU):** Required for self-hosted **PostHog** (4 vCPU / 16 GB RAM min), **GitLab CE** (8-16 GB RAM), **SigNoz**, **Langfuse**, **Zammad** (with OpenSearch), and **vLLM** / **MinerU** (GPU).
