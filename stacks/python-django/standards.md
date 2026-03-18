# Standards: Python + Django

## Code Standards

### Django Views / DRF ViewSets
```python
# ✅ CORRECT: ViewSet with serializer validation + service layer
class OrderViewSet(ModelViewSet):
    serializer_class = OrderSerializer
    permission_classes = [IsAuthenticated]

    def perform_create(self, serializer):
        OrderService.create_order(
            user=self.request.user,
            **serializer.validated_data
        )

# ❌ WRONG: Business logic in view
class OrderView(APIView):
    def post(self, request):
        if not request.data.get('items'):  # ❌ Logic in view!
            return Response(status=400)
        Order.objects.create(**request.data)  # ❌ No validation!
```

### Django ORM
```python
# ✅ CORRECT: Prevent N+1 with select_related
orders = Order.objects.select_related('customer').prefetch_related('items').filter(status='active')

# ❌ WRONG: N+1 query
orders = Order.objects.all()
for order in orders:
    print(order.customer.name)  # ❌ N+1!
```

### Migrations
```python
# ✅ CORRECT: Backward-compatible, timezone-aware
class Migration(migrations.Migration):
    operations = [
        migrations.AddField(
            model_name='order',
            name='tracking_id',
            field=models.UUIDField(null=True),  # Nullable for existing rows
        ),
    ]
```

## Performance Benchmarks
| Operation | Target |
|-----------|--------|
| API response (p50) | <50ms |
| API response (p99) | <200ms |
| Database query | <10ms |
| Celery task pickup | <1s |
