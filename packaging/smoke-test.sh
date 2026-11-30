#!/usr/bin/env bash
# Starts the Windows package packaging/package.sh made (and, with MAKE_JAR_ZIP=1, the jar zip), checks that
# SpecForge answers (its pages, its API and the sample project), then stops it. Run it on Windows, from Git Bash.
# The release build runs this before publishing anything.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="$root/build/smoke"
port=18080
rm -rf "${work:?}" && mkdir -p "$work"

stop() {
  taskkill //F //IM SpecForge.exe >/dev/null 2>&1 || true
  taskkill //F //IM java.exe >/dev/null 2>&1 || true
  wait "$1" 2>/dev/null || true
}

unzip_to() { # unzip_to <zip> <folder>
  powershell -NoProfile -Command "Expand-Archive -Path '$(cygpath -w "$1")' -DestinationPath '$(cygpath -w "$2")'"
}

check() { # check <label> <launcher...>
  local label="$1"; shift
  local data="$work/data-$label"
  echo "== $label: $*"
  # No input, so the "pause" at the end of start-specforge.cmd returns.
  "$@" --server.port=$port --specforge.data-dir="$(cygpath -w "$data")" --specforge.open-browser=false < /dev/null > "$work/$label.log" 2>&1 &
  local pid=$!
  local up=
  for _ in $(seq 1 90); do
    if curl -fs --max-time 2 "http://127.0.0.1:$port/actuator/health" | grep -q UP; then up=1; break; fi
    sleep 2
  done
  if [ -z "$up" ]; then echo "SpecForge did not start:"; tail -50 "$work/$label.log"; stop $pid; exit 1; fi
  for page in / /capability-map /reports /guide/specforge; do
    curl -fs "http://127.0.0.1:$port$page" | grep -q '<div id="root">' || { echo "page $page is not the app"; stop $pid; exit 1; }
  done
  curl -fs "http://127.0.0.1:$port/api/projects" | grep -q 'Order Service' || { echo "the sample project is missing"; stop $pid; exit 1; }
  curl -fs "http://127.0.0.1:$port/api/reports/projects" | grep -q '"projects"' || { echo "reports don't answer"; stop $pid; exit 1; }
  grep -q 'SpecForge is running at' "$work/$label.log" || { echo "no start message"; stop $pid; exit 1; }
  ls "$data" | grep -q specbuilder || { echo "no database in $data"; stop $pid; exit 1; }
  stop $pid
  echo "   ok: pages, API, sample project and data folder"
}

unzip_to "$(ls "$root"/dist/SpecForge-*-windows-*.zip)" "$work/app"
check app "$work/app/SpecForge/SpecForge.exe"

if [ "${MAKE_JAR_ZIP:-}" = 1 ]; then
  unzip_to "$(ls "$root"/dist/SpecForge-*-jar.zip)" "$work"
  check jar cmd //c "$(cygpath -w "$(ls -d "$work"/SpecForge-*-jar)/start-specforge.cmd")"
fi
echo "All good."
