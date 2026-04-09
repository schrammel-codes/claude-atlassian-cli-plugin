#!/bin/bash
input=$(cat)

echo "$input"
echo "PLUGIN_ROOT=${CLAUDE_PLUGIN_ROOT}" >&2

command=$(echo "$input" | jq -r '.tool_input.command // ""')

# Only run when acli is the first executable in the command
first_word=$(echo "$command" | awk '{print $1}')
if [ "$first_word" != "acli" ]; then exit 0; fi

# Skip version/auth checks themselves to avoid infinite loops
if echo "$command" | grep -qE 'acli\s+--(version|help)|acli\s+jira\s+auth|acli\s+confluence\s+auth'; then exit 0; fi

# Check acli is installed
if ! acli --version &>/dev/null; then
    jq -n '{
        hookSpecificOutput: {
            hookEventName: "PreToolUse",
            permissionDecision: "deny",
            permissionDecisionReason: "acli is not installed. Install with: brew install acli (macOS) or see https://developer.atlassian.com/cloud/acli/guides/install-acli/"
        }
    }'

    exit 1
fi

# Check authenticated — Jira and Confluence use separate auth contexts
second_word=$(echo "$command" | awk '{print $2}')

if [ "$second_word" = "jira" ] && ! acli jira auth status &>/dev/null; then
    jq -n '{
        hookSpecificOutput: {
            hookEventName: "PreToolUse",
            permissionDecision: "deny",
            permissionDecisionReason: "Not authenticated with Atlassian Jira. Run: acli jira auth login"
        }
    }'

    exit 1
fi

if [ "$second_word" = "confluence" ] && ! acli confluence auth status &>/dev/null; then
    jq -n '{
        hookSpecificOutput: {
            hookEventName: "PreToolUse",
            permissionDecision: "deny",
            permissionDecisionReason: "Not authenticated with Atlassian Confluence. Run: acli confluence auth login"
        }
    }'

    exit 1
fi

exit 0
