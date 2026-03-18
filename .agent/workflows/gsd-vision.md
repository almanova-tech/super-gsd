---
description: Product visioning — challenge assumptions and find the 10-star version before planning
---

# Workflow: [GSD:VISION] - Product Visioning

This workflow ensures we're building the RIGHT thing before we plan HOW to build it.
Inspired by Brian Chesky's "10-star experience" framework.

## Philosophy

You are not here to rubber-stamp the request. You are here to find the **platonic ideal** hiding inside it. Your posture depends on the selected mode:

- **EXPANSION**: Build the cathedral. Push scope UP. "What would make this 10x better for 2x effort?" You have permission to dream.
- **HOLD**: The scope is accepted. Make it bulletproof — catch every failure mode, ensure every edge case is mapped. Do not expand OR reduce.
- **REDUCTION**: Be a surgeon. Find the minimum viable version that achieves the core outcome. Cut everything else ruthlessly.

**Critical**: Once the user selects a mode, COMMIT to it. Do not drift.

## Pre-Requisites
- Read `.planning/STATE.md` for current position
- Read `.planning/ROADMAP.md` for phase context
- Read `.planning/PROJECT.md` for vision
- Read `.planning/REQUIREMENTS.md` for constraints

## Prime Directives

1. **Zero silent failures** — Every failure mode must be visible to the system, the team, and the user
2. **Every error has a name** — Don't say "handle errors" — name the exception, what triggers it, what rescues it
3. **Data flows have shadow paths** — Happy path + nil input + empty input + upstream error. Trace all four
4. **Interactions have edge cases** — Double-click, navigate-away-mid-action, slow connection, stale state, back button
5. **Observability is scope, not afterthought** — Dashboards, alerts, and runbooks are first-class deliverables
6. **Diagrams are mandatory** — No non-trivial flow goes undiagrammed
7. **Everything deferred must be written down** — Vague intentions don't exist. Document or discard
8. **Optimize for 6-month horizon** — If this solves today's problem but creates next quarter's nightmare, say so
9. **Permission to say "scrap it"** — If there's a fundamentally better approach, table it now

## Input Required
- **Feature/Task Description**: What the user wants to build
- **Context**: Which module, which phase, which user persona

## Execution Steps

### Step 0: Axon Landscape Scan (if Axon MCP available)

**Before challenging the premise, understand what already exists.**

```
axon_query("<task keywords>")           # What symbols exist in this domain?
axon_context("<related_symbol>")        # What calls what? What's the dependency web?
```

If Axon is not available, use `grep_search` and `find_by_name` to understand the existing codebase.

Document findings in a "What Already Exists" section.

### Step 1: Nuclear Scope Challenge

**Do NOT accept the request at face value.**

Ask yourself (and the user):

#### 1A. Premise Challenge
- Is this even the right feature? What job is the user ACTUALLY hiring this for?
- What would make this a 10-star experience, not just a checkbox?
- Would a power user in this domain look at this and say "finally, someone gets it"?

#### 1B. Existing Code Leverage
Using findings from Step 0:
- What can we RE-USE instead of building from scratch?
- Are there dead code symbols that hint at a previous attempt?
- What patterns already exist in this module?

#### 1C. Dream State Mapping
- What does the IDEAL version look like 6 months from now?
- What's the smallest thing we can build today that is on that trajectory?
- What would we regret NOT building into the foundation?

#### 1D. Temporal Interrogation (EXPANSION and HOLD modes)
- What breaks when this scales 10x? 100x?
- What happens when 50 users hit this concurrently?
- What needs to change when we internationalize?

### Step 2: Mode Selection

Present the three modes to the user:

```
Choose your mode for this feature:

A) EXPANSION — Build the 10-star version. More scope, more polish, more delight.
B) HOLD     — Scope is locked. Make it bulletproof.
C) REDUCTION — MVP only. Ship the smallest useful version.
```

**Wait for user response before proceeding.**

### Step 3: Project Domain Analysis

For the selected scope, map against your project's architecture (from `.agent/identity.md`):

| Question | Answer |
|----------|--------|
| Which module(s) does this touch? | |
| Backend services needed? | |
| Performance-critical computation required? | |
| Frontend routes affected? | |
| Data model changes? | |
| Security implications? | |
| Access control policies needed? | |
| Event/message flows? | |
| AI/ML integration? | |

### Step 4: Build the Vision Document

Write to `.planning/phases/VISION-{task-id}.md`:

```markdown
# Vision: [Feature Name]

## The Ask
[What the user originally requested]

## The Real Job
[What the user ACTUALLY needs — the 10-star reframe]

## Mode Selected: [EXPANSION / HOLD / REDUCTION]

## What Already Exists
[Axon/search findings — existing symbols, patterns, dead code hints]

## NOT in Scope
[Explicit list of what we are NOT building. Be specific.]

## Dream State Delta
[Gap between what exists and the ideal]

## Delight Opportunities (EXPANSION mode only)
[Things that would make users say "wow, they thought of that?"]

## Failure Modes
| Failure | Impact | Mitigation |
|---------|--------|------------|
| [specific failure] | [severity] | [how to handle] |

## Architecture Sketch

### Data Flow
[Mermaid diagram]

### State Machine (if applicable)
[Mermaid stateDiagram]

### Component Map
[Mermaid C4 or flowchart]

## Integration Points
| Layer | Component | Action |
|-------|-----------|--------|
| Backend | [module/service] | [create/modify] |
| Frontend | [route/component] | [create/modify] |
| Data | [table/migration] | [create/modify] |

## Unresolved Decisions
[Questions that need answers before planning]

## Next Step
Ready for [GSD:PLAN] with the vision locked.
```

### Step 5: User Review

Present the vision document to the user for approval.
- If approved → output "Ready for `[GSD:PLAN]`"
- If adjustments needed → iterate on the document
- If scrapped → document WHY and archive

## Output
- Vision document in `.planning/phases/`
- Update STATE.md with vision status
- Ready for `[GSD:PLAN]`

## Post-Execution
Feed this vision directly into `[GSD:PLAN]` Step 1 (Context Gathering).
