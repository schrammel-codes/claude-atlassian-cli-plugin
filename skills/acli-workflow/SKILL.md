---
name: acli-workflow
description: Activates when the user needs to interact with Atlassian Jira or Confluence via the acli CLI — viewing issues, searching, commenting, transitioning, creating issues, or reading Confluence pages.
allowed-tools: Bash(acli:*)
---

# Atlassian CLI (acli) Workflow

**Important**: Use `acli` for all Jira and Confluence operations.

## Reference files

Before issuing Jira commands, read `skills/acli-workflow/references/jira.md`.
Before issuing Confluence commands, read `skills/acli-workflow/references/confluence.md`.

## Authentication — Jira

```bash
acli jira auth status
acli jira auth login
acli jira auth switch
```

## Authentication — Confluence

```bash
acli confluence auth status
acli confluence auth login
acli confluence auth switch
```
