#!/usr/bin/ env bash
set -euo pipefail
emit_json(){
	local-code=$1
	local-status=$2
	local-total=$3
	local-used=$4
	local-pct=$5
	local_msg=$6
printf '{"script": "memwatch", "code": %d, "status": "%s", "total": %d, "used": %d, "pct": %d, "message": "%s"}\n' \
	        "$code" "$status" "$total" "$used" "$pct" "$msg"
    exit "$code"
}

mem_total=$(free -m | awk 'NR==2{print $2}')
mem_used=$(free -m | awk 'NR==2{print $3}')
mem_pct=$((mem_used * 100 / mem_total))


[[ -z "$mem_total" || -z "$mem_used" ]] && exit 2

printf '{"total": %d, "used": %d, "pct": %d}\n' "$mem_total" "$mem_used" "$mem_pct"

if ! line=$(free -m | awk '/^Mem:/ {print $2, $3}'); then
	            echo "memwatch: could not read memory" >&2; exit 2
fi
read -r mem_total mem_used <<< "$line"
if ! [[ $mem_total =~ ^[0-9]+$ && $mem_used =~ ^[0-9]+$ ]] || (( mem_total == 0 )); then
            echo "memwatch: bad input: '$line'" >&2; exit 2
fi
mem_pct=$(( mem_used * 100 / mem_total ))

log="${MEMWATCH_LOG:-$HOME/Opskit/logs/memwatch.log}"
mkdir -p "$(dirname "$log")"
printf '{"ts":"%s","total":%d,"used":%d,"pct":%d}\n' \
	    "$(date -Iseconds)" "$mem_total" "$mem_used" "$mem_pct" | tee -a "$log"
