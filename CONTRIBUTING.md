# Contributing to Super GSD

Thank you for your interest in making Super GSD better! 🚀

## Ways to Contribute

### 1. Add a Stack Preset (Easiest!)

The most impactful contribution is adding a preset for your tech stack:

1. Create a new directory in `stacks/` (e.g., `stacks/rails-react/`)
2. Add three files:
   - `identity.md` — Agent persona with your stack's architecture
   - `standards.md` — Coding standards with ✅/❌ examples
   - `review-checklist.md` — 2-pass review checklist (CRITICAL + INFO)
3. Submit a PR

**Stack presets we'd love to have:**
- Rails + React/Hotwire
- Go + HTMX
- Laravel + Vue
- Rust + Leptos
- Elixir + Phoenix + LiveView
- Spring Boot + React
- .NET + Blazor

### 2. Improve Workflows

- Fix unclear instructions
- Add missing edge cases
- Improve Axon integration steps
- Add new workflow variants

### 3. Add Examples

Submit sanitized real-world outputs from your GSD sessions:
- Place in `examples/`
- Remove all company/project-specific references
- Show what "great output" looks like

### 4. Improve Documentation

- Clarify getting-started steps
- Add troubleshooting guides
- Translate to other languages

## Development Setup

```bash
# Clone the repo
git clone https://github.com/almanova-tech/super-gsd.git
cd super-gsd

# Test the installer (dry run)
mkdir /tmp/test-project
bash install.sh /tmp/test-project generic

# Verify
ls -la /tmp/test-project/.agent/
ls -la /tmp/test-project/.planning/
```

## Commit Convention

We use conventional commits (eating our own dog food!):

```
feat(stacks): add rails-react preset
fix(workflows): clarify Axon conditional in gsd-plan
docs: improve getting-started guide
chore: update dependencies
```

## Code of Conduct

Be excellent to each other. We're all here to build better tools.

- Be constructive in feedback
- Assume good intentions
- Focus on the work, not the person

## PR Process

1. Fork the repo
2. Create a feature branch (`feat/my-contribution`)
3. Make your changes
4. Test with the installer
5. Submit a PR with a clear description
6. We'll review within 48 hours

## Questions?

Open an issue with the `question` label.
