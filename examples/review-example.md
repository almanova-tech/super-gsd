# Example: Review Output

*This is a sanitized example of a [GSD:REVIEW] output.*

---

## Review: feat/analytics-dashboard (5 commits, 12 files changed)

### 🔴 CRITICAL: Missing input validation on date range endpoint

**File:** `analytics/router.py:L34`
**What:** The `GET /api/analytics/kpis` endpoint accepts `start_date` and `end_date` as query parameters but doesn't validate that `start_date < end_date` or that the range isn't larger than 365 days.
**Why it matters:** A user could request `start_date=2020-01-01&end_date=2026-12-31` and trigger a query that scans 6 years of data, causing server OOM or timeout.
**Fix:** Add Pydantic validator:
```python
@field_validator('end_date')
def end_after_start(cls, v, info):
    if info.data.get('start_date') and v < info.data['start_date']:
        raise ValueError('end_date must be after start_date')
    max_range = timedelta(days=365)
    if info.data.get('start_date') and (v - info.data['start_date']) > max_range:
        raise ValueError('date range cannot exceed 365 days')
    return v
```

---

### 🟡 HIGH: Missing cache invalidation on data refresh

**File:** `analytics/service.py:L78`
**What:** KPI cache (Redis, 5min TTL) is never explicitly invalidated when new events arrive. During the 5-minute window, the dashboard shows stale data.
**Why it matters:** If a significant event happens (e.g., large order), the dashboard won't reflect it for up to 5 minutes.
**Fix:** Add event listener to invalidate cache on relevant events, or reduce TTL to 1 minute.

---

### 🟢 INFO: Unused import in KPICard component

**File:** `components/KPICard.tsx:L3`
**What:** `useState` is imported but never used (state was lifted to parent).
**Why it matters:** Dead import. Won't break anything but clutters the file.
**Fix:** Remove unused import.

---

## Review Summary

| Severity | Count |
|----------|-------|
| 🔴 CRITICAL | 1 |
| 🟡 HIGH | 1 |
| 🟢 INFO | 1 |

### Axon Risk Score: 4/10
- Affected symbols: 8
- Missing co-changes: 0
- Community boundary crossings: 1 (analytics → events)
- Recommended tests: `test_analytics_service.py`, `test_analytics_router.py`

### Verdict: NEEDS FIXES (1 CRITICAL)
