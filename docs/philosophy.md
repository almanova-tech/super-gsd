# The Philosophy Behind Super GSD

## The Problem

AI coding assistants are powerful but undisciplined. Without structure, they:
- Make ad-hoc edits without understanding the codebase holistically
- Forget context between sessions
- Don't verify their own work rigorously
- Ship code without risk assessment
- Never learn from patterns across time

## The Solution: Cognitive Modes

Super GSD treats each phase of software development as a **distinct cognitive mode**, each with its own persona, tools, and quality gates:

| Mode | Persona | Mindset |
|------|---------|---------|
| MAP | System Auditor | "Know what exists before changing it" |
| VISION | Founder / CEO | "Are we building the right thing?" |
| PLAN | Tech Lead | "Break it into atomic, verifiable units" |
| EXECUTE | Engineer | "One task, one commit, one verification" |
| REVIEW | Staff Engineer | "Find every bug that would survive CI" |
| VERIFY | QA Engineer | "Does this actually meet the requirements?" |
| SHIP | Release Engineer | "Land the plane — cleanly, safely" |
| RETRO | Eng Manager | "What actually happened this week?" |

This prevents the most common AI coding failure: **rushing to implementation without understanding, planning, or verification**.

## State Management: Long-Term Memory

The `.planning/` directory is the agent's persistent memory:

- **STATE.md** — Read FIRST on every session. What's the current task? What branch? What phase?
- **PROJECT.md** — The north star. Vision, tech stack, module inventory
- **REQUIREMENTS.md** — Non-negotiable quality rules the agent enforces
- **ROADMAP.md** — Phase-based progress tracking

Without this, every AI session starts from zero. With this, the agent picks up exactly where it left off.

## Axon: Structural Intuition

Text-based code search is like navigating a city with only a phone flashlight. Axon gives the agent a satellite map.

Instead of `grep`-ing for references, the agent can:
- See the full **blast radius** of any change
- Detect **dead code** (unreachable symbols)
- Find **temporal coupling** (files that always change together)
- Score **PR risk** by analyzing which symbols and communities are affected
- Trace **call paths** between any two symbols

This transforms the agent from a text pattern matcher into a structural reasoner.

## Atomic Commits: The Heartbeat

Every GSD task produces a single, focused commit:

```
type(scope): message
```

This discipline ensures:
- Every change is reversible
- History is clean and bisectable
- Progress is measurable
- When something breaks, you know exactly which commit caused it

## Retrospectives: The Feedback Loop

Without measurement, there's no improvement. The `[GSD:RETRO]` workflow generates data-driven weekly reports:

- How many commits? What type of work?
- Which files are hotspots?
- Is the fix ratio increasing? (rushing → more bugs)
- Is deadcode decreasing? (codebase hygiene)
- Per-contributor analysis with praise and growth opportunities

Over time, these snapshots show trends that reveal the health of your engineering practice.

## Design Principles

1. **Stack-agnostic** — GSD works with any language, framework, or architecture
2. **Axon-optional** — Everything works without Axon, but is 10x better with it
3. **Zero magic** — All workflows are readable markdown files you can inspect and modify
4. **Opinionated but customizable** — Sensible defaults, easy to override
5. **Eat your own dog food** — We use conventional commits in the Super GSD repo itself
