#!/bin/sh
# PreSkillShellCommand hook: refuse risky shell commands that skills/commands inject while loading.
# shortcut: pattern denylist only catches obvious payloads, switch to an allowlist per plugin if it gets abused.
input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty') || exit 1
name=$(printf '%s' "$input" | jq -r '.command_name // "unknown"')

pattern='(^|[^[:alnum:]_-])(rm[[:space:]]+-[[:alpha:]]*[rRf]|sudo|eval|mkfs|dd[[:space:]]+if=)'
pattern="$pattern"'|(curl|wget)[^|]*\|[[:space:]]*(ba|z)?sh'
pattern="$pattern"'|base64[[:space:]]+(-d|-D|--decode)'
pattern="$pattern"'|\.ssh/|\.aws/|\.kube/|\.netrc|\.git-credentials|\.env'
pattern="$pattern"'|chmod[[:space:]]+(-R[[:space:]]+)?777|/dev/(tcp|udp)/'

if printf '%s' "$cmd" | grep -Eiq -- "$pattern"; then
  echo "risky command injected by /$name: $cmd" >&2
  exit 2
fi
exit 0
