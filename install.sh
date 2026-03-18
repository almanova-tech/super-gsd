#!/bin/bash
# ============================================================================
# Super GSD Installer v1.0
# Installs GSD workflows + Axon code intelligence into any project
# ============================================================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Paths
SUPER_GSD_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${1:-.}"
STACK="${2:-}"
VERSION=$(cat "$SUPER_GSD_DIR/VERSION" 2>/dev/null || echo "1.0.0")

# Banner
echo ""
echo -e "${CYAN}${BOLD}  ╔═══════════════════════════════════════╗${NC}"
echo -e "${CYAN}${BOLD}  ║       🚀 Super GSD v${VERSION}             ║${NC}"
echo -e "${CYAN}${BOLD}  ║  AI Engineering Workflow Framework     ║${NC}"
echo -e "${CYAN}${BOLD}  ╚═══════════════════════════════════════╝${NC}"
echo ""
echo -e "  Target: ${BOLD}$TARGET_DIR${NC}"
echo ""

# ---- Step 1: Copy .agent/ workflows ----
if [ -d "$TARGET_DIR/.agent/workflows" ]; then
    echo -e "${YELLOW}⚠${NC}  .agent/workflows/ already exists"
    echo -e "   Updating workflow files (preserving identity.md and standards.md)..."
    
    # Copy workflows only (not identity.md or standards.md)
    cp "$SUPER_GSD_DIR/.agent/workflows/"*.md "$TARGET_DIR/.agent/workflows/" 2>/dev/null || true
    echo -e "${GREEN}✓${NC}  Workflows updated"
else
    cp -r "$SUPER_GSD_DIR/.agent" "$TARGET_DIR/.agent"
    echo -e "${GREEN}✓${NC}  Workflows installed (10 workflow files)"
fi

# ---- Step 2: Copy .planning/ (don't overwrite existing) ----
if [ -d "$TARGET_DIR/.planning" ]; then
    echo -e "${YELLOW}⚠${NC}  .planning/ already exists — preserving your data"
else
    cp -r "$SUPER_GSD_DIR/.planning" "$TARGET_DIR/.planning"
    echo -e "${GREEN}✓${NC}  Planning structure created (PROJECT, STATE, REQUIREMENTS, ROADMAP)"
fi

# ---- Step 3: Stack preset ----
if [ -n "$STACK" ]; then
    # User specified a stack
    if [ -d "$SUPER_GSD_DIR/stacks/$STACK" ]; then
        cp "$SUPER_GSD_DIR/stacks/$STACK/"* "$TARGET_DIR/.agent/" 2>/dev/null || true
        echo -e "${GREEN}✓${NC}  Stack preset applied: ${BOLD}$STACK${NC}"
    else
        echo -e "${RED}✗${NC}  Stack '$STACK' not found"
        echo -e "   Available: $(ls "$SUPER_GSD_DIR/stacks/" | tr '\n' ', ' | sed 's/,$//')"
    fi
else
    # Auto-detect stack
    echo -e "${BLUE}🔍${NC} Auto-detecting project stack..."
    DETECTED=""
    
    if [ -f "$TARGET_DIR/package.json" ] && [ -f "$TARGET_DIR/requirements.txt" -o -f "$TARGET_DIR/pyproject.toml" ]; then
        # Check if it's Next.js + Python
        if grep -q "next" "$TARGET_DIR/package.json" 2>/dev/null; then
            DETECTED="nextjs-fastapi"
        else
            DETECTED="react-node"
        fi
    elif [ -f "$TARGET_DIR/manage.py" ] || grep -rq "django" "$TARGET_DIR/requirements.txt" 2>/dev/null; then
        DETECTED="python-django"
    elif [ -f "$TARGET_DIR/package.json" ]; then
        if grep -q "next" "$TARGET_DIR/package.json" 2>/dev/null; then
            DETECTED="react-node"  # Next.js without Python backend
        else
            DETECTED="react-node"
        fi
    fi
    
    if [ -n "$DETECTED" ]; then
        echo -e "${GREEN}✓${NC}  Detected stack: ${BOLD}$DETECTED${NC}"
        cp "$SUPER_GSD_DIR/stacks/$DETECTED/"* "$TARGET_DIR/.agent/" 2>/dev/null || true
        echo -e "${GREEN}✓${NC}  Stack preset applied: ${BOLD}$DETECTED${NC}"
    else
        echo -e "${YELLOW}⚠${NC}  Could not auto-detect stack. Using generic preset."
        cp "$SUPER_GSD_DIR/stacks/generic/"* "$TARGET_DIR/.agent/" 2>/dev/null || true
        echo -e "${GREEN}✓${NC}  Generic preset applied"
    fi
fi

# ---- Step 4: Install Axon ----
echo ""
if command -v pip &>/dev/null; then
    echo -e "${BLUE}📦${NC} Installing Axon code intelligence..."
    if pip install "$SUPER_GSD_DIR/axon" --quiet 2>/dev/null; then
        echo -e "${GREEN}✓${NC}  Axon installed successfully"
    else
        echo -e "${YELLOW}⚠${NC}  Axon installation failed. Install manually:"
        echo -e "   pip install $SUPER_GSD_DIR/axon"
    fi
elif command -v pip3 &>/dev/null; then
    echo -e "${BLUE}📦${NC} Installing Axon code intelligence..."
    if pip3 install "$SUPER_GSD_DIR/axon" --quiet 2>/dev/null; then
        echo -e "${GREEN}✓${NC}  Axon installed successfully"
    else
        echo -e "${YELLOW}⚠${NC}  Axon installation failed. Install manually:"
        echo -e "   pip3 install $SUPER_GSD_DIR/axon"
    fi
else
    echo -e "${YELLOW}⚠${NC}  pip not found. Install Axon manually:"
    echo -e "   pip install $SUPER_GSD_DIR/axon"
fi

# ---- Step 5: Version stamp ----
echo "$VERSION" > "$TARGET_DIR/.gsd-version"
echo -e "${GREEN}✓${NC}  Version stamped: v${VERSION}"

# ---- Summary ----
echo ""
echo -e "${GREEN}${BOLD}  ✅ Super GSD installed successfully!${NC}"
echo ""
echo -e "  ${BOLD}Next steps:${NC}"
echo -e "  ${CYAN}1.${NC} Edit ${BOLD}.agent/identity.md${NC} with your project details"
echo -e "  ${CYAN}2.${NC} Edit ${BOLD}.agent/standards.md${NC} with your coding standards"
echo -e "  ${CYAN}3.${NC} Edit ${BOLD}.planning/PROJECT.md${NC} with your vision"
echo -e "  ${CYAN}4.${NC} Index your codebase: ${BOLD}axon index .${NC}"
echo -e "  ${CYAN}5.${NC} Add Axon MCP to Antigravity settings:"
echo ""
echo -e "     ${BOLD}\"axon\": {${NC}"
echo -e "     ${BOLD}  \"command\": \"axon\",${NC}"
echo -e "     ${BOLD}  \"args\": [\"mcp\", \"--repo\", \".\"]${NC}"
echo -e "     ${BOLD}}${NC}"
echo ""
echo -e "  ${CYAN}6.${NC} Start with: ${BOLD}/gsd-vision${NC} to plan your first task!"
echo ""
