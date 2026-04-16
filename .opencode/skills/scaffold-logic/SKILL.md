---
name: scaffold-logic
description: Guides the Metagent agent through the full creation of new OpenCode agent projects, including directory structure, agent definition, GitHub Actions integration, and documentation.
---

# Skill: Scaffold Logic

This skill guides the Metagent agent through the scaffolding process for new OpenCode agents.

## When to use this skill

Use this skill when a user requests creating a new OpenCode agent, whether from the TUI, CLI, or GitHub.

## Workflow

### 1. Gather requirements

Before generating files, ask the user:

- **Agent name**: Short identifier in kebab-case (e.g., `code-reviewer`)
- **Description**: Brief summary of the agent's purpose (1-1024 characters)
- **Mode**: `primary` or `subagent`
- **Model**: Provider and model chosen by the developer (format `provider/model-id`). It is up to the developer to choose the LLM that best fits their needs
- **Temperature**: Value between 0.0 and 1.0
- **Permissions**: Which tools the agent needs (`bash`, `edit`, `write`, `read`, `webfetch`)
- **Permission level**: `allow`, `ask`, or `deny` per tool
- **GitHub integration**: Does it need a GitHub Actions workflow?

### 2. Create directory structure

Verify and create if they do not exist:

```
.opencode/agents/
.opencode/skills/
.github/workflows/
scripts/
```

### 3. Generate agent file

Create `.opencode/agents/<name>.md` with YAML frontmatter:

```yaml
---
description: <agent description>
mode: <primary|subagent>
model: <provider/model>
temperature: <value>
permission:
  bash: <allow|ask|deny>
  edit: <allow|ask|deny>
  write: <allow|ask|deny>
  read: <allow|ask|deny>
---
```

The body of the file should contain clear instructions for the agent.

### 4. Configure GitHub Actions (if applicable)

If the agent needs GitHub integration, create or update `.github/workflows/opencode.yml` with:

- Events: `issue_comment`, `pull_request_review_comment`, `issues`, `pull_request`
- Permissions: `id-token: write`, `contents: write`, `pull-requests: write`, `issues: write`
- Model and agent configured according to requirements

### 5. Generate documentation

Create or update the project's `README.md` with:

- Agent purpose
- How to invoke it (`@agent-name`)
- Secrets configuration instructions
- Usage examples

### 6. Create installation script

Generate `scripts/setup.sh` that:

- Validates that required tools are installed
- Creates the directory structure
- Provides instructions for configuring API keys

## Guidelines

- **Minimal permissions**: If the agent does not need bash, set `bash: deny`
- **Valid names**: Agent names must be kebab-case (regex: `^[a-z0-9]+(-[a-z0-9]+)*$`)
- **Clear descriptions**: The description should be specific enough for OpenCode to know when to invoke the agent
- **Validation**: Verify that file names and paths comply with the official documentation
- **Language**: Agent instructions are written in English by default