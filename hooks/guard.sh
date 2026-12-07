#!/usr/bin/env bash
# Claude Code PreToolUse hook for the Bash tool.
# Receives the tool call as JSON on stdin. Exit code 2 blocks the call and shows stderr to the model.
# Pattern matching is a safety net against accidents, not a security boundary.

cmd="$(tr -s '[:space:]' ' ')"

block() {
  echo "Blocked by guard.sh: $1. If this is really intended, ask the user to run it themselves." >&2
  exit 2
}

has() { printf '%s' "$cmd" | grep -Eqi -- "$1"; }

has 'rm -[a-z]*(rf|fr)[a-z]* +(/|~|\$HOME|\*|\.)( |"|$)'          && block "recursive delete of root, home, cwd or wildcard"
has 'git push[^"]*( --force| -f)'  && has '(main|master|release|prod)' && block "force push to a protected branch"
has 'git (reset --hard|clean -[a-z]*f)'                             && block "discarding uncommitted work"
has 'terraform (destroy|apply[^"]*-auto-approve)'                   && block "unreviewed infrastructure change"
has 'kubectl[^"]* (delete|drain)( |")'                              && block "destructive cluster operation"
has '(drop (table|database|schema)|truncate table)'                 && block "destructive SQL"
has '(cat|less|more|head|tail|type|bat) [^"]*\.env( |"|$)'          && block "reading a secrets file"
has '(curl|wget)[^"|]*\| *(sudo +)?(ba|z)?sh'                       && block "piping a download into a shell"

exit 0
