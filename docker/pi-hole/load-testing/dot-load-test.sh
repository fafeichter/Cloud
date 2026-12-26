#!/bin/sh
# =====================================================
# Infinite realistic DNS-over-TLS load test (POSIX sh)
# Reads domains from domains.txt
# DoT server: dns.fabian-feichter.at
# Stop with CTRL+C
# =====================================================

DNS_SERVER="dns.fabian-feichter.at"
DOMAINS_FILE="./domains.txt"

PARALLEL_JOBS=10
SLEEP_BETWEEN_ROUNDS=3
QTYPE="A AAAA HTTPS"

TMPDIR="/tmp/dot-stats.$$"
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

# Read domains into a POSIX array (space-separated string)
DOMAINS=""
while IFS= read -r line || [ -n "$line" ]; do
  DOMAINS="$DOMAINS $line"
done < "$DOMAINS_FILE"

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

  if kdig @"$DNS_SERVER" +tls "$domain" "$qtype" >/dev/null 2>&1; then
    end=$(date +%s%N)
    latency=$(( (end - start) / 1000000 ))
    echo "OK $latency" >> "$TMPDIR/results"
  else
    echo "FAIL" >> "$TMPDIR/results"
  fi
}

round=0
echo "Starting DoT load test with statistics"
echo "DoT server: $DNS_SERVER"
echo "Parallel jobs: $PARALLEL_JOBS"
DOMAIN_COUNT=0
for d in $DOMAINS; do
  DOMAIN_COUNT=$((DOMAIN_COUNT + 1))
done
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