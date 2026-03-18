---
description: Validate implementation against requirements and success criteria
---

# Workflow: [GSD:VERIFY] - Implementation Verification

This workflow validates that executed work meets all requirements and success criteria.

## Pre-Requisites
- Plan execution complete via [GSD:EXECUTE]
- All commits made
- Tests passing locally

## Input Required
- **Plan Path**: Path to the completed plan
- **Phase**: Current phase being verified

## Verification Layers

### Layer 1: Technical Verification

#### 1.1 Build Check
// turbo
```bash
# Run your project's build/compile check
# Examples:
# Python: python -m py_compile app/main.py
# TypeScript: npx tsc --noEmit
# Go: go build ./...
# Rust: cargo build
```

#### 1.2 Tests Pass
// turbo
```bash
# Run your project's test suite
# Examples:
# Python: pytest --tb=short -q
# Node: npm test
# Go: go test ./...
# Rust: cargo test
```

#### 1.3 Lint Check
// turbo
```bash
# Run your project's linter
# Examples:
# Python: ruff check .
# TypeScript: npm run lint
# Go: golangci-lint run
# Rust: cargo clippy
```

### Layer 1.5: Axon Structural Verification (if Axon MCP available)

If Axon is not available, skip to Layer 2.

#### 1.5a Blast Radius Audit
Run `axon_detect_changes()` on the git diff to confirm:
- All affected symbols were accounted for in the plan
- No unintended execution flows were broken
- No new dead code was introduced

#### 1.5b PR Risk Assessment
```
axon_review_risk("<git diff>")   # Full risk score: affected symbols, missing co-changes, boundary crossings
axon_test_impact(diff="<git diff>")  # Targeted test list — run ONLY these
```
- Risk score ≤ 5: proceed normally
- Risk score 6-7: review with extra care
- Risk score ≥ 8: STOP, escalate for senior review

#### 1.5c Dead Code Regression
```
axon_dead_code()   # Compare with pre-implementation count
```
- Dead code count should NOT increase after implementation
- Any new dead code must be justified or removed

#### 1.5d Module Boundary Verification
```
axon_coupling("<modified_file>")       # Check temporal coupling didn't cross module boundaries
axon_context("<core_modified_symbol>")  # Check community membership
```
- Verify modified symbols still belong to the correct functional cluster
- Flag if changes fractured a cohesive community

### Layer 2: Requirements Compliance

Cross-check each change against `.planning/REQUIREMENTS.md`. If no requirements file exists, verify against these universal standards:

| Category | Check | Status |
|----------|-------|--------|
| Data integrity | All inputs validated | ? |
| Type safety | No loose types in new code | ? |
| Error handling | All errors have context | ? |
| Security | No hardcoded secrets | ? |
| Performance | No unbounded queries | ? |
| Testing | New code has tests | ? |
| Documentation | Public APIs documented | ? |
| Commits | Conventional commit format | ? |

### Layer 3: Success Criteria Validation

For each success criterion in the plan:
- [ ] Criterion 1: [How verified]
- [ ] Criterion 2: [How verified]
- [ ] Criterion 3: [How verified]

### Layer 4: Performance Validation

If performance-critical changes, run relevant benchmarks or performance tests.

### Layer 5: Visual QA (if frontend changes)

**Use `browser_subagent` to verify visual and functional correctness.**

Skip this layer if the diff contains NO frontend file changes.

#### 5.1 Identify Affected Routes
From the diff, extract which frontend routes/pages were modified.

#### 5.2 Browser Verification
For each affected route, use the browser subagent to:
1. Navigate to the page
2. Take a screenshot
3. Check for console errors
4. Test interactive elements (buttons, forms, navigation)
5. Verify responsive layout at mobile viewport (375x812)

#### 5.3 Health Score Rubric (0-100)

| Category | Weight | Scoring |
|----------|--------|---------|
| **Console** | 15% | 100 = 0 errors, 85 = warnings only, 50 = 1 error, 0 = 3+ errors |
| **Links** | 10% | 100 = all work, 50 = some broken, 0 = critical nav broken |
| **Visual** | 20% | Layout correct, tokens used, no overflow, responsive works |
| **Functional** | 25% | Buttons work, forms submit, data loads, modals open/close |
| **UX** | 15% | Loading states shown, error states handled, keyboard nav works |
| **Performance** | 15% | Page loads <3s, no visible jank, animations smooth |

**Final Score** = Σ(category_score × weight)

| Score | Verdict |
|-------|---------|
| 90-100 | ✅ Ship it |
| 70-89 | ⚠️ Minor issues — fix or acknowledge |
| 50-69 | 🟡 Significant issues — should fix before shipping |
| <50 | 🔴 Major problems — do not ship |

## Output: Verification Report

Create `.planning/phases/VERIFY-{task-id}.md`:

```markdown
# Verification Report: [Task Name]

## Summary
- **Status**: PASS / FAIL
- **Date**: YYYY-MM-DD
- **Duration**: X minutes

## Test Results
- Tests: X passed, Y failed

## Requirements Compliance
| Requirement | Status |
|-------------|--------|
| [requirement] | ✅ / ❌ |

## Success Criteria
- [x] Criterion 1
- [x] Criterion 2

## Issues Found
(None / List issues)

## Axon Structural Report (if available)
- Dead code delta: +X / -Y (net change)
- Blast radius coverage: X/Y planned symbols verified
- Community integrity: OK / FRACTURED

## Visual QA Report (if applicable)
- Health Score: X/100
- Screenshots: [links to screenshots]

## Sign-Off
Verified by: GSD Agent
Date: YYYY-MM-DD
```

## Failure Handling

If verification fails:

1. **Identify root cause**
2. **Create fix plan** (back to [GSD:PLAN])
3. **Update STATE.md** with blocker
4. **Do not mark phase complete**

## Phase Completion

When all plans in phase verified:

1. Update ROADMAP.md phase status
2. Update STATE.md progress bar
3. Archive completed plans
4. Prepare for next phase
