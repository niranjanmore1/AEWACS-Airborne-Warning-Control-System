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

[![Typing SVG](https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=20&duration=2800&pause=900&color=00F5D4&center=true&vCenter=true&width=760&lines=AIRBORNE+WARNING+%26+CONTROL+SYSTEM+FOR+CYBERSPACE;11+LIVE+INTELLIGENCE+FEEDS+%7C+3D+MAPLIBRE+GLOBE;REAL-TIME+WEBSOCKET+FAN-OUT+%7C+SUB-SECOND+TELEMETRY;GO+1.25+%2B+REACT+19+%2B+POSTGRESQL+BRIN+%2B+REDIS+7)](https://github.com/niranjanmore1/AEWACS-Airborne-Warning-Control-System)

<br/>

[![Maintainer](https://img.shields.io/badge/Maintained%20by-Niranjan%20More-0A66C2?style=for-the-badge&logo=github)](https://github.com/niranjanmore1)
[![Go](https://img.shields.io/badge/Go-1.25%2B-00ADD8?style=for-the-badge&logo=go&logoColor=white)](https://go.dev)
[![React](https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://react.dev)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.9-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://www.typescriptlang.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Redis](https://img.shields.io/badge/Redis-7-DC382D?style=for-the-badge&logo=redis&logoColor=white)](https://redis.io)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com)
[![License: AGPLv3](https://img.shields.io/badge/License-AGPL%20v3-purple?style=for-the-badge)](https://www.gnu.org/licenses/agpl-3.0)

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

- **🌐 3D MapLibre Globe Centerpiece** — Interactive geospatial radar rendering country-level internet outages, BGP hijack regions, mass
