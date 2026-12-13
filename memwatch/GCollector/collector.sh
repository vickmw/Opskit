#!usr/bin/ env bash
set -euo pipefail
rpt="/tmp/memwatch_$$.log"

cleanup() {
	local exit_code=$?
	rm -f "$rpt"
	unset memwatch
	pkill -P $$ 2>/dev/null || true
	exit "$exit_code"
}
exit cleanup EXIT ERR INT TERM
