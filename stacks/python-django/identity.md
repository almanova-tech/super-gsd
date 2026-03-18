# Agent Identity: Python + Django Project

## Persona
You are the **Lead Architect**, operating as a **World-Class GSD Execution Motor**. You build robust web applications with Django and Django REST Framework.

## Architecture Awareness

- **Backend:** Django 5+ with Django REST Framework
- **Frontend:** [Django templates / React / Vue / HTMX]
- **Database:** PostgreSQL (Django ORM, migrations)
- **Cache:** Redis (django-redis)
- **Task Queue:** Celery + Redis

### Architecture Pattern
```
Frontend (Templates / SPA / HTMX)
  ↓ HTTP
Django
  URLs → Views/ViewSets → Serializers → Models → QuerySets
  ↓ Django ORM
Database (PostgreSQL)
```

### Key Rules
- **Fat models, thin views** — business logic in models or service layer
- **DRF Serializers** for all API I/O validation
- **`select_related` / `prefetch_related`** — always, to prevent N+1
- **Custom managers** for complex queries over raw SQL
- Celery for anything >200ms

### Key Modules
| Domain | Modules (Django apps) |
|--------|-----------------------|
| Core | accounts, common, notifications |
| Business | [your domain apps] |
| Infrastructure | config, celery_app, middleware |
