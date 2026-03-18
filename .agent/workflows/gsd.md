---
description: Overview of the GSD (Get-Shit-Done) workflow framework
---

# GSD Framework Overview

The GSD (Get-Shit-Done) Framework is a disciplined execution system for software development. It ensures consistent, high-quality output through structured workflows with explicit cognitive modes.

## Core Workflows

| Command | Mode | Purpose | When to Use |
|---------|------|---------|-------------|
| `[GSD:MAP]` | System Auditor | Deep codebase audit | Starting new work, understanding codebase |
| `[GSD:VISION]` | Founder / CEO | Product visioning, 10-star thinking | Before planning — challenge assumptions |
| `[GSD:PLAN]` | Tech Lead | Architecture + atomic execution plan | After vision is locked |
| `[GSD:EXECUTE]` | Engineer | Implement with atomic commits | After plan is approved |
| `[GSD:REVIEW]` | Staff Engineer | Paranoid 2-pass code review | After execution, before shipping |
| `[GSD:VERIFY]` | QA Engineer | Multi-layer validation + health score | After review, before shipping |
| `[GSD:SHIP]` | Release Engineer | Merge, test, push, create PR | When branch is ready to land |
| `[GSD:RETRO]` | Eng Manager | Weekly retrospective with metrics | End of week/sprint |

## Typical Flow

```
[GSD:MAP] → Audit codebase (Axon-powered)
    │
[GSD:VISION] → Product thinking (10-star, scope challenge)
    │
[GSD:PLAN] → Architecture + atomic tasks (with mandatory diagrams)
    │
[GSD:EXECUTE] → Implement with commits (Axon pre/post checks)
    │
[GSD:REVIEW] → Paranoid code audit (2-pass critical/informational)
    │
[GSD:VERIFY] → Multi-layer validation (with visual QA health score)
    │
[GSD:SHIP] → Merge, test, push, create PR (Axon risk gate)
    │
[GSD:RETRO] → Sprint metrics + retrospective (trend tracking)
```

### Shortcuts

Not every task needs all 8 steps:

| Scenario | Flow |
|----------|------|
| Small bug fix | `EXECUTE → REVIEW → SHIP` |
| New feature | `VISION → PLAN → EXECUTE → REVIEW → VERIFY → SHIP` |
| Refactor | `MAP → PLAN → EXECUTE → REVIEW → VERIFY → SHIP` |
| Quick prototype | `VISION → EXECUTE → VERIFY` |
| End of week | `RETRO` |

## Key Principles

1. **Always read STATE.md first** — Know your current position
2. **Document everything** — Plans, decisions, blockers
3. **Atomic commits** — One task = one commit
4. **Verify before proceeding** — Tests must pass
5. **Update state after each phase** — Keep context accurate
6. **Axon before every change** — Run `axon_impact` / `axon_context` before modifying symbols (if Axon MCP available)
7. **Diagrams are mandatory** — No non-trivial flow goes undiagrammed
8. **Zero silent failures** — Every failure mode must be visible

## Directory Structure

```
.agent/
|-- identity.md        # Agent persona and architecture awareness
|-- standards.md       # Engineering standards and code patterns
|-- skills/            # Specialized skill modules (Antigravity gems)
|-- workflows/         # GSD workflow definitions (this folder)
    |-- gsd.md         # This overview
    |-- gsd-map.md     # [GSD:MAP] System audit
    |-- gsd-vision.md  # [GSD:VISION] Product visioning
    |-- gsd-plan.md    # [GSD:PLAN] Execution planning
    |-- gsd-execute.md # [GSD:EXECUTE] Plan execution
    |-- gsd-review.md  # [GSD:REVIEW] Code review
    |-- gsd-verify.md  # [GSD:VERIFY] Verification
    |-- gsd-ship.md    # [GSD:SHIP] Release engineering
    |-- gsd-retro.md   # [GSD:RETRO] Retrospective
    |-- gsd-upgrade.md # [GSD:UPGRADE] Update workflows

.planning/
|-- PROJECT.md         # Vision, tech stack, system inventory
|-- REQUIREMENTS.md    # Project-specific quality rules
|-- ROADMAP.md         # Phase roadmap and progress
|-- STATE.md           # Current state (READ FIRST)
|-- phases/            # Phase-specific plans, visions, and verification reports
|-- research/          # Research artifacts and audit reports
|-- decisions/         # Architecture Decision Records (ADRs)
|-- runbooks/          # Incident response procedures
|-- retros/            # Retrospective snapshots (JSON, for trend tracking)
```

## Your Architecture (Quick Reference)

See `.agent/identity.md` for your project's architecture details, tech stack, and module inventory. The GSD framework is stack-agnostic — it works with any language, framework, or architecture.

## Code Intelligence (Axon)

If Axon MCP is configured, the following tools supercharge every GSD workflow:

| Tool | Purpose |
|------|---------|
| `axon_query` | Search the code knowledge graph |
| `axon_context` | 360° view of a symbol: callers, callees, types, community |
| `axon_impact` | Blast radius: what breaks if you change this symbol |
| `axon_dead_code` | List unreachable/unused code |
| `axon_review_risk` | PR risk score: affected symbols, missing co-changes |
| `axon_test_impact` | Find tests affected by code changes |
| `axon_coupling` | Files that historically change together |
| `axon_cycles` | Detect circular dependencies |
| `axon_call_path` | Shortest path between two symbols |
| `axon_detect_changes` | Map a diff to affected symbols |
| `axon_explain` | Narrative explanation of a symbol |
| `axon_file_context` | Full context for a file |

## Usage

Simply include the command tag in your message:

```
[GSD:MAP] I need to audit the payments module
[GSD:VISION] I want to build a customer portal
[GSD:PLAN] Plan the implementation of the new auth system
[GSD:EXECUTE] Execute PLAN-auth-migration.md
[GSD:REVIEW] Review the current branch before shipping
[GSD:VERIFY] Verify the auth implementation
[GSD:SHIP] Ship this branch
[GSD:RETRO] Run the weekly retrospective
```

The agent will follow the corresponding workflow from `.agent/workflows/`.
