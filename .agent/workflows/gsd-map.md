---
description: Deep audit of any codebase - identifies structure, patterns, technical debt
---

# Workflow: [GSD:MAP] - System Mapping

This workflow performs a comprehensive audit of any codebase to understand its structure, patterns, and technical debt.

## Pre-Requisites
- Read `.planning/STATE.md` for current context
- Read `.planning/PROJECT.md` for vision and constraints

## Execution Steps

### Step 1: Dependency & Build System Audit
// turbo
```bash
# Identify the project type and dependencies
# Look for: package.json, requirements.txt, pyproject.toml, Cargo.toml,
#           go.mod, build.gradle, pom.xml, Gemfile, pubspec.yaml
find . -maxdepth 2 -name "package.json" -o -name "requirements*.txt" -o -name "pyproject.toml" -o -name "Cargo.toml" -o -name "go.mod" -o -name "Gemfile" -o -name "pubspec.yaml" 2>/dev/null | head -20
```

Analyze:
- Package manager and lock files
- Dependency count and age
- Known vulnerabilities (if audit tools available)
- Build scripts and entry points

### Step 2: Module/Package Structure Inventory
// turbo
```bash
# Map the project structure (top 3 levels)
find . -maxdepth 3 -type d | grep -v node_modules | grep -v __pycache__ | grep -v .git | sort | head -50
```

For each module/package, identify:
- Entry points (routers, handlers, controllers)
- Business logic (services, use cases)
- Data access (repositories, models, queries)
- Configuration files

### Step 3: Route/Endpoint Mapping

Map all exposed endpoints or routes:

```bash
# Adapt grep patterns to your framework:
# Express: grep -rn "router\.\(get\|post\|put\|delete\)" --include="*.ts" --include="*.js"
# FastAPI: grep -rn "@router\.\|@app\." --include="*.py"
# Django: grep -rn "path(" --include="*.py" | grep -v migrations
# Next.js: find app -name "route.ts" -o -name "page.tsx"
```

Create a matrix: `Route → Handler → Service → Data Layer`

### Step 4: Test Coverage Analysis
// turbo
```bash
# Find test files
find . -name "*test*" -o -name "*spec*" | grep -v node_modules | grep -v __pycache__ | wc -l

# Find source files (approximate)
find . -name "*.py" -o -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.jsx" -o -name "*.go" -o -name "*.rs" | grep -v node_modules | grep -v __pycache__ | grep -v test | wc -l
```

Compute approximate test-to-source ratio.

### Step 5: Anti-Pattern Scan
// turbo
```bash
# Loose types (adapt to your language)
# Python: grep -rn ": Any\| -> Any" --include="*.py" | head -20
# TypeScript: grep -rn ": any\|: any\[\]" --include="*.ts" --include="*.tsx" | head -20

# TODO/FIXME/HACK debt
grep -rn "TODO\|FIXME\|HACK\|XXX" --include="*.py" --include="*.ts" --include="*.tsx" --include="*.js" --include="*.go" --include="*.rs" | wc -l

# Large files (potential god objects)
find . -name "*.py" -o -name "*.ts" -o -name "*.tsx" -o -name "*.js" -o -name "*.go" -o -name "*.rs" | grep -v node_modules | xargs wc -l 2>/dev/null | sort -rn | head -15
```

### Step 6: Tech Debt Inventory

Scan for common debt indicators:
- Commented-out code blocks
- Deprecated dependency usage
- Missing documentation on public APIs
- Configuration scattered across files
- Hardcoded values that should be config

### Step 7: Axon Graph Intelligence (if Axon MCP available)

**Use the Axon MCP tools for deep structural analysis beyond text search.**

If Axon is not available, the analysis from Steps 1-6 provides sufficient coverage. Skip to Output.

#### 7a — Dead Code Report
```
axon_dead_code()   # Full dead code report with file grouping
```
Filter out known exceptions (migrations, test fixtures, entry points).
Classify remaining dead code by module and priority.

#### 7b — Architecture Clusters
```
axon_query("<module_name>")   # Discover community membership
```
Map each module's functional clusters via Leiden communities.
Identify symbols that belong to the wrong community (architecture smell).

#### 7c — Execution Flow Mapping
For each critical entry point (e.g., login, create_order, process_payment):
```
axon_context("<entry_point>")   # Trace full execution flow
```
Document the call chain depth and cross-module dependencies.

#### 7d — Git Coupling Analysis
Identify files that always change together but shouldn't (hidden coupling):
```
axon_coupling("<critical_file_path>")   # For each core file, check co-change patterns
```
Flag coupling pairs that cross module boundaries as architecture violations.

#### 7e — Circular Dependency Detection
```
axon_cycles(min_size=2)                 # Detect all circular dependency groups
```
Classify cycles: valid patterns vs real architecture issues.

#### 7f — High Fan-out / Fan-in Symbols
For critical infrastructure symbols, measure blast radius:
```
axon_impact("<symbol>", depth=2)         # Top fan-out symbols (God functions)
axon_context("<symbol>")                # Top fan-in symbols (heavily depended-upon)
```
Flag any symbol with >50 direct callers as a "foundation symbol" requiring extra protection.

## Output: System Audit Report

Generate `.planning/research/SYSTEM_AUDIT.md` with:

1. **Dependency Audit**
   - Package manager: X
   - Total dependencies: X (direct) + X (transitive)
   - Outdated: X
   - Config files: [list]

2. **Module Structure**
   - Total modules/packages: X
   - Architecture pattern: [Monolith / Modular Monolith / Microservices / Monorepo]
   - Layer summary: [Controllers → Services → Repositories → Models]

3. **Route/Endpoint Map**
   | Route | Handler | Status |
   |-------|---------|--------|
   | `GET /api/users` | `UserController.list` | ✅ Implemented |
   | `POST /api/orders` | — | 🔴 Missing |

4. **Test Coverage**
   - Test files: X
   - Source files: Y
   - Ratio: X:Y
   - Coverage gaps: [modules without tests]

5. **Anti-Pattern Count**
   - Loose types: X
   - TODO/FIXME/HACK: X
   - God files (>500 LOC): X
   - Commented-out code blocks: X

6. **Tech Debt Summary**
   | Category | Count | Priority |
   |----------|-------|----------|
   | Loose types | X | Medium |
   | Missing tests | X | High |
   | Dead code | X | Low |
   | Deprecated deps | X | Medium |

7. **Axon Structural Intelligence** (if available)
   - Dead code symbols: X (by module breakdown)
   - Functional clusters: X communities detected
   - Circular dependencies: X cycles (classify valid vs problematic)
   - Cross-module coupling violations: X pairs
   - Foundation symbols (>50 callers): X (with blast radius)
   - Critical execution flows: X traced
   - Architecture smells: (symbols in wrong community)

## Post-Execution
- Update `.planning/STATE.md` with audit results
- Create issues in `phases/` for each finding
