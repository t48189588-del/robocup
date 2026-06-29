# RoboCup Judge & Exploration App (MVP)

A Flutter-based offline-first judging and observation tool designed for RoboCup competitions.  
The app is built for judges to quickly capture structured competition data in real time, including teams, observations, and performance metrics.

---

# 🎯 Purpose

This app is designed for:

- RoboCup maze judging
- Real-time competition data collection
- Innovation tracking during robot runs
- Offline-first reliability (no data loss allowed)
- Fast judge + explorer workflows

---

# ⚙️ Current MVP Features

## 🧑‍🤝‍🧑 Teams
- Create teams (number, name, country)
- Persistent storage using Drift SQLite
- Basic team listing UI

## 📊 Observations (Core System)
Each observation represents a judging moment.

Supports:
- Team association
- Mode: judge / explorer
- Timestamped entries
- Notes
- Counters:
  - checkpoints
  - victims
  - penalties
  - rescue kits (schema-ready)

## ⚡ Judge Mode (Core Interface)
- Select team
- Start observation session
- Real-time counters:
  - + / - checkpoint
  - + / - victim
  - + / - penalty
- Live timer
- Active session visual indicator

## 📷 Explorer Mode (structure ready)
- Designed for future media capture (photos/videos)
- Multi-team tagging planned

---

# 🗄️ Architecture

## Database (Drift)
- AppDatabase (SQLite backend)
- Tables:
  - Competitions
  - Teams
  - Observations

## State Management
- Riverpod used for:
  - database provider
  - team provider
  - observation provider

## Structure

```

lib/
├── core/
│    └── database/
│         ├── app_database.dart
│         └── providers.dart
│
├── features/
│    ├── teams/
│    │    ├── data/
│    │    ├── providers/
│    │    └── screens/
│    │
│    └── observations/
│         ├── data/
│         ├── providers/
│         └── screens/

```

---

# 🚧 Known Limitations (MVP stage)

- Team seeding is manual (debug-only)
- Provider architecture still being stabilized
- No media capture yet
- No sync system yet
- No authentication (single-user mode)
- UI still prototype-level

---

# 🧠 Design Principles

- Offline-first (data loss is unacceptable)
- Fast interaction (judge must not type during match)
- Minimal UI friction
- Structured data over free text
- Separation between setup and judging workflow

---

# 🔮 Next Roadmap

## Phase 2 — Judge Mode V2
- Full-screen field UI
- Large touch buttons
- Undo last action
- Lock mode (competition safety)
- Haptic feedback

## Phase 3 — Media System
- Photo/video capture
- Attach media to observations
- Multi-team tagging
- Timestamp alignment

## Phase 4 — Explorer Mode
- Quick capture without team
- Later classification system

## Phase 5 — Sync System
- Cloud backup
- Laptop review dashboard
- Post-competition analysis tools

---

# ⚠️ Important Note

This is an early-stage MVP built rapidly for RoboCup preparation.  
Architecture is evolving and will be refactored into a production-grade system after validation during competition use.

---

# 🧪 Current Status

- Flutter app functional ✔
- SQLite persistence working ✔
- Basic judging workflow working ✔
- Provider architecture under refinement ⚠
- UI prototype stage ✔
```

---

# 🔁 PROMPT TO CONTINUE THIS CHAT LATER

Copy this exactly when you return:

---

## ▶️ Continuation Prompt

> Continue from my RoboCup Flutter judge app MVP.
> We already have:
>
> * Teams stored in Drift SQLite
> * Observations system working (judge + explorer modes)
> * Judge Mode UI with team selection, timer, and +/− counters
> * Riverpod state management partially implemented
>
> Current issue: Riverpod provider structure (teamListProvider / database provider) is unstable and needs correction.
>
> Next goal: stabilize architecture and continue to Judge Mode V2 (fast field-ready UI with undo + lock mode).
>
> Resume from fixing provider architecture and ensuring stable team loading.

---

If you come back with that prompt, I’ll immediately:

* stabilize Riverpod (clean architecture pass)
* remove fragile state issues
* upgrade Judge Mode into a **real competition tool UI**

Rest is ready when you are.
