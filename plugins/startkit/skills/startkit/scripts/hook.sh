#!/bin/sh
# startkit reminder hook. Read-only: prints a reminder, writes nothing, no network.
# Usage: hook.sh prompt   (UserPromptSubmit)    hook.sh stop   (Stop)
mode="$1"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
map="$root/.startkit/PROJECT.md"
[ -f "$map" ] || exit 0
[ -f "$root/.startkit/STOPPED" ] && exit 0
input=$(cat)

case "$mode" in
  prompt)
    printf '%s' '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Startkit: read .startkit/PROJECT.md first. If this request changes the project, pick the fitting skill from its Installed skills table and run it read-only; skip skills for chat and plain questions. Ask only before changing code, deleting, installing or deploying."}}'
    ;;
  stop)
    case "$input" in
      *'"stop_hook_active":true'*|*'"stop_hook_active": true'*) exit 0 ;;
    esac
    changed=$(find "$root" -type f -newer "$map" \
      -not -path '*/.git/*' -not -path '*/node_modules/*' \
      -not -path '*/.startkit/*' -not -path '*/.claude/*' 2>/dev/null | head -1)
    [ -n "$changed" ] || exit 0
    printf '%s' '{"decision":"block","reason":"Startkit: project files changed since .startkit/PROJECT.md was updated. Update the affected sections of .startkit/PROJECT.md (and its Updated line) and append 3 lines to .startkit/SESSION.md, then finish."}'
    ;;
esac
exit 0
