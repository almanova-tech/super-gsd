# Standards: Next.js + FastAPI

## Design Language: Dark-First Modern

### Visual Tokens (define in your tokens.css)
```css
:root {
  --surface-base: #0a0a0f;
  --surface-raised: #14141a;
  --text-primary: #f0f0f3;
  --text-secondary: #a0a0b0;
  --text-muted: #606070;
  --border-default: #2a2a35;
  --accent-primary: #6366f1;
  --status-success: #22c55e;
  --status-warning: #f59e0b;
  --status-error: #ef4444;
  --font-sans: 'Inter', system-ui, sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
}
```

### Non-Negotiable Visual Rules
1. No hardcoded colors — use `var(--token)` only
2. Icons: Lucide React only, 20px default
3. Numbers: always `var(--font-mono)` + `tabular-nums`
4. Cards: border OR shadow, never both
5. Tables: dense rows (40px), horizontal borders only

## Code Standards

### Python (Backend)

```python
# ✅ CORRECT: Service layer with Pydantic DTOs
class OrderService:
    async def create_order(
        self, 
        tenant_id: UUID, 
        dto: CreateOrderDTO
    ) -> Order:
        await self._validate_stock(dto.items)
        order = await self.repo.create(tenant_id, dto)
        await self.events.publish(OrderCreated(order))
        return order

# ❌ WRONG: Logic in router
@router.post("/orders")
async def create_order(dto: CreateOrderDTO):
    if not dto.items:  # ❌ Business logic!
        raise HTTPException(400, "No items")
```

### TypeScript (Frontend)

```typescript
// ✅ CORRECT: Typed hooks with TanStack Query
const { data, isLoading } = useQuery({
  queryKey: ['orders', filters],
  queryFn: () => api.orders.list(filters),
});

// ❌ WRONG: any types, no loading state
const data: any = await fetch('/api/orders');
```

### SQL (Migrations)

```sql
-- ✅ CORRECT: Timezone-aware, indexed FKs
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);
CREATE INDEX idx_orders_user_id ON orders(user_id);
```

## Performance Benchmarks
| Operation | Target |
|-----------|--------|
| API response (p50) | <50ms |
| API response (p99) | <200ms |
| Page LCP | <2.5s |
| Database query | <10ms |
