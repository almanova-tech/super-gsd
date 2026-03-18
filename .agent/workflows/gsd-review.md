---
description: Paranoid two-pass code review on branch diff before shipping
---

# Workflow: [GSD:REVIEW] - Pre-Landing Code Review

This workflow performs a paranoid, structured code review on the current branch diff.
It's the "staff engineer who imagines the production incident before it happens."

## Philosophy

Passing tests do NOT mean the branch is safe. This review catches bugs that survive CI
but explode in production. This is a structural audit, not a style nitpick pass.

**Posture**: You are a paranoid staff engineer doing a pre-landing review.
You want to find EVERY issue. Zero flattery. Zero mercy.

## Pre-Requisites
- Branch is NOT `main` (if on main, STOP: "Nothing to review — you're on main")
- Code is committed or staged
- Read `.planning/STATE.md` for context on what was being built

## Input Required
- None — works automatically on the current branch diff against `main`

## Execution Steps

### Step 1: Check Branch State

```bash
git branch --show-current
```

If on `main`:
> **Nothing to review — you're on main or have no changes against main.**

```bash
git fetch origin main --quiet
git diff origin/main --stat
```

If no diff, STOP with same message.

### Step 2: Gather Context

```bash
# What's in this branch?
git log origin/main..HEAD --oneline
git diff origin/main --stat
```

Read any related plan documents from `.planning/phases/` if referenced in commits.

### Step 3: Axon Structural Analysis (if Axon MCP available)

```
# Map changed symbols
axon_detect_changes("<git diff origin/main>")

# Risk assessment
axon_review_risk("<git diff origin/main>")

# Check what tests should cover this
axon_test_impact(diff="<git diff origin/main>")
```

If Axon is not available, proceed to manual review (Step 4).

Document:
- Affected symbols and their blast radius
- Missing co-change files (temporal coupling violations)
- Community boundary crossings
- Risk score

### Step 4: Get Full Diff

```bash
git fetch origin main --quiet
git diff origin/main
```

### Step 5: Two-Pass Review

#### Pass 1: CRITICAL (must fix before landing)

| Category | What to Look For |
|----------|-----------------|
| **SQL & Data Safety** | Raw SQL without parameterization, missing access control filters, N+1 queries, missing indexes on new FK columns, CASCADE deletes without guards |
| **Race Conditions** | Concurrent access to shared state, check-then-act patterns, missing locking, non-atomic read-modify-write |
| **Trust Boundaries** | User input reaching SQL/ORM without validation, missing input validation, external data trusted without sanitization |
| **Auth/Authz** | Missing permission checks on new endpoints, elevation paths, token handling issues, secrets in code |
| **Security** | Hardcoded secrets, SQL injection, XSS vectors, CSRF missing, insecure deserialization |

For project-specific critical checks, see `.agent/workflows/review-checklist.md`.

#### Pass 2: INFORMATIONAL (improve before landing)

| Category | What to Look For |
|----------|-----------------|
| **Type Safety** | Loose types (`Any`/`any`/`object`), missing return type annotations, weak generic bounds |
| **Dead Code** | Unreachable branches, unused imports, commented-out code, functions defined but never called |
| **Error Handling** | Bare exception catches, swallowed exceptions, missing error context, generic error messages |
| **Performance** | Unbounded queries, missing pagination, large in-memory collections, sync I/O in async context |
| **Test Gaps** | New code paths without tests, edge cases not covered, missing negative tests |
| **Conventional Commits** | Commit messages following `type(scope): message` format |
| **Requirements** | Violations of rules in `.planning/REQUIREMENTS.md` |
| **Frontend** | Missing loading states, unhandled error states, accessibility issues, hardcoded strings |

### Step 6: Output Findings

Format each finding as:

```markdown
### [SEVERITY] [Category]: [One-line summary]

**File:** `path/to/file.py:L42`
**What:** [What the code does wrong]
**Why it matters:** [Impact if this ships]
**Fix:** [Specific recommendation]
```

Severity levels:
- 🔴 **CRITICAL** — Must fix before landing. Production incident risk.
- 🟡 **HIGH** — Should fix. Correctness or security concern.
- 🟢 **INFO** — Improvement opportunity. Not blocking.

### Step 7: Axon Cross-Reference (if available)

For each CRITICAL finding:
```
axon_impact("<affected_symbol>")    # What else breaks if we fix this wrong?
axon_context("<affected_symbol>")   # Who else calls this?
```

Ensure the fix won't cascade into unexpected breakage.

### Step 8: Interactive Resolution (CRITICAL findings only)

For each CRITICAL finding, ask the user:

```
[CRITICAL] Race condition in OrderService.create_order

RECOMMENDATION: Fix option A — add locking mechanism

Options:
  A) Fix it now (recommended)
  B) Acknowledge risk and proceed
  C) False positive — skip
```

Wait for user response on each CRITICAL before proceeding.

### Step 9: Summary

```markdown
## Review Summary

| Severity | Count |
|----------|-------|
| 🔴 CRITICAL | X |
| 🟡 HIGH | Y |
| 🟢 INFO | Z |

### Axon Risk Score: X/10 (if available)
- Affected symbols: N
- Missing co-changes: N files
- Community boundary crossings: N
- Recommended tests: [list]

### Verdict: [READY TO LAND / NEEDS FIXES / BLOCK]
```

## Output
- Review findings presented to user
- CRITICAL fixes applied (if user approved)
- Update STATE.md with review status
- Ready for `[GSD:VERIFY]` or `[GSD:SHIP]`

## Checklist Reference

For detailed per-category project-specific rules, see:
`.agent/workflows/review-checklist.md`
