# Agents — Metagent Project

This file documents the agents available in this project and serves as a reference for OpenCode to understand the repository structure and conventions.

## Primary Agent

### Metagent (`@metagent`)

- **File**: `.opencode/agents/metagent.md`
- **Mode**: `primary`
- **Model**: Configurable by the developer (format `provider/model-id`)
- **Temperature**: `0.4`
- **Permissions**: `bash: allow`, `edit: allow`
- **Tools**: `bash`, `edit`, `write`, `read`

**Purpose**: Automate the creation and scaffolding of new OpenCode agent projects on GitHub. Generates file structures, CI/CD workflows, installation scripts, and documentation.

**Workflow**:
1. Creates the directory structure (`.opencode/agents/`, `.github/workflows/`, `scripts/`)
2. Generates the agent `.md` file with proper YAML frontmatter
3. Configures GitHub Actions integration
4. Generates the new agent's `README.md`
5. Creates the `setup.sh` installation script

## Available Skills

### scaffold-logic

- **File**: `.opencode/skills/scaffold-logic/SKILL.md`
- **Purpose**: Scaffolding skill that guides the agent through the full creation of new OpenCode agent projects

## Project Conventions

- Agents are defined in `.md` files inside `.opencode/agents/`
- The file name becomes the agent name (e.g., `review.md` → agent `review`)
- Skills are organized in `.opencode/skills/<name>/SKILL.md` folders
- Permissions follow the `allow`/`ask`/`deny` format
- Models are specified as `provider/model-id` — it is up to the developer to choose the LLM
- Global project configuration is in `opencode.json`

## Directory Structure

```
.opencode/
├── agents/          # Agent definitions (.md with YAML frontmatter)
├── skills/          # Reusable skills (SKILL.md in subfolders)
├── .gitignore       # Ignores node_modules, package.json, etc.
└── package.json     # OpenCode plugin dependencies
```

## How to Add a New Agent

1. Create `.opencode/agents/<name>.md` with YAML frontmatter:
   ```yaml
   ---
   description: Brief description of the agent
   mode: subagent
   model: <provider/model>   # Choose your preferred LLM
   temperature: 0.3
   permission:
     bash: deny
     edit: deny
   ---
   ```
2. Write the agent instructions in the body of the file
3. If the agent needs special permissions, configure them in `opencode.json`
4. Commit the changes to the repository

## How to Add a New Skill

1. Create `.opencode/skills/<name>/SKILL.md`
2. Include YAML frontmatter with `name` and `description` (required):
   ```yaml
   ---
   name: skill-name
   description: Description of the skill (1-1024 characters)
   ---
   ```
3. Write the skill instructions in the body of the file
4. The skill will be automatically available to agents via the `skill` tool