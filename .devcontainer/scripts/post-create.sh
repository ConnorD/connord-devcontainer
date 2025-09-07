#!/bin/bash

set -e

echo "🚀 Setting up your development environment..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Install Python using uv
echo -e "${BLUE}Installing Python with uv...${NC}"
if command -v uv &> /dev/null; then
    uv python install 3.12
    uv python pin 3.12
    echo -e "${GREEN}✓ Python installed via uv${NC}"
else
    echo -e "${YELLOW}⚠ uv not found, skipping Python setup${NC}"
fi

# Install nodeenv and set up Node.js
echo -e "${BLUE}Installing nodeenv for Node.js version management...${NC}"
if command -v uv &> /dev/null; then
    uv tool install nodeenv
    
    # Create a default Node environment
    mkdir -p ~/.nodeenvs
    ~/.local/bin/nodeenv ~/.nodeenvs/default --node=lts
    
    # Add nodeenv activation to shell
    echo '' >> ~/.zshrc
    echo '# NodeEnv' >> ~/.zshrc
    echo 'source ~/.nodeenvs/default/bin/activate' >> ~/.zshrc
    
    # Activate for current session
    source ~/.nodeenvs/default/bin/activate
    
    echo -e "${GREEN}✓ nodeenv installed and Node.js LTS configured${NC}"
else
    echo -e "${YELLOW}⚠ Skipping nodeenv installation${NC}"
fi

# Install Hugo
echo -e "${BLUE}Installing Hugo...${NC}"
HUGO_VERSION="0.139.4"
HUGO_PLATFORM="Linux-64bit"

if [[ "$(uname -m)" == "arm64" || "$(uname -m)" == "aarch64" ]]; then
    HUGO_PLATFORM="Linux-ARM64"
fi

wget -q -O hugo.tar.gz "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_${HUGO_PLATFORM}.tar.gz"
tar -xzf hugo.tar.gz hugo
chmod +x hugo
sudo mv hugo /usr/local/bin/
rm hugo.tar.gz
echo -e "${GREEN}✓ Hugo v${HUGO_VERSION} installed${NC}"

# Verify installations
echo -e "\n${BLUE}Verifying installations...${NC}"
echo "----------------------------------------"

# Python
if command -v python &> /dev/null; then
    echo -e "Python: $(python --version)"
fi

# Node
if command -v node &> /dev/null; then
    echo -e "Node: $(node --version)"
fi

# Go
if command -v go &> /dev/null; then
    echo -e "Go: $(go version)"
fi

# Hugo
if command -v hugo &> /dev/null; then
    echo -e "Hugo: $(hugo version | head -n1)"
fi

# GitHub CLI
if command -v gh &> /dev/null; then
    echo -e "GitHub CLI: $(gh --version | head -n1)"
fi

# Claude Code
if command -v claude &> /dev/null; then
    echo -e "Claude Code: Available ✓"
fi

echo "----------------------------------------"
echo -e "${GREEN}✨ Development environment setup complete!${NC}"
echo -e "${YELLOW}Note: Please restart your shell or run 'source ~/.zshrc' to apply all changes${NC}"
