<!--
© Niranjan Subhash More (@niranjanmore1) | 2026
Licensed under GNU AGPL v3.0
-->

<div align="center">

```text
  █████╗ ██╗    ██╗ █████╗  ██████╗███████╗
 ██╔══██╗██║    ██║██╔══██╗██╔════╝██╔════╝
 ███████║██║ █╗ ██║███████║██║     ███████╗
 ██╔══██║██║███╗██║██╔══██║██║     ╚════██║
 ██║  ██║╚███╔███╔╝██║  ██║╚██████╗███████║
 ╚═╝  ╚═╝ ╚══╝╚══╝ ╚═╝  ╚═╝ ╚═════╝╚══════╝
 Airborne Warning & Control System // SOC
```

### Real-Time Global Situational Awareness & Threat Intelligence Dashboard

**11 live telemetry feeds across Cyber, Infrastructure, World Events, Space Weather, and Finance** — fused into a single **3D-Globe Command Console** with sub-second WebSocket delivery, BRIN-indexed PostgreSQL time-series storage, and AES-256 encrypted alerting.

[![Author](https://img.shields.io/badge/Maintained%20by-Niranjan%20More-0A66C2?style=for-the-badge&logo=github)](https://github.com/niranjanmore1)
[![Go](https://img.shields.io/badge/Go-1.25%2B-00ADD8?style=for-the-badge&logo=go&logoColor=white)](https://go.dev)
[![React](https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://react.dev)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://www.typescriptlang.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com)
[![License: AGPLv3](https://img.shields.io/badge/License-AGPL%20v3-purple?style=for-the-badge)](https://www.gnu.org/licenses/agpl-3.0)

*Explore the architecture & security theory in the [Learn Modules](#-learn-modules) below.*

</div>

---

## 🛰️ Mission Overview

Named after **Airborne Warning and Control System (AWACS)** radar aircraft that maintain persistent, all-altitude situational awareness over an entire theater, **AWACS** brings that same single-pane-of-glass discipline to cyber and global operations.

Instead of juggling a dozen tabs, **AWACS** sweeps 11 live intelligence feeds—tracking BGP routing hijacks, country-scale internet outages, active vulnerability exploitation, ransomware campaigns, seismic events, space weather, and orbital assets—onto one low-latency 3D MapLibre globe.

---

## ✨ Key Capabilities

- **🌐 3D MapLibre Globe Centerpiece:** Interactive geospatial radar view displaying country-level internet outages, BGP hijack regions, mass-scan source ASN dots, ransomware victim markers, earthquake epicenters, and live ISS orbital tracks.
- **📡 11 Concurrent Intelligence Collectors:** `errgroup`-managed Go goroutines sweeping external feeds on cadences from **10 seconds** to **24 hours**, with circuit breakers and health tracking (`collector_state`).
- **⚡ Real-Time WebSocket Fan-Out:** Single Go binary streaming live events from an in-process event bus directly to connected React clients via `coder/websocket`.
- **🛡️ CVE Velocity & KEV Prioritization:** NVD CVE 2.0 ingestion paired with FIRST EPSS probability scoring and CISA Known Exploited Vulnerabilities (KEV) diff alerting.
- **🔔 Multi-Channel Tactical Alerting:** Configurable alert rules delivering to toasts, banners, chimes, Telegram, or Discord — with webhook secrets encrypted at rest using **AES-256**.
- **🗄️ Time-Series Tuned Storage:** PostgreSQL with **BRIN indexes** optimized for high-throughput, append-mostly telemetry streams, plus Redis 7 for caching and deduplication.
- **🔐 Hardened Authentication:** Argon2id password hashing, auto-rotating Ed25519 JWT keys, multi-device session management, and public read-only mode.

---

## 📡 Active Sensor Feeds

| Panel | Data Source | Sweep Cadence | Auth Required |
| :--- | :--- | :---: | :---: |
| **Mass-Scan Firehose** | DShield (SANS ISC) | `1h` | None |
| **Internet Outages & BGP Hijacks** | Cloudflare Radar | `5m` | `CF_RADAR_TOKEN` |
| **CVE Velocity + EPSS Scoring** | NVD CVE 2.0 + FIRST EPSS | `2h` | `NVD_API_KEY` *(optional)* |
| **In-the-Wild Exploitation** | CISA KEV Catalog | `1h` | None |
| **Ransomware Victims** | ransomware.live | `15m` | None |
| **Crypto Market Ticks (BTC/ETH)** | Coinbase Advanced Trade WS | `Live` | None |
| **Global Seismic Activity (M2.5+)** | USGS GeoJSON | `1m` | None |
| **Space Weather (Kp / Bz / X-Flux)** | NOAA SWPC | `1m` / `3h` | None |
| **Global Breaking Events** | Wikipedia ITN + GDELT v2 | `5m` / `15m` | None |
| **ISS Position & Orbital Passes** | wheretheiss.at + CelesTrak | `10s` / `24h` | None |
| **IP & BGP Enrichment** | AbuseIPDB | `On-Demand` | `ABUSEIPDB_API_KEY` *(optional)* |

---

## 🏗️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend** | Go 1.25+, `chi` v5, `coder/websocket`, `pgx` / `pgxpool`, `goose` migrations, `errgroup`, Argon2id, JWT (Ed25519) |
| **Frontend** | React 19, TypeScript, Vite (`rolldown-vite`), TanStack Query v5, Zustand, MapLibre GL, D3, SCSS Modules |
| **Data & Cache** | PostgreSQL (BRIN time-series indexes), Redis 7 |
| **Infrastructure** | Docker Compose, Nginx reverse proxy, Cloudflare Tunnel (prod), multi-stage builds, `air` live reload |

---

## 🚀 Quick Start

### Option 1: Using `just` (Linux / macOS / WSL)
```bash
git clone [https://github.com/niranjanmore1/monitor-the-situation-dashboard.git](https://github.com/niranjanmore1/monitor-the-situation-dashboard.git)
cd monitor-the-situation-dashboard
just dev-up
```

### Option 2: Direct Docker Compose (Windows PowerShell / Cross-Platform)
```powershell
cp .env.example .env
# Generate a base64 NOTIFICATION_ENCRYPTION_KEY and add it to .env

docker compose -f dev.compose.yml up -d --build
docker compose -f dev.compose.yml exec backend sh -c 'cd /app && goose -dir migrations postgres $DATABASE_URL up'
```

Open **`http://localhost:8432`** in your browser once containers are healthy.

---

## 🔧 Production & Deployment

```bash
cp .env.example .env
just prod-redeploy
just migrate
```

> **Cloud deployment note (Render / Fly / Railway):** Configure `DATABASE_URL`, `REDIS_URL`, `NOTIFICATION_ENCRYPTION_KEY`, and `CF_RADAR_TOKEN` in your environment variables, and run `goose -dir migrations postgres $DATABASE_URL up` as a pre-deploy / release command.

---

## 🧪 Testing

```bash
cd backend && go test -race ./...
```

---

## 📚 Learn Modules

Step-by-step documentation covering threat intelligence theory, distributed pipelines, and implementation details:

| Module | Focus Area |
| :--- | :--- |
| [00 - Overview](learn/00-OVERVIEW.md) | Prerequisites, environment setup, and quick start |
| [01 - Concepts](learn/01-CONCEPTS.md) | Threat intel feeds, BGP hijacks, EPSS, KEV, situational awareness theory |
| [02 - Architecture](learn/02-ARCHITECTURE.md) | Single-binary collector pipeline, in-process event bus, WebSocket fan-out |
| [03 - Implementation](learn/03-IMPLEMENTATION.md) | Code walkthrough across collectors, snapshots, WebSockets, and alerts |
| [04 - Challenges](learn/04-CHALLENGES.md) | Extension ideas: custom feeds, alert pipelines, and production scaling |

---

## 👤 Author

**Niranjan Subhash More** (`neeraz`)
- GitHub: [@niranjanmore1](https://github.com/niranjanmore1)
- Focus: Linux System Administration, High-Performance Computing (HPC), Cloud & DevOps, Cybersecurity

## 📄 License

Distributed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for full details.