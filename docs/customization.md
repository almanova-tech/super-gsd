# Customizing Super GSD

## Files You Should Customize

After installation, these files need your project's details:

| File | What to Customize |
|------|------------------|
| `.agent/identity.md` | Project name, tech stack, key modules, communication style |
| `.agent/standards.md` | Design tokens, code patterns, performance benchmarks |
| `.agent/workflows/review-checklist.md` | Project-specific review items for each pass |
| `.planning/PROJECT.md` | Vision, system inventory, team |
| `.planning/REQUIREMENTS.md` | Quality rules (add/remove as needed) |

## Creating Custom Stack Presets

A stack preset is just 3 files in a `stacks/<name>/` directory:

```
stacks/your-stack/
├── identity.md
├── standards.md
└── review-checklist.md
```

During installation, these files are copied to `.agent/`, giving the agent immediate knowledge of your stack.

### Tips for Good Presets

1. **Be opinionated** — vague standards are unenforceable
2. **Show ✅/❌ examples** — concrete patterns beat abstract rules
3. **Include performance targets** — measurable benchmarks
4. **Add a DO NOT Flag section** — prevent false positives in review

## Customizing Workflows

### Adding Custom Workflows

Create a new `.agent/workflows/your-workflow.md` with frontmatter:

```yaml
---
description: Your custom workflow description
---
```

Add the first line as `# CUSTOM` to prevent `/gsd-upgrade` from overwriting it:

```markdown
# CUSTOM
---
description: Our custom deployment workflow
---

# Workflow: [GSD:DEPLOY] - Custom Deployment
...
```

### Modifying Existing Workflows

You can modify any workflow file directly. To protect your changes from `/gsd-upgrade`, add `# CUSTOM` as the first line.

## Adding Requirements

The `.planning/REQUIREMENTS.md` file uses category prefixes:

| Prefix | Category |
|--------|----------|
| `DATA-*` | Data integrity |
| `CODE-*` | Code quality |
| `ARCH-*` | Architecture |
| `PERF-*` | Performance |
| `SEC-*` | Security |
| `ACC-*` | Accessibility |

Add your own:

```markdown
| PERF-04 | All API responses include cache headers | CDN efficiency |
| SEC-04 | Rate limiting on all public endpoints | DDoS protection |
```

## Turning Off Axon

GSD works without Axon. All Axon steps in workflows are conditional:

> "if Axon MCP available" / "if Axon is not available, skip to..."

If you don't install Axon, the workflows automatically skip structural analysis steps and fall back to `grep_search` and `find_by_name`.
