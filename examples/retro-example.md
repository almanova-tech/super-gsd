# Example: Retro Output

*This is a sanitized example of a [GSD:RETRO] output.*

---

# Engineering Retro: Mar 10–17, 2026

## Summary
| Metric | Value |
|--------|-------|
| Commits | 47 |
| LOC | +2,841 / -892 (net +1,949) |
| Test ratio | 24% |
| Fix ratio | 19% (9 fix / 38 feat) |
| Active contributors | 2 |
| Active days | 5/7 |
| Shipping streak | 12 days 🔥 |

## Commit Distribution
```
Hours:  08 09 10 11 12 13 14 15 16 17 18 19 20 21 22
Commits: ·  █  ██ ███ █  ·  ██ ███ ██ █  ·  ·  █  ██ █
```
Peak: 10:00-11:00 (morning focus) + 14:00-16:00 (afternoon sprint)

## Work Breakdown
| Type | Count | % |
|------|-------|---|
| feat | 28 | 60% |
| fix | 9 | 19% |
| refactor | 5 | 11% |
| docs | 3 | 6% |
| chore | 2 | 4% |

## Hotspots (files changed >5 times)
| File | Changes | Note |
|------|---------|------|
| `analytics/service.py` | 8 | Heavy iteration on KPI formulas |
| `components/KPICard.tsx` | 6 | Design refinements |
| `analytics/router.py` | 5 | API shape iteration |

## Structural Health (Axon)
- Dead code: 12 symbols (↓3 from last week — cleaned up analytics module)
- Cycles: 0 groups (clean!)
- Community integrity: OK — analytics module formed a cohesive new cluster

## Top 3 Wins
1. Analytics dashboard shipped in 3 days — from vision to production
2. Test ratio improved from 18% to 24% (targeted testing during review)
3. Dead code reduced from 15 to 12 symbols (ongoing cleanup)

## 3 Things to Improve
1. **Fix ratio creeping up** (19%) — slow down on EXECUTE, strengthen VERIFY
2. **Hotspot in service.py** (8 changes) — next feature should be planned more carefully upfront
3. **Test ratio still below 30%** — add coverage requirements to PLAN phase

## 3 Habits for Next Week
1. Run `axon_impact` BEFORE every edit (not just after)
2. Write tests in same commit as the feature (not as separate task)
3. Do a mid-week mini-retro (3 min) on Wednesday
