# Standards: Generic Project

## Code Standards

1. All functions must have type annotations
2. No hardcoded secrets — use environment variables
3. No business logic in request handlers
4. All public APIs must be documented
5. No `any`/`Any` types without justification

## Performance Benchmarks
| Operation | Target |
|-----------|--------|
| API response (p50) | <100ms |
| API response (p99) | <500ms |
