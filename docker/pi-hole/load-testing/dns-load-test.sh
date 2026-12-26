#!/bin/sh
# =====================================================
# Infinite realistic plain DNS load test (POSIX sh)
# Reads domains from domains.txt
# DNS server: dns.fabian-feichter.at
# Stop with CTRL+C
# =====================================================

DNS_SERVER="dns.fabian-feichter.at"
DOMAINS_FILE="./domains.txt"

PARALLEL_JOBS=10
SLEEP_BETWEEN_ROUNDS=3
QTYPE="A AAAA HTTPS"

# Default: TCP queries
USE_TCP=1
if [ "$1" = "--udp" ]; then
  USE_TCP=0
fi

TMPDIR="/tmp/dns-stats.$$"
mkdir -p "$TMPDIR"

cleanup() {
  rm -rf "$TMPDIR"
  exit
}
trap cleanup INT TERM

# Check kdig
if ! command -v kdig >/dev/null 2>&1; then
  echo "kdig not found. Install with: apt install knot-dnsutils"
  exit 1
fi

# Check if domains file exists
if [ ! -f "$DOMAINS_FILE" ]; then
  echo "Domains file $DOMAINS_FILE not found!"
  exit 1
fi

# Count total domains
DOMAIN_COUNT=$(grep -c '' "$DOMAINS_FILE")
if [ "$DOMAIN_COUNT" -eq 0 ]; then
  echo "Domains file is empty!"
  exit 1
fi

# Random domain picker
pick_random_domain() {
  rand=$(awk -v max="$DOMAIN_COUNT" 'BEGIN { srand(); print int(1 + rand() * max) }')
  sed -n "${rand}p" "$DOMAINS_FILE"
}

# Random query type picker
pick_random_qtype() {
  set -- $QTYPE
  count=$#
  rand=$(($(date +%s%N) % count + 1))
  i=1
  for q; do
    [ "$i" -eq "$rand" ] && { echo "$q"; return; }
    i=$((i + 1))
  done
}

do_query() {
  domain=$(pick_random_domain)
  qtype=$(pick_random_qtype)

  start=$(date +%s%N)

  CMD="kdig @$DNS_SERVER $domain $qtype"
  [ "$USE_TCP" -eq 1 ] && CMD="$CMD +tcp"

  if $CMD >/dev/null 2>&1; then
    end=$(date +%s%N)
    latency=$(( (end - start) / 1000000 ))
    echo "OK $latency" >> "$TMPDIR/results"
  else
    echo "FAIL" >> "$TMPDIR/results"
  fi
}

round=0
echo "Starting plain DNS load test with statistics"
echo "DNS server: $DNS_SERVER"
[ "$USE_TCP" -eq 1 ] && echo "Query mode: TCP (default)" || echo "Query mode: UDP"
echo "Parallel jobs: $PARALLEL_JOBS"
echo "Domains loaded: $DOMAIN_COUNT"
echo "Press CTRL+C to stop"
echo

while true; do
  round=$((round + 1))
  : > "$TMPDIR/results"

  i=0
  while [ $i -lt $PARALLEL_JOBS ]; do
    do_query &
    i=$((i + 1))
  done

  wait

  ok=0
  fail=0
  min=999999
  max=0
  sum=0

  while read -r status value; do
    if [ "$status" = "OK" ]; then
      ok=$((ok + 1))
      sum=$((sum + value))
      [ "$value" -lt "$min" ] && min=$value
      [ "$value" -gt "$max" ] && max=$value
    else
      fail=$((fail + 1))
    fi
  done < "$TMPDIR/results"

  if [ "$ok" -gt 0 ]; then
    avg=$((sum / ok))
  else
    avg=0
    min=0
  fi

  echo "Round $round | ok=$ok failed=$fail | avg=${avg}ms min=${min}ms max=${max}ms"

  sleep "$SLEEP_BETWEEN_ROUNDS"
done