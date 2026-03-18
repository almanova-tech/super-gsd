---
description: Update GSD workflows to latest version without losing customizations
---

# Workflow: [GSD:UPGRADE] - Update Super GSD

This workflow safely updates your GSD workflows to the latest version from the Super GSD repository without losing your customizations.

## Philosophy

Upgrades should be **safe, transparent, and reversible**. Your `identity.md`, `standards.md`, and `review-checklist.md` are NEVER overwritten. Only workflow files are updated.

## Pre-Requisites
- Super GSD repository cloned/available locally
- `.gsd-version` file exists in your project (created by install script)

## Execution Steps

### Step 1: Check Current Version

```bash
cat .gsd-version 2>/dev/null || echo "No version file found"
```

If no version file exists, this is likely a manual install. Create one:
```bash
echo "1.0.0" > .gsd-version
```

### Step 2: Check Available Version

```bash
# From the Super GSD repo
cat <super-gsd-path>/VERSION 2>/dev/null || echo "unknown"
```

Compare with current. If same version, report "Already up to date" and STOP.

### Step 3: Backup Current Workflows

```bash
# Create timestamped backup
BACKUP_DIR=".agent/workflows/.backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp .agent/workflows/gsd*.md "$BACKUP_DIR/"
cp .agent/workflows/review-checklist.md "$BACKUP_DIR/"
```

### Step 4: Identify Custom Files

Files with `# CUSTOM` as their first line are NEVER overwritten.

```bash
# Check which files are customized
for f in .agent/workflows/*.md; do
  head -1 "$f" | grep -q "# CUSTOM" && echo "SKIP (custom): $f" || echo "UPDATE: $f"
done
```

**Protected files (NEVER overwritten):**
- `.agent/identity.md`
- `.agent/standards.md`
- `.agent/workflows/review-checklist.md` (unless generic/template)

### Step 5: Copy New Workflows

```bash
# Copy only gsd-*.md workflow files (not identity, standards, or review-checklist)
for f in <super-gsd-path>/.agent/workflows/gsd*.md; do
  TARGET=".agent/workflows/$(basename $f)"
  # Skip if custom
  if [ -f "$TARGET" ] && head -1 "$TARGET" | grep -q "# CUSTOM"; then
    echo "SKIP: $TARGET (custom)"
  else
    cp "$f" "$TARGET"
    echo "UPDATED: $TARGET"
  fi
done
```

### Step 6: Update Version

```bash
cat <super-gsd-path>/VERSION > .gsd-version
```

### Step 7: Diff Report

Show what changed:

```bash
diff -rq "$BACKUP_DIR" .agent/workflows/ 2>/dev/null
```

Present a summary:
```
GSD Upgrade Summary:
  From: v1.0.0 → v1.1.0

  Updated:
    ✓ gsd-map.md (added new anti-pattern checks)
    ✓ gsd-review.md (improved security checklist)
    ✓ gsd-retro.md (new contributor analysis)

  Preserved (custom):
    → review-checklist.md
    → identity.md
    → standards.md

  Backup: .agent/workflows/.backup-20260318-075500/
```

### Step 8: Verify

Run a quick sanity check:
- All workflow files have valid frontmatter
- No syntax errors in markdown
- identity.md and standards.md are untouched

## Rollback

If the upgrade causes issues:

```bash
# Restore from backup
cp .agent/workflows/.backup-*/* .agent/workflows/
echo "Rolled back to previous version"
```

## Output
- Workflows updated to latest version
- Backup created in `.agent/workflows/.backup-{timestamp}/`
- `.gsd-version` updated
- Change summary displayed
