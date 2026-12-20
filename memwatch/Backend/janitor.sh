#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="/path/to/watch_mem.log"

cleanup () {
	local exit_code="$?"
	exit "$exit_code"

}
trap cleanup EXIT INT ERR TERM
main () {
	local recent_logs
	local top_procs
	recent_logs=$(tail -n 20 "$LOG_FILE")
	top_procs=$(ps -eo pid,comm,%mem,rss --sort=-%mem --no-headers | head -n 10)
	##json
}
main
