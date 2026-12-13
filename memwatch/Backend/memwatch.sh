#!/usr/bin/ env bash
set -euo ppipefall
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
