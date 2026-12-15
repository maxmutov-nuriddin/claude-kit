#!/bin/sh
# startkit hook. Read-only: prints JSON for Claude Code, writes nothing, no network.
# Usage: hook.sh prompt   (UserPromptSubmit)    hook.sh stop   (Stop)
mode="$1"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
map="$root/.startkit/PROJECT.md"
[ -f "$map" ] || exit 0
[ -f "$root/.startkit/STOPPED" ] && exit 0
input=$(cat)

# The user's prompt text only (never paths or ids), lowercased for ASCII.
prompt_text() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$input" | jq -r '.prompt // empty' 2>/dev/null
  else
    printf '%s' "$input" | sed -E -e 's/"(cwd|transcript_path|session_id)"[[:space:]]*:[[:space:]]*"[^"]*"//g' \
      -e 's/.*"prompt"[[:space:]]*:[[:space:]]*"//'
  fi | tr 'A-Z' 'a-z'
}

has() { printf '%s' "$text" | grep -Eiq "$1"; }

# A skill counts as installed only if the map's "Installed skills" table names it.
installed() { grep -Eq "^\|[[:space:]]*([^|]*[ /:])?$1([ /|]|$)" "$map"; }

route() {
  text=$(prompt_text)
  [ -n "$text" ] || return 1
  case "$text" in /startkit*) return 1 ;; esac

  action='tekshir|tayyormi|qo.shdim|qo.shmoqchi|o.zgartirdim|yozdim|deploy|check|review|ready|added|implemented|changed|провер|добавил|готов'
  explain='nima\??$|nima uchun|nimaga|qanday ishlaydi|tushuntir|explain|what is|what.s|how does|что такое|объясни'
  if has "$explain" && ! has "$action"; then return 1; fi

  security='to.lov|tolov|payment|\bpay\b|/pay|karta|card|stripe|payme|auth|login|parol|password|jwt|token|secret|оплат|карт|авториз|парол'
  deploy='deploy|render\.com|\brender\b|netlify|vercel|heroku|railway|production|\bprod\b|деплой|выкат'
  idea='g.oya|goya|\bidea\b|arziydimi|worth it|davom ettir|to.xtat|pivot|идея|стоит ли'
  feature='qo.shdim|qo.shmoqchi|yangi funksiya|feature|refactor|o.zgartirdim|added|implemented|добавил|фич|рефактор'

  if has "$security"; then
    kind='security-sensitive change (payment, auth, card data or secrets)'
    if installed security-review; then first=security-review; else first=legal-check; fi
    then_rule="Then decide from its result: run legal-check next only if the change collects personal or payment data and the result left that open."
  elif has "$deploy"; then
    kind='deploy-readiness request'
    first=repo-doctor
    if installed deploy-checklist-web; then next=deploy-checklist-web; else next=legal-check; fi
    then_rule="Then, after reading its verdict: repo-doctor checks code health, not the release itself, so run \\\"$next\\\" next with the Skill tool for the release checks (build on the host, env on the host, rollback), using repo-doctor's findings to skip what it already covered. Skip it only if it is not installed."
  elif has "$idea"; then
    kind='request about an idea or a continue/stop decision'
    first=project-audit
    then_rule="It gives a single verdict; usually no further skill is needed."
  elif has "$feature"; then
    kind='new feature or change'
    first=repo-doctor
    then_rule="Then decide from its result: run security-review next only if the change touches auth, payment or secrets."
  else
    return 1
  fi
  installed "$first" || return 1
  return 0
}

case "$mode" in
  prompt)
    if route; then
      msg="Startkit routing (from .startkit/hook.sh): this is a $kind. REQUIRED before you answer: call the Skill tool with skill \\\"$first\\\" now (if the available skills list it with a plugin prefix, use that exact name). Use it read-only: follow its checks against the relevant files, do not edit code. Read its result. $then_rule Max 3 skills, one at a time. Then give one combined report and log the line 'Skills run: <name> -> <verdict>' for every skill you invoked in .startkit/SESSION.md. Reviewing the code by yourself does not replace invoking the skill."
    else
      msg="Startkit: read .startkit/PROJECT.md first. This message was not routed to a skill (chat, question or explanation): answer normally, no skill."
    fi
    printf '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"%s"}}' "$msg"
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
