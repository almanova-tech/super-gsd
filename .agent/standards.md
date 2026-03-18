# Standards: [Your Project Name] Engineering Standards

<!--
  INSTRUCTIONS: Define YOUR project's coding standards here.
  This file is referenced by GSD:EXECUTE and GSD:REVIEW.
  Be specific — vague standards are unenforceable.
-->

## Design Language: [Your Design System Name]

<!--
  (Frontend projects only)
  Define your visual tokens, component patterns, and design rules.
  Delete this section if your project is backend-only.
-->

### Visual Tokens

```css
/* Define your design tokens (example below — replace with yours) */
:root {
  /* Surfaces */
  --surface-base: #ffffff;
  --surface-raised: #f9fafb;

  /* Text */
  --text-primary: #111827;
  --text-secondary: #6b7280;
  --text-muted: #9ca3af;

  /* Borders */
  --border-default: #e5e7eb;

  /* Accent */
  --accent-primary: #3b82f6;

  /* Status */
  --status-success: #22c55e;
  --status-warning: #f59e0b;
  --status-error: #ef4444;

  /* Typography */
  --font-sans: 'Inter', system-ui, sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
}
```

### Non-Negotiable Visual Rules

<!--
  List your absolute design rules. Examples:
  1. No hardcoded colors — use var(--token)
  2. Icons: Lucide only, 20px default
  3. Numbers always use monospace font
  4. Cards: border OR shadow, never both
-->

1. [Rule 1]
2. [Rule 2]
3. [Rule 3]

---

## Code Standards

### [Your Backend Language]

<!--
  Define patterns and anti-patterns for your backend.
  Show ✅ CORRECT vs ❌ WRONG examples.
-->

```
# ✅ CORRECT: Service layer pattern
class OrderService:
    async def create_order(self, user_id, dto):
        # Validate → Execute → Emit event
        await self.validate(dto)
        order = await self.repo.create(user_id, dto)
        await self.events.emit("order.created", order)
        return order

# ❌ WRONG: Business logic in request handler
@app.post("/orders")
async def create_order(dto):
    if not dto.items:            # ❌ Business logic!
        raise HTTPException(400)
    db.add(Order(**dto.dict()))   # ❌ Direct DB access!
```

### [Your Frontend Language]

<!--
  Define patterns for your frontend.
  Component conventions, state management rules, etc.
-->

```
// ✅ CORRECT: Typed components with proper error handling
// ❌ WRONG: Untyped props, missing loading/error states
```

### SQL / Database

<!--
  Define your database conventions.
  Primary key types, timestamp handling, naming conventions.
-->

```sql
-- ✅ CORRECT: Example migration pattern
-- ❌ WRONG: Anti-pattern to avoid
```

---

## Performance Benchmarks

<!--
  Define measurable performance targets.
  Every target must have a measurement method.
-->

| Operation | Target | Measurement |
|-----------|--------|-------------|
| API response (p50) | <50ms | Application logs |
| API response (p99) | <200ms | Application logs |
| Page load (LCP) | <2.5s | Lighthouse |
| Database query | <10ms | Query logs |
| Search query | <50ms | Search engine metrics |

---

## Testing Standards

<!--
  Define your testing philosophy and requirements.
-->

| Rule | Description |
|------|-------------|
| Minimum coverage | [e.g., 80% for business logic] |
| Required test types | [e.g., Unit + Integration for all services] |
| Test naming | [e.g., test_should_X_when_Y] |
| Fixtures | [e.g., No hardcoded data, use factories] |

---
*These standards are enforced during [GSD:REVIEW] and [GSD:VERIFY].*
*Last updated: [DATE]*
