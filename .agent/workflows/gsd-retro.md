---
description: Weekly engineering retrospective with git metrics and Axon structural trends
---

# Workflow: [GSD:RETRO] - Engineering Retrospective

This workflow generates a data-driven weekly retrospective with actionable insights.
Not vibes — metrics. Not blame — growth opportunities.

## Philosophy

At the end of the week, you should know what ACTUALLY happened. How much shipped,
what kind of work was done, where time was spent, and what patterns are emerging.

The retro is team-aware: it gives the deepest treatment to the person running it,
then breaks down every contributor with specific praise and growth opportunities.

## Pre-Requisites
- Git repository with commit history
- Run from the project root

## Input Required
- **Time window**: defaults to last 7 days, configurable (`--days 14`, `--since 2026-03-01`)
- **Compare mode**: `[GSD:RETRO] compare` loads previous retro and diffs

## Execution Steps

### Step 1: Gather Raw Data

```bash
# Commits in window (default: 7 days)
git log --since="7 days ago" --format="%H|%aI|%aN|%ae|%s" --no-merges

# Files changed per commit
git log --since="7 days ago" --format="%H" --no-merges | while read h; do
  echo "---$h---"
  git diff-tree --no-commit-id --numstat -r $h
done

# Branch activity
git branch -r --sort=-committerdate | head -20
```

### Step 2: Compute Core Metrics

| Metric | How |
|--------|-----|
| **Total commits** | Count non-merge commits in window |
| **Total LOC** | Sum insertions + deletions from `--numstat` |
| **Net LOC** | Insertions - deletions |
| **Test ratio** | Lines in `test/` or `tests/` or `*.test.*` / total LOC |
| **Unique files** | Count distinct files touched |
| **Active contributors** | Count distinct authors |
| **Active days** | Count distinct calendar days with commits |

### Step 3: Commit Time Distribution

Parse ISO timestamps to find:
- Peak coding hours (histogram by hour)
- Weekend vs weekday split
- Longest coding session (consecutive commits within 90min)

```
Hours:  00 01 02 ... 08 09 10 11 12 13 14 ... 22 23
Commits: ·  ·  ·     ·  █  ██ ███ █  ██ ███    █  ·
```

### Step 4: Commit Type Breakdown

Parse conventional commit prefixes:

| Type | Count | % |
|------|-------|---|
| `feat` | | |
| `fix` | | |
| `refactor` | | |
| `test` | | |
| `docs` | | |
| `chore` | | |
| `perf` | | |

**Fix ratio**: `fix / (feat + fix)` — high fix ratio suggests rushing or missing tests.

### Step 5: Hotspot Analysis

Files changed most frequently in the window:

```bash
git log --since="7 days ago" --format="" --name-only --no-merges | sort | uniq -c | sort -rn | head -15
```

Flag any file changed >5 times as a hotspot.

### Step 6: PR/Branch Activity

```bash
# Merged PRs (if gh available)
gh pr list --state merged --search "merged:>=$(date -d '7 days ago' +%Y-%m-%d)" --json title,number,additions,deletions,changedFiles 2>/dev/null

# Open PRs
gh pr list --state open --json title,number,additions,deletions,createdAt 2>/dev/null
```

Compute:
- PRs merged this week
- Average PR size (LOC)
- Largest PR (flag if >500 LOC)

### Step 7: Axon Structural Trends (if Axon MCP available)

```
axon_dead_code()        # Current dead code count
axon_cycles(min_size=2) # Current cycle count
```

Compare with previous retro snapshot (if exists) to show:
- Dead code delta: `+X / -Y (net: Z)`
- Cycle count delta
- New community formations or splits

If Axon is not available, skip structural trends.

### Step 8: Per-Contributor Analysis

For each contributor in the window:

```markdown
### [Contributor Name]
- **Commits:** X
- **LOC:** +Y / -Z
- **Test ratio:** N%
- **Focus areas:** [top 3 directories by change count]
- **Peak hours:** HH:MM - HH:MM
- **Biggest ship:** [largest single commit or PR]
- **Praise:** [specific, genuine recognition of good work]
- **Growth opportunity:** [one constructive suggestion, framed positively]
```

### Step 9: Shipping Streak

```bash
# Count consecutive days with at least one commit
git log --format="%ad" --date=short --no-merges | sort -u
```

Track current streak and all-time record.

### Step 10: Week-over-Week Trends (if previous retro exists)

Load `.planning/retros/latest.json` and compare:

| Metric | Last Week | This Week | Delta |
|--------|-----------|-----------|-------|
| Commits | | | |
| LOC | | | |
| Test ratio | | | |
| Fix ratio | | | |
| Dead code | | | |
| Hotspots | | | |

### Step 11: Generate Narrative

Write the retro in a human, direct tone:

```markdown
# Engineering Retro: [Date Range]

## Summary
| Metric | Value |
|--------|-------|
| Commits | X |
| LOC | +Y / -Z (net N) |
| Test ratio | N% |
| Fix ratio | N% |
| Active contributors | N |
| Active days | N/7 |
| Shipping streak | N days |

## Commit Distribution
[Hour histogram]

## Work Breakdown
[Type table]

## Hotspots
[Top 5 most-changed files]

## Structural Health (Axon — if available)
- Dead code: N symbols (Δ from last week)
- Cycles: N groups
- Community integrity: OK / DRIFTING

## Your Week
[Deep personal analysis for the runner]

## Team Breakdown
[Per-contributor sections]

## Top 3 Wins
1. [specific achievement]
2. [specific achievement]
3. [specific achievement]

## 3 Things to Improve
1. [specific, actionable]
2. [specific, actionable]
3. [specific, actionable]

## 3 Habits for Next Week
1. [concrete habit]
2. [concrete habit]
3. [concrete habit]
```

### Step 12: Save Snapshot

Save structured data for trend tracking:

Write to `.planning/retros/retro-{YYYY-MM-DD}.json`:

```json
{
  "date": "YYYY-MM-DD",
  "window_days": 7,
  "metrics": {
    "commits": 0,
    "loc_added": 0,
    "loc_removed": 0,
    "test_ratio": 0.0,
    "fix_ratio": 0.0,
    "active_contributors": 0,
    "active_days": 0,
    "shipping_streak": 0
  },
  "axon": {
    "dead_code_count": 0,
    "cycle_count": 0,
    "community_count": 0
  },
  "hotspots": [],
  "contributors": []
}
```

Symlink or copy to `.planning/retros/latest.json` for easy access.

## Output
- Retro narrative in terminal output
- JSON snapshot in `.planning/retros/`
- Update STATE.md with retro date

## Compare Mode

`[GSD:RETRO] compare` loads the two most recent snapshots and outputs:
- Side-by-side metrics
- Trend arrows (↑ ↓ →)
- Narrative on what improved and what regressed
