# Example: Plan Output

*This is a sanitized example of a [GSD:PLAN] output for a fictional SaaS project.*

---

# Plan: Customer Analytics Dashboard (Phase 1)

## Skills Applied
| Skill | Relevance |
|-------|-----------|
| kpi-dashboard-design | Dashboard layout and metric selection |
| interaction-design | Micro-animations for number counters |

## Axon Analysis
| Symbol | Callers | Blast Radius (D1/D2/D3+) | Dead Code? | Coupled Files |
|--------|---------|--------------------------|------------|---------------|
| `aggregate_metrics` | 0 | 0/0/0 | Yes (dead) | — |
| `EventModel` | 12 | 12/8/3 | No | `event_service.py` |

## NOT in Scope
- NOT building: Custom report builder
- NOT building: PDF export
- NOT building: Real-time WebSocket streaming (polling is sufficient for v1)
- Deferred to Phase 2: Anomaly detection, drill-down views

## Context
Build the foundation analytics dashboard with 5 core KPIs, trend charts, and date range filtering.

## Success Criteria
- [ ] 5 KPI cards displaying real-time metrics
- [ ] Trend chart showing 30-day history
- [ ] Date range filter working (7d, 30d, 90d, custom)
- [ ] Dashboard loads in <2s
- [ ] Responsive at mobile breakpoints
- [ ] API response <100ms (cached)

## Diagrams

### Data Flow
```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant A as Analytics API
    participant C as Cache (Redis)
    participant DB as PostgreSQL

    U->>F: Open /analytics
    F->>A: GET /api/analytics/kpis?range=30d
    A->>C: Check cache
    alt Cache hit
        C-->>A: Cached data
    else Cache miss
        A->>DB: Query materialized view
        DB-->>A: Raw data
        A->>C: Store (TTL: 5min)
    end
    A-->>F: KPI response
    F->>U: Render dashboard
```

## Tasks

### Task 1: Create Analytics Database Layer
**Files:** `backend/analytics/models.py`
**Action:** Create materialized view model for daily metrics
**Verify:** Migration runs, view returns test data
**Commit:** `feat(analytics): add daily metrics materialized view`

### Task 2: Create Analytics Service
**Files:** `backend/analytics/service.py`
**Action:** KPI computation with caching (Redis, 5min TTL)
**Verify:** Unit tests for each KPI formula
**Commit:** `feat(analytics): add KPI computation service with caching`

### Task 3: Create Analytics API
**Files:** `backend/analytics/router.py`
**Action:** REST endpoints: GET /kpis, GET /trends
**Verify:** API returns correct JSON shape, <100ms response
**Commit:** `feat(analytics): add analytics REST endpoints`

### Task 4: Create KPI Card Component
**Files:** `frontend/components/analytics/KPICard.tsx`
**Action:** Reusable card with value, label, trend indicator, sparkline
**Verify:** Component renders with mock data, responsive
**Commit:** `feat(analytics): add KPI card component with sparkline`

### Task 5: Create Dashboard Page
**Files:** `frontend/app/analytics/page.tsx`
**Action:** Layout with 5 KPI cards, trend chart, date range filter
**Verify:** Page loads, filters work, responsive at 375px
**Commit:** `feat(analytics): add analytics dashboard page`

## Rollback Plan
If this plan fails, revert the feature branch. No database schema changes require rollback (materialized view is additive).

## Estimated Duration
- Total: ~45 minutes
- Per task: ~8-10 minutes each
