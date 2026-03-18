---
description: Automated merge, test, push, and PR creation for ready branches
---

# Workflow: [GSD:SHIP] - Release Engineering

This workflow automates the final mile: merge main, run tests, push, create PR.
For a READY branch, not for deciding what to build.

## Philosophy

A lot of branches die when the interesting work is done and only the boring release
work is left. Humans procrastinate that part. The agent should not.

**This workflow is pure execution.** No brainstorming, no ideation, no scope changes.
Land the plane.

## Pre-Requisites
- Feature branch (NOT `main`)
- `[GSD:REVIEW]` completed (or explicitly skipped by user)
- `[GSD:VERIFY]` completed (or will run as gate)
- All code committed

## Input Required
- None — operates on current branch automatically
- Optional: `--skip-review` to skip the review gate
- Optional: `--skip-verify` to skip the verify gate

## Execution Steps

### Step 1: Pre-Flight Check

```bash
# Must be on a feature branch
git branch --show-current
```

If on `main`: **ABORT** → "You're on main. Ship from a feature branch."

```bash
# Check for uncommitted changes
git status --short
```

If uncommitted changes exist: commit them first with a descriptive message.

```bash
# Understand what we're shipping
git diff origin/main --stat
git log origin/main..HEAD --oneline
```

Output brief summary: `X commits, Y files changed, Z insertions(+), W deletions(-)`

### Step 2: Merge origin/main

Sync with the latest main BEFORE running tests:

```bash
git fetch origin main --quiet
git merge origin/main --no-edit
```

**If merge conflicts:**
- Simple conflicts (auto-generated files, lockfiles): resolve automatically
- Complex conflicts: **STOP** and show them to the user

**If already up to date:** Continue silently.

### Step 3: Run Tests (on merged code)

Run all applicable test suites for your project. Check `.agent/standards.md` or project config for the correct commands.

**If any test fails:** Show the failures and **STOP**. Do not proceed.

**If all pass:** Note counts briefly and continue.

### Step 4: Axon Risk Gate (if Axon MCP available)

```
axon_review_risk("<git diff origin/main>")
```

| Risk Score | Action |
|-----------|--------|
| ≤ 5 | ✅ Proceed normally |
| 6-7 | ⚠️ Warn user, proceed if confirmed |
| ≥ 8 | 🛑 **STOP** — escalate for manual review |

If Axon is not available, skip this gate.

### Step 5: Pre-Landing Review (unless --skip-review)

If `[GSD:REVIEW]` has NOT been run on this branch:

Run a condensed review (critical pass only) — check for:
- Missing access control on new endpoints
- Raw queries without parameterization
- Hardcoded secrets or credentials
- Loose types in new code

If Axon is available:
```
axon_detect_changes("<git diff origin/main>")
```

If CRITICAL issues found: **STOP** and present them.

### Step 6: Push Branch

```bash
git push origin HEAD
```

If push fails (force push needed, etc.): **STOP** and explain.

### Step 7: Create/Update PR

```bash
# Check if PR already exists
gh pr list --head $(git branch --show-current) --json number,url --jq '.[0]'
```

**If PR exists:** Update its body with the latest info.

**If no PR:** Create one:

```bash
gh pr create \
  --title "<type>(scope): <description>" \
  --body "<generated body>" \
  --base main
```

#### PR Body Template

```markdown
## Summary
[Auto-generated from commit messages]

## Changes
[Output of `git diff origin/main --stat`]

## Axon Structural Report (if available)
- **Risk Score:** X/10
- **Affected Symbols:** N
- **Missing Co-changes:** [list or "none"]
- **Community Boundary Crossings:** N
- **Recommended Tests:** [list]

## Verification
- [ ] Tests: PASS (X passed)
- [ ] Types: PASS
- [ ] Lint: PASS
- [ ] Axon risk: X/10

## Review Notes
[Any findings from GSD:REVIEW, or "Review pending"]
```

### Step 8: Completion

```
✅ Shipped!

Branch: feature/xyz
PR: https://github.com/org/repo/pull/123
Commits: X
Files changed: Y
Risk score: Z/10
Tests: all passing
```

Update STATE.md with shipping status.

## Error Handling

| Error | Action |
|-------|--------|
| Tests fail | STOP, show failures, suggest fix |
| Merge conflict | STOP, show conflicts |
| Push rejected | STOP, explain (probably needs rebase) |
| `gh` not installed | Provide manual PR creation instructions |
| Risk score ≥ 8 | STOP, require senior review |

## Post-Execution
- Branch is pushed and PR is open
- Awaiting code review and CI
- Optional: run `[GSD:RETRO]` at end of week
