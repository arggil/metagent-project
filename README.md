# Metagent — Framework and Agent for Creating OpenCode Agents

## What is Metagent

Metagent is **two things in one**:

1. **A framework**: A set of structures, conventions, skills, and configurations that serve as a base template for creating OpenCode agent projects.
2. **A functional agent**: A ready-to-use OpenCode agent (`@metagent`) that lives inside the framework and generates new agents automatically.

In other words, Metagent is a **meta-agent**: an agent whose purpose is to create other agents. You use it like any other OpenCode agent — by invoking it with `@metagent` — and it handles the full scaffolding: definition, configuration, GitHub integration, and documentation.

### The included agent

Metagent comes with a preconfigured agent you can use immediately:

- **`@metagent`** (`.opencode/agents/metagent.md`): Primary agent with `bash` and `edit` permissions, temperature 0.4. The LLM model is configured according to the developer's preference. Its purpose is to automate the creation of new agents for OpenCode on GitHub.

When you invoke `@metagent`, it follows a structured workflow:

1. Creates the directory structure (`.opencode/agents/`, `.github/workflows/`, `scripts/`)
2. Generates the new agent's `.md` file with YAML frontmatter
3. Configures GitHub Actions integration
4. Generates documentation (`README.md`)
5. Creates the installation script (`setup.sh`)

## Features

- **Automatic scaffolding**: Generates the complete structure of an OpenCode agent project with a single command.
- **Agent definition**: Creates `.md` files in `.opencode/agents/` with YAML frontmatter (description, mode, model, temperature, permissions).
- **GitHub Actions integration**: Configures workflows in `.github/workflows/opencode.yml` so the agent responds to `/opencode` or `/oc` mentions in issues and PRs.
- **Reusable skills**: Includes a scaffolding skill (`scaffold-logic`) that guides the agent in creating new projects.
- **Installation scripts**: Generates `setup.sh` scripts that validate the environment and configure API keys.
- **Granular permissions**: Each agent is generated with the minimum required permissions (principle of least privilege).

## Project Structure

```
metagent-project/
├── .github/
│   └── workflows/
│       └── opencode.yml          # GitHub Actions workflow
├── .opencode/
│   ├── agents/
│   │   └── metagent.md           # Metagent agent (creates other agents)
│   ├── skills/
│   │   └── scaffold-logic/
│   │       └── SKILL.md          # Scaffolding skill
│   ├── .gitignore
│   └── package.json              # Dependencies (@opencode-ai/plugin)
├── scripts/
│   ├── install-global.sh          # Global installation script
│   └── setup.sh                  # Project-local installation script
├── .gitignore
├── .ignore
├── AGENTS.md                     # Project agents documentation
├── CHANGELOG.md                  # Changelog
├── LICENSE                       # MIT License
├── opencode.json                 # OpenCode configuration
└── README.md
```

## Global Installation

Metagent can be installed globally so that the `@metagent` agent and the `scaffold-logic` skill are available in **any** OpenCode project on your machine, without needing to clone the repository each time.

### What gets installed

| Component | Source | Destination |
|-----------|--------|-------------|
| `@metagent` agent | `.opencode/agents/metagent.md` | `~/.config/opencode/agents/metagent.md` |
| `scaffold-logic` skill | `.opencode/skills/scaffold-logic/SKILL.md` | `~/.config/opencode/skills/scaffold-logic/SKILL.md` |

OpenCode discovers agents and skills from both project-local (`.opencode/`) and global (`~/.config/opencode/`) directories. Global installation makes Metagent available everywhere.

### Install globally

```bash
git clone https://github.com/arggil/metagent-project.git
cd metagent-project
chmod +x scripts/install-global.sh
./scripts/install-global.sh
```

This script:
1. Creates `~/.config/opencode/agents/` and `~/.config/opencode/skills/` if they don't exist
2. Copies `metagent.md` to `~/.config/opencode/agents/`
3. Copies `SKILL.md` to `~/.config/opencode/skills/scaffold-logic/`

### Configure the model

After global installation, edit the agent file to set your preferred LLM model:

```bash
# Open the global agent file
nano ~/.config/opencode/agents/metagent.md
```

Change the `model` line from the placeholder to your chosen model:

```yaml
model: anthropic/claude-sonnet-4-20250514   # or openai/gpt-4o, opencode/gpt-4o, etc.
```

### Uninstall globally

```bash
rm ~/.config/opencode/agents/metagent.md
rm -r ~/.config/opencode/skills/scaffold-logic
```

### Project-local vs Global

| Scope | Path | Availability |
|-------|------|-------------|
| **Global** | `~/.config/opencode/agents/` | Available in all projects |
| **Project-local** | `.opencode/agents/` | Available only in that project |

Project-local agents take precedence over global ones with the same name.

## Prerequisites

- [OpenCode](https://opencode.ai) installed (`curl -fsSL https://opencode.ai/install | bash`)
- API key from an LLM provider (the choice of provider and model is up to the developer)
- GitHub repository with the [OpenCode app](https://github.com/apps/opencode-agent) installed

## Installation

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd metagent-project
   ```

2. Run the installation script:
   ```bash
   chmod +x scripts/setup.sh
   ./scripts/setup.sh
   ```

3. Configure your API key in OpenCode:
   ```bash
   opencode
   # Then run /connect in the interface
   ```

4. Initialize OpenCode in the project:
   ```bash
   /init
   ```

## How to Use Metagent to Create New Agents

### From the OpenCode Interface (TUI)

1. Open OpenCode in the project directory:
   ```bash
   opencode
   ```

2. Invoke the Metagent agent using `@metagent`:
   ```
   @metagent Create a code review agent named "code-reviewer" that analyzes security and performance
   ```

3. Metagent will automatically generate:
   - `.opencode/agents/code-reviewer.md` with the agent definition
   - `.github/workflows/opencode.yml` updated if necessary
   - Corresponding documentation and configuration

### From GitHub (Issues and PRs)

1. Make sure the GitHub Actions workflow is configured (see `.github/workflows/opencode.yml`).

2. In an issue or PR, mention Metagent:
   ```
   /opencode @metagent create a security audit agent
   ```

3. Metagent will process the request and create the necessary files in a new branch with a PR.

### From the OpenCode CLI

```bash
opencode -p "Use @metagent to create a technical documentation agent"
```

## Creating an Agent Manually

If you prefer to create an agent manually, follow these steps:

1. Create a `.md` file in `.opencode/agents/`:
   ```bash
   # Example: .opencode/agents/my-agent.md
   ```

2. Define the YAML frontmatter:
   ```yaml
   ---
   description: Brief description of the agent
   mode: subagent
   model: <provider/model>   # Choose your preferred LLM
   temperature: 0.3
   permission:
     bash: deny
     edit: ask
   ---
   ```

3. Write the agent instructions in the body of the file.

4. Configure the agent in `opencode.json` if you need additional settings.

## Configuring GitHub Actions

To enable GitHub integration:

1. Install the [OpenCode app](https://github.com/apps/opencode-agent) on your repository.

2. Add your API keys as repository secrets:
   - Go to **Settings > Secrets and variables > Actions**
   - Add your chosen provider's API keys (e.g., `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`)
   - Add `OPENCODE_MODEL` with your preferred model (e.g., `anthropic/claude-sonnet-4-20250514`)

3. The `.github/workflows/opencode.yml` file is configured with supported events:
   - `issue_comment`: Responds to `/opencode` or `/oc` in comments
   - `pull_request_review_comment`: Responds in PR reviews
   - `issues`: Automatic issue triage
   - `pull_request`: Automatic PR review
   - `schedule`: Cron-based scheduled tasks
   - `workflow_dispatch`: Manual trigger from the GitHub UI

## Skills

Metagent includes an on-demand scaffolding skill:

- **scaffold-logic**: Guides the agent through the full process of creating a new OpenCode agent project, from directory structure to CI/CD configuration.

Skills are stored in `.opencode/skills/<name>/SKILL.md` and loaded via OpenCode's `skill` tool.

## Configuration Reference

### Agent Modes

| Mode | Description |
|------|-------------|
| `primary` | Main agent, interact with it directly. Switch with **Tab** |
| `subagent` | Specialized agent, invoked with `@name` or by another agent |

### Permissions

| Value | Behavior |
|-------|----------|
| `allow` | Allows the action without prompting |
| `ask` | Asks for user confirmation |
| `deny` | Blocks the action entirely |

### Models

Metagent is **LLM-agnostic**: it does not impose any specific model. The choice of provider and model is entirely up to the developer. The format is `provider/model-id`.

| Provider | Example format |
|----------|---------------|
| OpenCode Zen | `opencode/gpt-4o` |
| Anthropic | `anthropic/claude-sonnet-4-20250514` |
| OpenAI | `openai/gpt-4o` |

To configure the model, edit `opencode.json` or the agent frontmatter in `.opencode/agents/metagent.md`.

## Resources

- [OpenCode Documentation](https://opencode.ai/docs/)
- [OpenCode Agents](https://opencode.ai/docs/agents/)
- [OpenCode Skills](https://opencode.ai/docs/skills/)
- [GitHub Integration](https://opencode.ai/docs/github/)
- [OpenCode Permissions](https://opencode.ai/docs/permissions/)
- [GitHub Repository](https://github.com/anomalyco/opencode)

## License

MIT — See [LICENSE](LICENSE) for details.