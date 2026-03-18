# 🚀 Super GSD

**Turn your AI coding assistant into an autonomous engineering execution motor.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Super GSD](https://img.shields.io/badge/Super_GSD-v1.0-blueviolet.svg)](#)

---

Super GSD (Get-Shit-Done) is an open-source workflow framework that transforms AI coding assistants like **Google Antigravity** into disciplined, high-quality engineering execution motors. It provides:

- **8 cognitive workflow modes** — each with a distinct persona, checklists, and quality gates
- **Axon code intelligence** — graph-powered structural analysis bundled in
- **Persistent state management** — `.planning/` as the agent's long-term memory
- **Stack presets** — opinionated configs for popular tech stacks
- **Zero config** — smart auto-detection of your stack on install

## Before vs After

| Without GSD | With Super GSD |
|-------------|---------------|
| AI makes ad-hoc edits | Agent follows atomic execution plans |
| No memory between sessions | STATE.md tracks context across sessions |
| No code awareness | Axon knowledge graph knows every symbol |
| Ship and pray | Risk-scored PRs with blast radius analysis |
| No metrics | Weekly retrospectives with git analytics |

## The 8 Workflows

```
[GSD:MAP]     → Deep codebase audit (Axon-powered)
[GSD:VISION]  → Product visioning (10-star thinking)
[GSD:PLAN]    → Architecture + atomic tasks (with diagrams)
[GSD:EXECUTE] → Implement with commits (pre/post checks)
[GSD:REVIEW]  → Paranoid 2-pass code review
[GSD:VERIFY]  → Multi-layer validation + health score
[GSD:SHIP]    → Merge, test, push, create PR (risk gate)
[GSD:RETRO]   → Sprint metrics + retrospective
```

Not every task needs all 8. Shortcuts:

| Scenario | Flow |
|----------|------|
| Small bug fix | `EXECUTE → REVIEW → SHIP` |
| New feature | `VISION → PLAN → EXECUTE → REVIEW → VERIFY → SHIP` |
| Refactor | `MAP → PLAN → EXECUTE → REVIEW → VERIFY → SHIP` |
| End of week | `RETRO` |

## Quick Start

### 1. Clone this repo

```bash
git clone https://github.com/almanova-tech/super-gsd.git
```

### 2. Install into your project

**Linux / macOS:**
```bash
bash super-gsd/install.sh /path/to/your/project
```

**Windows (PowerShell):**
```powershell
.\super-gsd\install.ps1 -TargetDir C:\path\to\your\project
```

The installer will:
- ✓ Copy workflow files to `.agent/workflows/`
- ✓ Create planning structure in `.planning/`
- ✓ Auto-detect your tech stack and apply a preset
- ✓ Install Axon code intelligence
- ✓ Stamp version in `.gsd-version`

### 3. Customize

Edit two files:
- `.agent/identity.md` — Your project's architecture and the agent's persona
- `.agent/standards.md` — Your coding standards and design rules

### 4. Configure Axon MCP

Index your codebase:
```bash
cd your-project && axon index .
```

Add to your Antigravity MCP settings:
```json
{
  "axon": {
    "command": "axon",
    "args": ["mcp", "--repo", "."]
  }
}
```

### 5. Start!

Type in your Antigravity chat:
```
/gsd-vision I want to build a customer dashboard
```

## Stack Presets

Pre-configured identity, standards, and review checklists for popular stacks:

| Preset | Stack | Install |
|--------|-------|---------|
| `generic` | Any project | `install.sh /path generic` |
| `nextjs-fastapi` | Next.js 14 + FastAPI + PostgreSQL | `install.sh /path nextjs-fastapi` |
| `react-node` | React + Node.js/Express | `install.sh /path react-node` |
| `python-django` | Django + DRF + PostgreSQL | `install.sh /path python-django` |

Or let the installer auto-detect: `install.sh /path` (no stack argument).

## What is Axon?

Axon is a **graph-powered code intelligence engine** bundled with Super GSD. It indexes your codebase into a knowledge graph and exposes it via MCP tools:

| Tool | What it does |
|------|-------------|
| `axon_query` | Search the code knowledge graph |
| `axon_impact` | Blast radius — what breaks if you change this? |
| `axon_review_risk` | PR risk score with missing co-changes |
| `axon_dead_code` | Find unreachable code |
| `axon_coupling` | Files that historically change together |
| `axon_cycles` | Detect circular dependencies |

GSD works without Axon, but is **10x more powerful** with it.

## Project Structure

```
super-gsd/
├── axon/                    # Axon code intelligence (bundled)
├── .agent/                  # Workflow files (copied to your project)
│   ├── identity.md          # Agent persona template
│   ├── standards.md         # Coding standards template
│   └── workflows/           # 10 GSD workflow files
├── .planning/               # Planning structure template
│   ├── PROJECT.md           # Vision and tech stack
│   ├── STATE.md             # Current working context
│   ├── REQUIREMENTS.md      # Quality rules
│   └── ROADMAP.md           # Phase-based progress
├── stacks/                  # Stack presets
├── docs/                    # Documentation
├── examples/                # Real-world output examples
├── install.sh               # Unix installer
└── install.ps1              # Windows installer
```

## Upgrading

When a new version is available:

```
/gsd-upgrade
```

This safely updates workflow files while preserving your customizations. Files with `# CUSTOM` header are never overwritten.

## Documentation

- [Getting Started](docs/getting-started.md)
- [Philosophy](docs/philosophy.md)
- [Customization](docs/customization.md)
- [Axon Setup](docs/axon-setup.md)
- [Stack Presets](docs/stacks.md)

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

The easiest way to contribute is by adding a new **stack preset** for your favorite tech stack.

## Credits

- **GSD Framework** — Created by [Almanova Tech](https://almanova.com.br)
- **Axon** — Originally by [harshkedia177](https://github.com/harshkedia177/axon), enhanced by Almanova Tech
- Built for use with [Google Antigravity](https://blog.google/technology/google-deepmind/antigravity/)

## License

MIT — see [LICENSE](LICENSE)
