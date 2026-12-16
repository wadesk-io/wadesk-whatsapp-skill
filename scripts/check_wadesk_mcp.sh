#!/usr/bin/env bash
# check_wadesk_mcp.sh - probe the local WADesk MCP server.
#
# ASCII-only output on purpose: Windows consoles may decode UTF-8 as ANSI.
#
# Usage:
#   bash check_wadesk_mcp.sh [--port 8080] [--token wad-...] [--timeout 2] [--json]
#
# Environment:
#   WADESK_MCP_TOKEN    Bearer token (optional)
#   WADESK_MCP_TIMEOUT  request timeout in seconds (default 2)
#
# Exit codes:
#    0  healthy: MCP reachable (auth verified when a token was supplied)
#   10  WADesk not installed
#   11  installed but not running
#   12  running or reachable, but MCP endpoint not usable
#   13  reachable but authentication required or failed
#   20  unsupported environment / could not determine (treat as UNKNOWN)
#   64  usage error
#
# This script never deletes files (some sandboxes block delete operations).

set -u

PORT=""
TOKEN="${WADESK_MCP_TOKEN:-}"
TIMEOUT="${WADESK_MCP_TIMEOUT:-2}"
JSON=0

usage() {
  sed -n '2,26p' "$0" | sed 's/^# \{0,1\}//'
}

while [ $# -gt 0 ]; do
  case "$1" in
    --port)    PORT="${2:-}"; shift 2 ;;
    --token)   TOKEN="${2:-}"; shift 2 ;;
    --timeout) TIMEOUT="${2:-}"; shift 2 ;;
    --json)    JSON=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown argument: $1" >&2; exit 64 ;;
  esac
done

OS="$(uname -s 2>/dev/null || echo unknown)"
case "$OS" in
  Darwin) PLATFORM="macos" ;;
  Linux) PLATFORM="linux" ;;
  MINGW*|MSYS*|CYGWIN*) PLATFORM="windows" ;;
  *) PLATFORM="unknown" ;;
esac

INSTALLED="unknown"
RUNNING="unknown"
DISCOVERED=""

case "$PLATFORM" in
  macos)
    INSTALLED="no"
    for p in "/Applications/WADesk.app" "$HOME/Applications/WADesk.app"; do
      [ -d "$p" ] && INSTALLED="yes" && break
    done
    if pgrep -if "WADesk" >/dev/null 2>&1; then RUNNING="yes"; else RUNNING="no"; fi
    if command -v lsof >/dev/null 2>&1; then
      DISCOVERED="$(lsof -nP -a -c WADesk -iTCP -sTCP:LISTEN 2>/dev/null \
        | awk 'match($0, /127\.0\.0\.1:[0-9]+/) { s=substr($0,RSTART,RLENGTH); sub(/.*:/,"",s); print s }' | sort -u)"
    fi
    ;;
  linux)
    INSTALLED="no"
    if command -v wadesk >/dev/null 2>&1 \
       || [ -d "$HOME/.local/share/WADesk" ] \
       || [ -d "/opt/WADesk" ]; then
      INSTALLED="yes"
    fi
    if pgrep -if "wadesk" >/dev/null 2>&1; then RUNNING="yes"; else RUNNING="no"; fi
    if command -v lsof >/dev/null 2>&1; then
      DISCOVERED="$(lsof -nP -a -c wadesk -iTCP -sTCP:LISTEN 2>/dev/null \
        | awk 'match($0, /127\.0\.0\.1:[0-9]+/) { s=substr($0,RSTART,RLENGTH); sub(/.*:/,"",s); print s }' | sort -u)"
    fi
    ;;
  windows)
    INSTALLED="no"
    for base in "${LOCALAPPDATA:-}" "${PROGRAMFILES:-}" "$(printenv 'ProgramFiles(x86)' 2>/dev/null)"; do
      [ -z "$base" ] && continue
      dir="$(cygpath -u "$base" 2>/dev/null || echo "$base")"
      dir="${dir//\\//}"
      if [ -f "$dir/Programs/WADesk/WADesk.exe" ] || [ -f "$dir/WADesk/WADesk.exe" ]; then
        INSTALLED="yes"
        break
      fi
    done
    if [ "$INSTALLED" = "no" ] && command -v where >/dev/null 2>&1; then
      where WADesk.exe >/dev/null 2>&1 && INSTALLED="yes"
    fi
    if tasklist 2>/dev/null | grep -qi "WADesk.exe"; then RUNNING="yes"; else RUNNING="no"; fi
    if command -v netstat >/dev/null 2>&1 && command -v tasklist >/dev/null 2>&1; then
      PIDS="$(tasklist //FO CSV //NH 2>/dev/null | grep -i "WADesk.exe" \
        | awk -F'","' '{print $2}' | tr -d '"' | tr '\n' ' ')"
      for pid in $PIDS; do
        PORTS="$(netstat -ano 2>/dev/null \
          | awk -v p="$pid" '$1=="TCP" && $2 ~ /^127\.0\.0\.1:/ && $4=="LISTENING" && $5==p { n=split($2,a,":"); print a[n] }')"
        DISCOVERED="$DISCOVERED $PORTS"
      done
      DISCOVERED="$(echo "$DISCOVERED" | tr ' ' '\n' | sed '/^$/d' | sort -u)"
    fi
    ;;
  *)
    INSTALLED="unknown"
    RUNNING="unknown"
    ;;
esac

TMP_BODY="${TMPDIR:-/tmp}/wadesk-mcp-probe.$$"

CANDIDATES=""
add_candidate() {
  case " $CANDIDATES " in
    *" $1 "*) ;;
    *) CANDIDATES="$CANDIDATES $1" ;;
  esac
}

if [ -n "$PORT" ]; then
  add_candidate "$PORT"
else
  for p in $DISCOVERED; do add_candidate "$p"; done
  for p in 8080 65380 8081 8082 8083 8084 8085; do add_candidate "$p"; done
fi

REACHABLE="no"
AUTH="untested"
FOUND_PORT=""

if command -v curl >/dev/null 2>&1; then
  BODY='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"wadesk-skill-check","version":"1.0.0"}}}'
  for p in $CANDIDATES; do
    if [ -n "$TOKEN" ]; then
      code="$(curl -sS -m "$TIMEOUT" -o "$TMP_BODY" -w '%{http_code}' \
        -X POST "http://127.0.0.1:${p}/mcp" \
        -H 'Content-Type: application/json' \
        -H 'Accept: application/json, text/event-stream' \
        -H "Authorization: Bearer ${TOKEN}" \
        -d "$BODY" 2>/dev/null)" || code="000"
    else
      code="$(curl -sS -m "$TIMEOUT" -o "$TMP_BODY" -w '%{http_code}' \
        -X POST "http://127.0.0.1:${p}/mcp" \
        -H 'Content-Type: application/json' \
        -H 'Accept: application/json, text/event-stream' \
        -d "$BODY" 2>/dev/null)" || code="000"
    fi

    case "$code" in
      200)
        if grep -qE '"result"|"serverInfo"' "$TMP_BODY" 2>/dev/null; then
          REACHABLE="yes"; AUTH="ok"; FOUND_PORT="$p"
        else
          continue
        fi
        ;;
      400|405|406)
        REACHABLE="yes"; AUTH="untested"; FOUND_PORT="$p"
        ;;
      401|403)
        REACHABLE="yes"; FOUND_PORT="$p"
        if [ -n "$TOKEN" ]; then AUTH="failed"; else AUTH="required"; fi
        ;;
      *)
        continue
        ;;
    esac
    break
  done
fi

if [ "$REACHABLE" = "yes" ] && [ "$AUTH" = "ok" ]; then
  CODE=0; HINT="MCP is healthy. If the client still shows no tools, re-add the connector and start a new task."
elif [ "$REACHABLE" = "yes" ] && [ "$AUTH" = "failed" ]; then
  CODE=13; HINT="Port is open but the token was rejected. Re-copy the WADesk token."
elif [ "$REACHABLE" = "yes" ] && [ "$AUTH" = "required" ]; then
  CODE=13; HINT="Port is open but requires a token. Copy the token from WADesk settings."
elif [ "$REACHABLE" = "yes" ]; then
  CODE=12; HINT="Something is listening but it did not answer as an MCP endpoint. Check the MCP service and port."
elif [ "$RUNNING" = "yes" ]; then
  CODE=12; HINT="WADesk is running but the MCP port is unreachable. Enable MCP in Settings and copy the current address."
elif [ "$INSTALLED" = "yes" ]; then
  CODE=11; HINT="WADesk is installed but not running. Open it and log in to WhatsApp."
elif [ "$INSTALLED" = "no" ]; then
  CODE=10; HINT="WADesk is not installed. Download it from https://wadesk.io/cn/download"
else
  CODE=20; HINT="Could not determine WADesk state in this environment. Ask the user to confirm installation and MCP status."
fi

if [ "$JSON" = "1" ]; then
  port_json="null"
  [ -n "$FOUND_PORT" ] && port_json="$FOUND_PORT"
  printf '{"installed":"%s","running":"%s","reachable":"%s","port":%s,"auth":"%s","exit":%d}\n' \
    "$INSTALLED" "$RUNNING" "$REACHABLE" "$port_json" "$AUTH" "$CODE"
else
  echo "WADesk MCP check"
  echo "  platform:  $PLATFORM"
  echo "  installed: $INSTALLED"
  echo "  running:   $RUNNING"
  echo "  reachable: $REACHABLE"
  echo "  port:      ${FOUND_PORT:-n/a}"
  echo "  auth:      $AUTH"
  echo "NEXT: $HINT"
fi

exit "$CODE"
