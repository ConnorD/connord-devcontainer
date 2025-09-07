# My Dev Container

A lightweight, centralized development container with all essential tools for modern development.

## Features

This Dev Container includes:

- **Base Image**: Alpine Linux (minimal footprint)
- **Shell**: Zsh (configured as default)
- **Python**: Latest via `uv` package manager
- **Node.js**: LTS via `nodeenv` for version management
- **Go**: Latest version
- **Hugo**: Extended edition for static site generation
- **GitHub CLI**: For repository management
- **Claude Code**: AI coding assistant

## Quick Start

### Option A: GitHub Codespaces (Recommended)

1. Push this repository to GitHub
2. Click "Code" → "Create codespace on main"
3. Wait for the container to build and initialize

### Option B: VS Code Dev Containers (Local)

1. Install prerequisites:
   - [Docker Desktop](https://www.docker.com/products/docker-desktop)
   - [VS Code](https://code.visualstudio.com/)
   - [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

2. Clone this repository:
   ```bash
   git clone <your-repo-url>
   cd my-devcontainer
   ```

3. Open in VS Code and click "Reopen in Container" when prompted

## Tools & Configuration

### Python Management

Python is managed via `uv`:
```bash
# Install a package
uv pip install <package>

# Create a virtual environment
uv venv

# Run a script
uv run python script.py
```

### Node.js Management

Node.js versions are managed via `nodeenv`:
```bash
# Create a new Node environment
nodeenv ~/.nodeenvs/node18 --node=18.20.0

# Activate an environment
source ~/.nodeenvs/node18/bin/activate

# Default LTS is automatically activated
```

### Go Development

Go is pre-installed with the latest version:
```bash
go version
go mod init example.com/myproject
```

### Hugo Static Sites

Hugo Extended is installed for full SCSS/Sass support:
```bash
hugo new site mysite
hugo server -D
```

### GitHub CLI

Authenticate and manage repositories:
```bash
gh auth login
gh repo clone owner/repo
gh pr create
```

### Claude Code

AI coding assistant is available:
```bash
claude --help
```

## Persistence

The container uses a Docker volume to persist your home directory across rebuilds:
- Volume name: `devcontainer-home-data`
- Mounted at: `/home/vscode`

This preserves:
- Shell history and configuration
- Git configuration
- SSH keys
- Installed packages
- Personal settings

To reset your environment:
```bash
docker volume rm devcontainer-home-data
```

## Environment Variables

Set these in your local environment before opening the container:

- `GITHUB_TOKEN`: For GitHub CLI authentication and private repository access

Example:
```bash
export GITHUB_TOKEN=ghp_your_token_here
```

## VS Code Extensions

The following extensions are automatically installed:
- Go
- Python & Pylance
- GitHub Copilot
- GitLens
- Claude Code

## Customization

### Adding More Tools

Edit `.devcontainer/devcontainer.json` and add more features:
```json
"features": {
  "ghcr.io/devcontainers/features/rust:1": {},
  "ghcr.io/devcontainers/features/docker-in-docker:2": {}
}
```

### Post-Create Script

Modify `.devcontainer/scripts/post-create.sh` to add custom setup steps.

## Troubleshooting

### Container Won't Start

1. Ensure Docker is running
2. Check Docker has enough resources allocated
3. Try rebuilding: "Dev Containers: Rebuild Container"

### Tools Not Available

1. Check the post-create script ran successfully
2. Restart your shell: `exec zsh`
3. Source the configuration: `source ~/.zshrc`

## License

MIT