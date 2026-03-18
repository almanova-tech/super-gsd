---
description: Execute a plan with atomic commits and verification
---

# Workflow: [GSD:EXECUTE] - Plan Execution

This workflow executes a plan created by [GSD:PLAN] with discipline and verification.

## Pre-Requisites
- Read `.planning/STATE.md` for current context
- Read the specific plan from `.planning/phases/`
- Verify plan has been approved

## Input Required
- **Plan Path**: Path to the plan document

## Execution Protocol

### Step 0: Skills Verification (MANDATORY)

**ALWAYS verify skills before executing any task.**

1. **Check plan's Skills Applied section**
2. **Read SKILL.md for each referenced skill**
3. **Apply skill guidelines during implementation**

### Before Each Task

1. **Read the plan task carefully**
2. **Understand the success criteria**
3. **Identify which skill rules apply**
4. **Set `task_boundary` with specific task name**
5. **Run Axon pre-edit check** (if Axon MCP available):
   ```
   axon_impact("<symbol_to_modify>")   # Know what breaks BEFORE editing
   axon_context("<symbol_to_modify>")  # Confirm callers/callees match plan
   axon_coupling("<file_path>")        # Check temporal coupling — find files that MUST change together
   ```
   If blast radius exceeds plan expectations, STOP and update plan.

   If Axon is not available, use `grep_search` to find references to the symbol you're about to modify.

### Task Execution

For each task in the plan:

#### Step 1: Implement
- Write the code exactly as specified in the plan
- **Apply relevant skill guidelines**
- If deviation needed, document why
- Follow all standards from `.agent/standards.md`

#### Step 2: Verify
- Run the verification step from the plan
- Tests must pass before proceeding
- Document any issues
- **Confirm skill rules were applied**

#### Step 3: Commit
- Use the exact commit message from the plan
- Format: `type(scope): message`
- Include co-authored-by if AI-assisted

```bash
git add <files>
git commit -m "type(scope): message

Co-authored-by: Antigravity <ai@example.com>"
```

**Post-commit Risk Check** (if Axon MCP available):
```
# Generate diff and run risk assessment
axon_review_risk("<git diff HEAD~1>")   # Risk score + missing co-changes + boundary crossings
axon_test_impact(diff="<git diff>")     # Which tests to run for this change
```
If risk score > 7/10 or missing co-change files detected, STOP and review.

### After Each Task

1. Check task off in plan document
2. Update progress in STATE.md
3. **Verify skill compliance**
4. **Run Axon post-edit verification** (if available):
   ```
   axon_detect_changes("<git diff>")   # Map diff to affected symbols and flows
   axon_test_impact(diff="<git diff>")  # Run ONLY the tests that matter
   ```
   Confirm no unintended symbols or execution flows were affected.
5. Proceed to next task or verify phase complete

## Commit Message Convention

```
type(scope): subject

- type: feat, fix, refactor, docs, test, chore, perf
- scope: module name (e.g., auth, payments, users)
- subject: imperative, lowercase, no period

Examples:
feat(auth): add OAuth2 login flow
fix(payments): correct tax rounding
refactor(users): migrate to UUIDv7 PKs
docs(planning): add architecture decision record
test(orders): add edge case tests for refunds
chore(deps): update dependencies
```

## Error Handling

If a task fails:

1. **Document the failure** in the plan
2. **Check if skill guidance was missed**
3. **Run `axon_impact` on the failing symbol** to find root cause through call graph (if available)
4. **Do not proceed** to dependent tasks
5. **Create a fix task** or escalate
6. **Update STATE.md** with blocker

## Completion

When all tasks complete:

1. Update plan status to COMPLETE
2. Update STATE.md progress
3. **Document skills that were applied**
4. Trigger [GSD:VERIFY] for validation
