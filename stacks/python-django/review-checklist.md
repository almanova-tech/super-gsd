# Review Checklist: Python + Django

## Pass 1: CRITICAL
- [ ] No raw SQL — use Django ORM or `cursor.execute` with params
- [ ] All ViewSets/Views have `permission_classes`
- [ ] No `select_related`/`prefetch_related` missing (N+1 check)
- [ ] Migrations are backward-compatible (no column renames in same release)
- [ ] No `Model.objects.create(**request.data)` — use serializers
- [ ] CSRF protection not disabled
- [ ] File uploads validated (type, size)
- [ ] No secrets in settings.py — use env vars

## Pass 2: INFORMATIONAL
- [ ] No `type: ignore` without specific error code
- [ ] All serializer fields have explicit types
- [ ] Custom managers for complex queries
- [ ] Heavy operations use Celery tasks
- [ ] Admin registered for new models
- [ ] Tests for new views and serializers
- [ ] Conventional commit messages
