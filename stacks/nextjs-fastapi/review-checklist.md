# Review Checklist: Next.js + FastAPI

## Pass 1: CRITICAL
- [ ] No raw SQL — use SQLAlchemy ORM or parameterized queries only
- [ ] All new tables have proper access control
- [ ] All PKs use consistent UUID type
- [ ] All timestamps use `TIMESTAMPTZ` (UTC)
- [ ] No `CASCADE` deletes without guard logic
- [ ] New FK columns have indexes
- [ ] Alembic migrations are backward-compatible
- [ ] No business logic in FastAPI routers — service layer only
- [ ] All router inputs validated by Pydantic v2 models
- [ ] No hardcoded secrets — use env vars
- [ ] Permission checks on all new endpoints

## Pass 2: INFORMATIONAL
- [ ] No `Any` types in Python
- [ ] No `any` types in TypeScript
- [ ] All functions have return type annotations
- [ ] No synchronous I/O in async functions
- [ ] Loading states for async UI operations
- [ ] Error states handled (not just happy path)
- [ ] Design tokens used — no hardcoded colors
- [ ] Numbers use `var(--font-mono)` + `tabular-nums`
- [ ] Keyboard navigation works for new elements
- [ ] New code has test coverage
- [ ] Conventional commit messages

## DO NOT Flag
- `Depends()` in FastAPI routers (dependency injection)
- `Base.metadata` in Alembic migrations
- `model_validator(mode="before")` in Pydantic
- Test files using `Any` for mocks
