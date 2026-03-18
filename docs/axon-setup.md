# Axon Setup Guide

Axon is a graph-powered code intelligence engine that gives the AI agent structural awareness of your codebase. It's bundled with Super GSD but requires indexing and MCP configuration.

## Installation

Axon is installed automatically by the Super GSD installer. To install manually:

```bash
cd super-gsd
pip install ./axon
```

Verify installation:
```bash
axon --version
```

## Indexing Your Codebase

Before Axon can provide intelligence, it needs to build a knowledge graph:

```bash
cd /path/to/your/project
axon index .
```

This will:
- Parse your codebase using tree-sitter parsers
- Build a symbol graph (functions, classes, methods, imports)
- Detect call relationships and type references
- Run community detection (Leiden algorithm)
- Analyze git history for temporal coupling
- Store everything in a local KuzuDB database

**First indexing** takes a few minutes depending on codebase size. Subsequent indexes are incremental.

## Configuring MCP

Add Axon MCP to your Antigravity settings:

### Single Repository

```json
{
  "mcpServers": {
    "axon": {
      "command": "axon",
      "args": ["mcp", "--repo", "."]
    }
  }
}
```

### Multiple Repositories

```json
{
  "mcpServers": {
    "axon-frontend": {
      "command": "axon",
      "args": ["mcp", "--repo", "/path/to/frontend"]
    },
    "axon-backend": {
      "command": "axon",
      "args": ["mcp", "--repo", "/path/to/backend"]
    }
  }
}
```

## Available MCP Tools

Once configured, the agent has access to these tools:

| Tool | Purpose | GSD Workflows |
|------|---------|---------------|
| `axon_query` | Hybrid search across the knowledge graph | MAP, PLAN |
| `axon_context` | 360° view of a symbol (callers, callees, types) | PLAN, EXECUTE |
| `axon_impact` | Blast radius analysis | EXECUTE, REVIEW |
| `axon_dead_code` | Unreachable code detection | MAP, RETRO |
| `axon_review_risk` | PR risk scoring | REVIEW, SHIP |
| `axon_test_impact` | Affected test identification | EXECUTE, VERIFY |
| `axon_coupling` | Temporal coupling from git history | PLAN, EXECUTE |
| `axon_cycles` | Circular dependency detection | MAP |
| `axon_call_path` | Shortest path between symbols | PLAN |
| `axon_detect_changes` | Map diffs to affected symbols | REVIEW, VERIFY |
| `axon_explain` | Narrative explanation of a symbol | MAP |
| `axon_file_context` | Full file analysis | MAP |
| `axon_communities` | Code cluster detection | MAP |

## Re-indexing

Re-index when your codebase changes significantly:

```bash
axon index . --force
```

Or set up a git hook to re-index after pulls:

```bash
# .git/hooks/post-merge
#!/bin/bash
axon index . &
```

## Troubleshooting

### "axon: command not found"
Ensure pip installed to a directory in your PATH:
```bash
pip show axoniq | grep Location
```

### "No symbols found"
Axon needs tree-sitter parsers for your language. Check supported languages:
```bash
axon languages
```

### "MCP connection failed"
Verify Axon MCP runs:
```bash
axon mcp --repo .
```
Should output MCP JSON-RPC protocol messages.

### Slow indexing
For large codebases (>100K LOC), initial indexing may take 5-10 minutes. Use `--exclude` to skip irrelevant directories:
```bash
axon index . --exclude "node_modules,dist,build,.venv"
```
