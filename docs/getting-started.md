# Getting Started with Super GSD

## Prerequisites

- **Git** — for version control
- **Python 3.10+** — for Axon code intelligence
- **Google Antigravity** — AI coding assistant
- **GitHub CLI** (`gh`) — optional, for `[GSD:SHIP]` PR creation

## Installation

### Step 1: Clone Super GSD

```bash
git clone https://github.com/almanova-tech/super-gsd.git
cd super-gsd
```

### Step 2: Install into your project

**Linux / macOS:**
```bash
bash install.sh /path/to/your/project
```

**Windows PowerShell:**
```powershell
.\install.ps1 -TargetDir C:\path\to\your\project
```

**With a specific stack preset:**
```bash
bash install.sh /path/to/your/project nextjs-fastapi
```

### Step 3: Customize your identity

Open `.agent/identity.md` and fill in:
- Your project name
- Tech stack (backend, frontend, database)
- Key modules

### Step 4: Set your coding standards

Open `.agent/standards.md` and configure:
- Design language tokens (for frontend projects)
- Code patterns (✅ correct / ❌ wrong)
- Performance benchmarks

### Step 5: Define your requirements

Open `.planning/REQUIREMENTS.md` and review the default rules. Add project-specific requirements.

### Step 6: Index your codebase with Axon

```bash
cd /path/to/your/project
axon index .
```

### Step 7: Configure Axon MCP in Antigravity

Add this to your Antigravity MCP settings JSON:

```json
{
  "axon": {
    "command": "axon",
    "args": ["mcp", "--repo", "/path/to/your/project"]
  }
}
```

### Step 8: Start!

Open Antigravity in your project and type:

```
/gsd-map
```

This will audit your codebase and create a system audit report.

Then try:
```
/gsd-vision I want to build [your feature]
```

## Next Steps

- Read [Philosophy](philosophy.md) to understand why GSD works
- Read [Customization](customization.md) to tailor GSD to your workflow
- Read [Axon Setup](axon-setup.md) for detailed Axon configuration
