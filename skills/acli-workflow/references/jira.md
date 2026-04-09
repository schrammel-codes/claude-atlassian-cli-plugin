# acli Jira — Command Reference

## Work Items

### View

```bash
# Human-readable (key is positional)
acli jira workitem view ISSUE-KEY

# JSON output
acli jira workitem view ISSUE-KEY --json

# All fields
acli jira workitem view ISSUE-KEY --json --fields '*all'

# Specific fields
acli jira workitem view ISSUE-KEY --fields 'summary,comment'

# Open in browser
acli jira workitem view ISSUE-KEY --web

# Parse with jq
acli jira workitem view ISSUE-KEY --json | jq -r '.fields.status.name'
acli jira workitem view ISSUE-KEY --json | jq -r '.fields.description'
```

### Search

```bash
# JQL search (--jql flag required, not positional)
acli jira workitem search --jql "project = PROJECT-KEY AND status = 'In Progress'"
acli jira workitem search --jql "project = PROJECT-KEY AND priority = High" --json

# Common JQL patterns
acli jira workitem search --jql "project = PROJECT-KEY AND sprint in openSprints()"
acli jira workitem search --jql "assignee = currentUser() AND resolution = Unresolved"
acli jira workitem search --jql "project = PROJECT-KEY AND updated >= -7d ORDER BY updated DESC"
acli jira workitem search --jql "'Epic Link' = EPIC-KEY AND resolution = Unresolved"

# Pagination and limits
acli jira workitem search --jql "project = PROJECT-KEY" --paginate
acli jira workitem search --jql "project = PROJECT-KEY" --limit 20

# Count only
acli jira workitem search --jql "project = PROJECT-KEY" --count

# Search via saved filter
acli jira workitem search --filter 10001
```

### Create

```bash
acli jira workitem create --project PROJECT-KEY --summary "Fix checkout error" --type Bug
acli jira workitem create --project PROJECT-KEY --summary "Add feature X" --type Task --description "Details here"
acli jira workitem create --project PROJECT-KEY --summary "Add feature X" --type Task --assignee @me
acli jira workitem create --project PROJECT-KEY --type Task --editor

# Bulk create from JSON or CSV
acli jira workitem create-bulk --from-json issues.json
acli jira workitem create-bulk --from-csv issues.csv
acli jira workitem create-bulk --generate-json   # print example JSON structure
```

### Edit

```bash
acli jira workitem edit -k ISSUE-KEY -s "New summary"
acli jira workitem edit -k ISSUE-KEY -d "Updated description"
acli jira workitem edit -k ISSUE-KEY -a user@example.com
acli jira workitem edit -k ISSUE-KEY -a @me --yes

# Edit multiple via JQL
acli jira workitem edit --jql "project = PROJECT-KEY AND status = 'To Do'" -a @me --yes
```

### Assign

```bash
acli jira workitem assign -k ISSUE-KEY -a @me
acli jira workitem assign -k ISSUE-KEY -a user@example.com
acli jira workitem assign -k ISSUE-KEY --remove-assignee
acli jira workitem assign --jql "project = PROJECT-KEY AND status = 'In Progress'" -a @me --yes
```

### Transition

```bash
# -k for key, -s for target status
acli jira workitem transition -k ISSUE-KEY -s "In Progress"
acli jira workitem transition -k ISSUE-KEY -s "In Review"
acli jira workitem transition -k ISSUE-KEY -s "Done" --yes

# Transition multiple via JQL
acli jira workitem transition --jql "project = PROJECT-KEY AND status = 'To Do'" -s "In Progress" --yes
```

### Clone

```bash
acli jira workitem clone -k ISSUE-KEY --to-project PROJECT-KEY
acli jira workitem clone -k ISSUE-KEY --to-site other-site.atlassian.net --yes
```

### Delete / Archive / Unarchive

```bash
acli jira workitem delete -k ISSUE-KEY --yes
acli jira workitem delete --jql "project = PROJECT-KEY AND status = Done" --yes

acli jira workitem archive -k ISSUE-KEY --yes
acli jira workitem unarchive -k ISSUE-KEY --yes
```

### Comments

```bash
# List comments
acli jira workitem comment list --key ISSUE-KEY
acli jira workitem comment list --key ISSUE-KEY --json
acli jira workitem comment list --key ISSUE-KEY --paginate --json

# Add a comment
acli jira workitem comment create -k ISSUE-KEY -b "Implementation complete, see MR !123"

# Multi-line comment
acli jira workitem comment create -k ISSUE-KEY -b "$(cat <<'EOF'
First line.
Second line.
EOF
)"

# Open editor to write comment
acli jira workitem comment create -k ISSUE-KEY --editor
```

### Links

```bash
# List available link types
acli jira workitem link type

# List links on an issue
acli jira workitem link list --key ISSUE-KEY --json

# Create a link between issues
acli jira workitem link create --out KEY-1 --in KEY-2 --type Blocks
acli jira workitem link create --generate-json   # print example JSON structure

# Delete a link
acli jira workitem link delete --key ISSUE-KEY
```

### Attachments

```bash
acli jira workitem attachment list --key ISSUE-KEY --json
acli jira workitem attachment delete --key ISSUE-KEY
```

### Watchers

```bash
acli jira workitem watcher list --key ISSUE-KEY --json
acli jira workitem watcher remove --key ISSUE-KEY
```

---

## Boards & Sprints

```bash
# Search boards
acli jira board search --project PROJECT-KEY
acli jira board search --name "BOARD-NAME" --type scrum --json

# List sprints on a board
acli jira board list-sprints --id BOARD-ID
acli jira board list-sprints --id BOARD-ID --state active --json

# List work items in a sprint
acli jira sprint list-workitems --sprint SPRINT-ID --board BOARD-ID
acli jira sprint list-workitems --sprint SPRINT-ID --board BOARD-ID --json --paginate
```

---

## Projects

```bash
acli jira project list
acli jira project list --recent
acli jira project list --paginate --json
acli jira project view --key PROJECT-KEY --json
```

---

## Filters

```bash
acli jira filter list --my
acli jira filter list --favourite --json
```
