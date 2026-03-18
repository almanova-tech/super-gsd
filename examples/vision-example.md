# Example: Vision Output

*This is a sanitized example of a [GSD:VISION] output for a fictional SaaS project.*

---

# Vision: Customer Analytics Dashboard

## The Ask
Add a basic analytics page showing customer metrics.

## The Real Job
Our customers are flying blind — they have data but no way to see patterns or act on them. They need a **real-time intelligence dashboard** that reveals hidden trends, surfaces anomalies, and recommends actions. Not a page of charts — a **decision engine with a visual interface**.

## Mode Selected: EXPANSION 🚀

## What Already Exists
- `analytics_service.py` — basic aggregation functions (sum, count by date)
- `reports/` module — CSV export only, no real-time capability
- Database has rich event data but no pre-computed aggregations
- Frontend has a placeholder `/analytics` route with a coming-soon message

**Axon analysis**: `analytics_service.aggregate_metrics` has 0 callers → dead code from a previous attempt.

## NOT in Scope
- NOT building: Predictive ML models (Phase 3)
- NOT building: White-label analytics for customers (Phase 4)
- NOT building: Custom report builder (too complex for this phase)
- Deferred: PDF export, email scheduling

## Dream State Delta
**Current**: Raw data in tables, CSV exports, no visualization
**Ideal (6mo)**: Real-time dashboard with KPIs, trend charts, anomaly detection, drill-down
**This phase**: Foundation — 5 core KPIs with trend charts, responsive layout, date range filtering

## Delight Opportunities (EXPANSION mode)
- Animated number counters on first load
- Sparkline mini-charts in the KPI cards
- "Compared to last period" percentage badges (green ↑ / red ↓)
- Auto-refresh every 30s with subtle pulse animation
- Keyboard shortcut (Cmd+K → "analytics") to jump to dashboard

## Failure Modes
| Failure | Impact | Mitigation |
|---------|--------|------------|
| Slow queries on large datasets | Dashboard unusable | Pre-compute aggregations, cache with 5min TTL |
| Missing data periods | Charts show misleading gaps | Show explicit "no data" markers |
| Timezone mismatch | Metrics show wrong day boundaries | All timestamps UTC, convert in frontend |
| Real-time update fails | Stale data shown as current | Show "last updated" timestamp prominently |

## Architecture Sketch

### Data Flow
```mermaid
flowchart LR
    Events["Event Stream"] --> Agg["Aggregation Worker"]
    Agg --> Cache["Materialized Views"]
    Cache --> API["Analytics API"]
    API --> Dashboard["React Dashboard"]
```

## Integration Points
| Layer | Component | Action |
|-------|-----------|--------|
| Backend | analytics/ service | Create — KPI computation engine |
| Backend | analytics/ router | Create — REST endpoints |
| Backend | analytics/ models | Create — materialized view models |
| Frontend | /analytics page | Create — dashboard layout |
| Frontend | KPICard component | Create — reusable metric card |
| Frontend | TrendChart component | Create — time series visualization |
| Database | mv_daily_metrics | Create — materialized view |

## Next Step
Ready for [GSD:PLAN] with the vision locked.
