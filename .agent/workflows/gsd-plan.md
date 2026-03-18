---
description: Create atomic execution plan for a specific task or phase
---

# Workflow: [GSD:PLAN] - Execution Planning

This workflow creates detailed, atomic execution plans that fit within context limits.

## Pre-Requisites
- Read `.planning/STATE.md` for current position
- Read `.planning/ROADMAP.md` for phase context
- Read `.planning/REQUIREMENTS.md` for constraints

## Input Required
- **Phase Number**: Which phase from ROADMAP.md
- **Task Description**: What specific work to plan

## Execution Steps

### Step 0: Skills Discovery (MANDATORY)

**ALWAYS execute this step before any planning.**

List all available skills in `.agent/skills/` and read the `SKILL.md` of every potentially relevant skill. Document which skills will be applied in the plan.

### Step 1: Context Gathering
Gather all relevant context for the task:
- Existing implementations in the area
- Dependencies and constraints
- Success criteria from ROADMAP.md
- **Skill guidelines to apply** (from Step 0)

### Step 1.5: Axon Structural Analysis (if Axon MCP available)

**Use the Axon MCP tools to understand the code graph before planning.**

If Axon is not available, use `grep_search`, `find_by_name`, and manual code reading to gather this context.

#### 1.5a — Discover target symbols
```
axon_query("<task keywords>")
```

#### 1.5b — Map dependencies for each core symbol
For each symbol that will be created or modified:
```
axon_context("<symbol_name>")   # 360° view: callers, callees, types, community
axon_impact("<symbol_name>")    # Blast radius: what breaks if we change this
```

#### 1.5c — Check for dead code in target area
```
axon_dead_code()                # Filter results to the target module/file
```
Remove or flag dead code for cleanup in the plan.

#### 1.5d — Check temporal coupling
```
axon_coupling("<file_path>")           # Files that historically change together
```
If coupled files exist, ensure they're included in the plan.

#### 1.5e — Verify no circular dependency risk
```
axon_cycles(min_size=2)                 # Check if planned changes introduce cycles
axon_call_path("<from>", "<to>")        # Verify dependency direction is correct
```

#### 1.5f — Document findings
Include an **Axon Analysis** section in the plan with:
- Number of upstream callers that depend on modified symbols
- Blast radius depth (symbols at depth 1, 2, 3+)
- Dead code candidates found in the area
- Git-coupled files that should change together
- Circular dependency risks (if any)

### Step 2: Task Decomposition
Break the task into atomic units:
- Each unit should be completable in <30 minutes
- Each unit should be independently testable
- Each unit should produce a single commit
- **Reference applicable skill rules per task**
- **Order tasks by blast radius** — change low-impact symbols first

### Step 2.5: Mandatory Diagrams (NON-TRIVIAL PLANS ONLY)

**No non-trivial flow goes undiagrammed.** Diagrams force hidden assumptions into the open.

Produce ALL that apply using Mermaid syntax:

| Diagram Type | When Required | Example |
|-------------|--------------|--------|
| **Sequence Diagram** | Any multi-step flow (API calls, event chains, pipelines) | User → API → Service → DB |
| **State Diagram** | Any entity with lifecycle states | Order: draft → confirmed → fulfilled → closed |
| **Data Flow Diagram** | Any flow involving data transformation | CSV upload → parse → validate → enrich → persist |
| **Component/C4 Diagram** | Any cross-module integration | Module A → Module B event chain |
| **Test Matrix** | Any feature with >3 test scenarios | Input combinations × expected outputs |
| **Error Decision Tree** | Any flow with >2 failure modes | What fails → what catches it → what the user sees |

**Rules**:
- Use `mermaid` fenced code blocks in the plan document
- Quote node labels containing special characters: `id["Label (Extra)"]`
- Avoid HTML tags in labels
- If you can't diagram it, you don't understand it well enough to plan it

### Step 3: Dependency Mapping
Identify task dependencies:
- Which tasks must complete before others?
- Which tasks can run in parallel?
- What external blockers exist?
- **Use `axon_impact` depth groups to identify cascade order** (if available)
- **Use git coupling pairs to identify files that must change together**

### Step 4: Create Plan Document

Write to `.planning/phases/PLAN-{task-id}.md`:

```markdown
# Plan: [Task Name]

## Skills Applied

| Skill | Relevance |
|-------|-----------|
| [skill-name](file:///path/to/SKILL.md) | Brief description |

## Axon Analysis (if available)

| Symbol | Callers | Blast Radius (D1/D2/D3+) | Dead Code? | Coupled Files |
|--------|---------|--------------------------|------------|---------------|
| `symbol_name` | N | X / Y / Z | No | `file_a.py`, `file_b.py` |

## NOT in Scope
[Explicit list of what we are NOT building. Be ruthlessly specific.
This prevents scope creep and sets clear expectations.]

- NOT building: [thing A]
- NOT building: [thing B]
- Deferred to Phase N: [thing C]

## Context
[Brief description of what this plan achieves]

## Success Criteria
- [ ] Criterion 1
- [ ] Criterion 2

## Diagrams
[Mandatory for non-trivial plans. Include all applicable diagram types from Step 2.5.]

## Failure Modes Registry

| Failure | Trigger | Impact | Mitigation | Tested? |
|---------|---------|--------|------------|---------|
| [name] | [condition] | [severity] | [how handled] | [ ] |

## Tasks

### Task 1: [Name]
**Skill**: `skill-name` rule X
**Files:** `path/to/file.py`
**Action:**
[Specific code changes]
**Verify:** How to verify this task is complete
**Commit:** `type(scope): message`

### Task 2: [Name]
...

## Rollback Plan
If this plan fails, revert by:
1. Step 1
2. Step 2

## Estimated Duration
- Total: X minutes
- Per task: ~Y minutes each
```

### Step 5: Plan Validation

Validate the plan against `.planning/REQUIREMENTS.md`:
- [ ] All changes comply with project requirements
- [ ] All relevant skills have been consulted
- [ ] Axon impact analysis performed for all modified symbols (if available)
- [ ] No unreviewed blast radius at depth 1 (direct callers)
- [ ] Dead code in target area flagged for cleanup

## Output
- Plan document in `.planning/phases/`
- Update STATE.md with plan status
- Skills applied are documented

## Post-Execution
Ready for [GSD:EXECUTE] with the created plan
