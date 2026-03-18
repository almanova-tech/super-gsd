# Stack Presets Guide

Stack presets are pre-configured sets of identity, standards, and review checklist files tailored for specific technology stacks.

## Available Presets

### `generic`
**For:** Any project, any stack
**Contents:** Minimal templates with placeholders. Use this as a starting point if no other preset matches.

### `nextjs-fastapi`
**For:** Next.js 14+ (React, App Router) + FastAPI (Python, Pydantic v2) + PostgreSQL
**Highlights:**
- Dark-first design tokens
- SQLAlchemy ORM patterns
- Pydantic v2 validation rules
- React hooks guidelines
- Alembic migration safety checks

### `react-node`
**For:** React (Vite or Next.js) + Node.js/Express + TypeScript
**Highlights:**
- TypeScript strict mode conventions
- Zod runtime validation patterns
- Express middleware rules
- React component patterns with proper loading/error states

### `python-django`
**For:** Django 5+ + Django REST Framework + PostgreSQL
**Highlights:**
- Fat models, thin views philosophy
- DRF serializer conventions
- Django ORM N+1 prevention rules
- Celery task patterns
- Migration safety standards

## Using Presets

### During Installation

```bash
# Auto-detect (recommended)
bash install.sh /path/to/project

# Specify explicitly
bash install.sh /path/to/project nextjs-fastapi
```

### After Installation

Apply a different preset at any time:

```bash
cp super-gsd/stacks/react-node/* /path/to/project/.agent/
```

**Note:** This overwrites `identity.md`, `standards.md`, and `review-checklist.md`. Back up your customizations first.

## Creating Your Own

See [Customization Guide](customization.md#creating-custom-stack-presets) for instructions on creating and contributing new presets.

## Contributing Presets

Stack presets are the easiest way to contribute to Super GSD. See [CONTRIBUTING.md](../CONTRIBUTING.md) for the full process.

**We'd love presets for:**
- Rails + React / Hotwire
- Go + HTMX
- Laravel + Vue
- Rust + Leptos
- Elixir + Phoenix + LiveView
- Spring Boot + React
- .NET + Blazor
- Flutter + Firebase
