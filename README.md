<!--
© Niranjan Subhash More (@niranjanmore1) | 2026
Licensed under GNU AGPL v3.0
-->

<div align="center">

<img src="assets/awacs-banner.svg" alt="AWACS Radar Globe Banner" width="100%" />

[![Typing SVG](https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=20&duration=2800&pause=900&color=00FF88&center=true&vCenter=true&width=780&lines=01010100+AIRBORNE+WARNING+%26+CONTROL+SYSTEM+01001110;11+LIVE+INTELLIGENCE+FEEDS+%7C+3D+MAPLIBRE+GLOBE;REAL-TIME+WEBSOCKET+FAN-OUT+%7C+SUB-SECOND+TELEMETRY;GO+1.25+%2B+REACT+19+%2B+POSTGRESQL+BRIN+%2B+REDIS+7)](https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System)

<br/>

[![Maintainer](https://img.shields.io/badge/Maintained%20by-Niranjan%20More-003b22?style=for-the-badge&logo=github&logoColor=00ff88)](https://github.com/niranjanmore1)
[![Go](https://img.shields.io/badge/Go-1.25%2B-003b22?style=for-the-badge&logo=go&logoColor=00ff88)](https://go.dev)
[![React](https://img.shields.io/badge/React-19-003b22?style=for-the-badge&logo=react&logoColor=00ff88)](https://react.dev)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-003b22?style=for-the-badge&logo=typescript&logoColor=00ff88)](https://www.typescriptlang.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-003b22?style=for-the-badge&logo=postgresql&logoColor=00ff88)](https://www.postgresql.org)
[![Redis](https://img.shields.io/badge/Redis-7-003b22?style=for-the-badge&logo=redis&logoColor=00ff88)](https://redis.io)
[![Docker](https://img.shields.io/badge/Docker-Compose-003b22?style=for-the-badge&logo=docker&logoColor=00ff88)](https://www.docker.com)
[![License: AGPLv3](https://img.shields.io/badge/License-AGPL%20v3-003b22?style=for-the-badge&logoColor=00ff88)](https://www.gnu.org/licenses/agpl-3.0)

<br/>

**[Mission Overview](#-mission-overview) • [Architecture](#-system-architecture) • [Sensor Feeds](#-active-sensor-feeds) • [Quick Start](#-quick-start) • [Deployment](#-production--deployment) • [Learn Modules](#-learn-modules)**

</div>

---

## 🛰️ Mission Overview

> *In military aviation, **AWACS** (Airborne Warning and Control System) aircraft orbit above the battlefield to deliver persistent, all-altitude radar visibility across an entire theater.*

**AWACS** brings that exact command-and-control philosophy to **cyber, infrastructure, and global situational awareness**. Instead of juggling a dozen browser tabs and fragmented alert streams, AWACS sweeps **11 live intelligence feeds** concurrently and projects them onto a single **3D MapLibre globe**—backed by a single-binary Go telemetry engine, BRIN-indexed PostgreSQL time-series storage, and AES-256 encrypted multi-channel alerting.

| `11` Live Feeds | `10s – 24h` Sweep Cadence | `AES-256` Encrypted Alerts | `BRIN` Time-Series Storage | `Ed25519` Auto-Rotating JWT |
| :---: | :---: | :---: | :---: | :---: |

---

## 🧠 System Architecture

```mermaid
flowchart LR
    subgraph SENSORS["📡 External Telemetry (11 Feeds)"]
        A1[DShield / SANS ISC]
        A2[Cloudflare Radar]
        A3[NVD CVE 2.0 + EPSS]
        A4[CISA KEV + ransomware.live]
        A5[USGS + NOAA SWPC]
        A6[Wikipedia ITN + GDELT v2]
        A7[Coinbase WS + ISS/CelesTrak]
    end

    subgraph CORE["⚙️ Go 1.25 Single-Binary Engine"]
        B1[errgroup Collectors\n+ Circuit Breakers]
        B2[In-Process Event Bus]
        B3[Alert Rule Engine\nAES-256 Webhooks]
        B4[coder/websocket Fan-Out]
    end

    subgraph STORAGE["🗄️ Data Layer"]
        C1[(PostgreSQL 18\nBRIN Indexes)]
        C2[(Redis 7\nCache & Dedup)]
    end

    subgraph UI["🌐 Command Console (React 19)"]
        D1[3D MapLibre Globe]
        D2[CVE / KEV & Threat Panels]
        D3[Live Ticker & Space Weather]
    end

    SENSORS --> B1
    B1 --> C1
    B1 --> C2
    B1 --> B2
    B2 --> B3
    B2 --> B4
    B4 -->|Real-Time WS| UI
```

---

## ✨ Key Capabilities

- **🌐 3D MapLibre Globe Centerpiece** — Interactive geospatial radar rendering country-level internet outages, BGP hijack regions, mass-scan source ASN dots, ransomware victim markers, earthquake epicenters, and live ISS orbital tracks.
- **📡 11 Concurrent Intelligence Collectors** — `errgroup`-managed Go goroutines sweeping external feeds on cadences from **10 seconds** to **24 hours**, complete with circuit breakers and persistent health state (`collector_state`).
- **⚡ Real-Time WebSocket Fan-Out** — Zero-broker overhead: events flow through an in-process Go bus directly to connected React clients via `coder/websocket`.
- **🛡️ CVE Velocity & KEV Prioritization** — NVD CVE 2.0 ingestion paired with FIRST EPSS probability scoring and CISA Known Exploited Vulnerabilities (KEV) diff alerting.
- **🔔 Multi-Channel Tactical Alerting** — Configurable rules dispatching to in-app toasts, banners, audio chimes, **Telegram**, or **Discord**, with webhook secrets encrypted at rest using **AES-256**.
- **🗄️ Time-Series Tuned Storage** — PostgreSQL with **BRIN indexes** optimized for append-mostly event streams, paired with Redis 7 for caching, rate limiting, and feed deduplication.
- **🔐 Hardened Authentication** — Argon2id password hashing, auto-rotating Ed25519 JWT keys, multi-device session management, and public read-only command mode.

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
| **Data & Cache** | PostgreSQL 18 (BRIN time-series indexes), Redis 7 |
| **Infrastructure** | Docker Compose, Nginx reverse proxy, Cloudflare Tunnel (prod), multi-stage builds, `air` live reload |

---

## 🚀 Quick Start

### Option 1: Using `just` (Linux / macOS / WSL)
```bash
git clone [https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System.git](https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System.git)
cd AEWACS-Airborne-Warning-Control-System
just dev-up
```

### Option 2: Direct Docker Compose (Windows PowerShell / Cross-Platform)
```powershell
git clone [https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System.git](https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System.git)
cd AEWACS-Airborne-Warning-Control-System

Copy-Item .env.example .env
# Generate a 32-byte base64 NOTIFICATION_ENCRYPTION_KEY and add it to .env

docker compose -f dev.compose.yml up -d --build
docker compose -f dev.compose.yml exec backend sh -c 'cd /app && goose -dir migrations postgres $DATABASE_URL up'
```

Open **`http://localhost:8432`** once all containers report healthy.

---

<details>
<summary><b>🔧 Production Deployment & Environment Variables</b></summary>
<br/>

```bash
cp .env.example .env
just prod-redeploy
just migrate
```

| Variable | Required | Purpose |
| :--- | :---: | :--- |
| `DATABASE_URL` | ✅ | PostgreSQL connection string |
| `REDIS_URL` | ✅ | Redis connection string |
| `NOTIFICATION_ENCRYPTION_KEY` | ✅ | Base64 32-byte key for AES-256 webhook secret encryption |
| `CF_RADAR_TOKEN` | Recommended | Cloudflare Radar API token for outage & BGP hijack telemetry |
| `NVD_API_KEY` | Optional | Raises NVD CVE 2.0 API rate limits |
| `ABUSEIPDB_API_KEY` | Optional | Enables on-demand IP & BGP enrichment |

> **Cloud note (Render / Fly.io / Railway):** Run `goose -dir migrations postgres $DATABASE_URL up` as a pre-deploy / release command and set `VITE_API_URL` on your frontend service to point to the backend URL.

</details>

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

<div align="center">

## 👤 Author

**Niranjan Subhash More** (`neeraz`)

*Linux System Administration • High-Performance Computing (HPC) • Cloud & DevOps • Cybersecurity*

[![GitHub](https://img.shields.io/badge/GitHub-@niranjanmore1-003b22?style=for-the-badge&logo=github&logoColor=00ff88)](https://github.com/niranjanmore1)

---

Distributed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for full details.

</div>
