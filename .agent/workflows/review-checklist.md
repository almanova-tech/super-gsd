# Review Checklist: Project-Specific

<!--
  INSTRUCTIONS: Customize this checklist for YOUR project's tech stack.
  Referenced by [GSD:REVIEW] Pass 1 and Pass 2.
  Add, remove, or modify items based on your architecture.
-->

## Pass 1: CRITICAL — Always Check

### SQL & Data Safety
- [ ] No raw SQL string interpolation — use parameterized queries only
- [ ] All new tables have proper access control (e.g., RLS, middleware, guards)
- [ ] All new PKs use consistent type (UUID, ULID, auto-increment — per project convention)
- [ ] All timestamps use timezone-aware types (e.g., `TIMESTAMPTZ`, `DateTime(timezone=True)`)
- [ ] No `CASCADE` deletes without explicit guard logic
- [ ] New FK columns have indexes
- [ ] Migrations are backward-compatible (additive only in same release)

### Race Conditions & Concurrency
- [ ] No check-then-act patterns without locking
- [ ] Shared mutable state protected by appropriate locking mechanism
- [ ] Mutation endpoints support idempotency (where applicable)
- [ ] Background task results are idempotent on retry

### Trust Boundaries
- [ ] All handler/controller inputs validated by schema/DTO
- [ ] No business logic in request handlers (service layer only)
- [ ] External API responses validated before use
- [ ] File uploads validated (type, size, content)
- [ ] User-generated content sanitized before rendering

### Auth & Security
- [ ] New endpoints have appropriate permission checks
- [ ] No privilege escalation paths
- [ ] Secrets/credentials not hardcoded
- [ ] Sensitive data not logged
- [ ] CORS/CSRF protections in place for new endpoints

## Pass 2: INFORMATIONAL — Should Check

### Type Safety
- [ ] No loose types (`Any`/`any`/`object`) in new code
- [ ] All functions have return type annotations
- [ ] DTOs/schemas use strict types where appropriate

### Code Quality
- [ ] No business logic in handlers — service layer only
- [ ] No cross-module direct imports (use interfaces/contracts)
- [ ] New code follows existing patterns in the module
- [ ] No magic numbers — use constants or enums
- [ ] Error messages are user-facing quality

### Testing
- [ ] New public functions have at least one test
- [ ] Edge cases tested (empty input, None/null, boundary values)
- [ ] Negative tests exist (what should fail?)
- [ ] Tests use fixtures/factories, not hardcoded data

### Performance
- [ ] No unbounded queries (LIMIT/pagination required)
- [ ] No synchronous I/O in async functions
- [ ] Heavy computations offloaded to background tasks
- [ ] Cache considered for frequently-read data

### Frontend (if applicable)
- [ ] New interactive elements have unique `id` attributes
- [ ] Loading states shown during async operations
- [ ] Error states handled (not just happy path)
- [ ] Keyboard navigation works
- [ ] Design tokens used — no hardcoded colors or sizes
- [ ] Responsive layout verified at mobile breakpoints

### Conventional Commits
- [ ] Format: `type(scope): message`
- [ ] Types: feat, fix, refactor, docs, test, chore, perf
- [ ] Scope matches module name
- [ ] Message is imperative, lowercase, no period

## DO NOT Flag (Suppressions)

<!--
  List patterns that are intentional and should NOT be flagged.
  This prevents false positives during [GSD:REVIEW].
-->

These patterns are intentional and should NOT be flagged:
- Dependency injection in request handlers (e.g., `Depends()` in FastAPI)
- Type aliases using `TypeAlias` annotation
- Test files using loose types for mock objects
- Configuration/test fixture files with broad types
