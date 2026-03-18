# Standards: React + Node.js

## Code Standards

### TypeScript (Backend + Frontend)
```typescript
// ✅ CORRECT: Typed service with Zod validation
const CreateOrderSchema = z.object({
  items: z.array(OrderItemSchema).min(1),
  customerId: z.string().uuid(),
});

export class OrderService {
  async create(input: z.infer<typeof CreateOrderSchema>): Promise<Order> {
    const validated = CreateOrderSchema.parse(input);
    return this.repo.create(validated);
  }
}

// ❌ WRONG: any types, no validation
app.post('/orders', async (req: any, res: any) => {
  const order = await db.orders.create(req.body); // ❌ No validation!
  res.json(order);
});
```

### React Components
```tsx
// ✅ CORRECT: Typed props, loading/error states
interface OrderListProps {
  customerId: string;
}

export function OrderList({ customerId }: OrderListProps) {
  const { data, isLoading, error } = useOrders(customerId);
  if (isLoading) return <Skeleton />;
  if (error) return <ErrorState error={error} />;
  return <DataTable data={data} />;
}
```

## Performance Benchmarks
| Operation | Target |
|-----------|--------|
| API response (p50) | <50ms |
| API response (p99) | <200ms |
| Bundle size (gzipped) | <200KB |
| LCP | <2.5s |
