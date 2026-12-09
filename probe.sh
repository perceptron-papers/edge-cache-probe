#!/bin/bash
# Edge cache probes. Each fetch logs time, total seconds, status, the
# cache-relevant response headers, and the body (which carries the
# origin render counter and stamp).
BASE=https://perceptron-edge-cache.getfloo.app
LOG=~/workspace/goals/perceptron-papers-blog-management/hidden_files/edge-cache-run/evidence/probes.log

fetch() {
  local label="$1"; shift
  local out t
  out=$(curl -s -D - -o /tmp/ec_body -w '%{time_total} %{http_code}' "$@")
  t=$(echo "$out" | tail -1)
  echo "--- $label $(date -u +%FT%TZ) time/status: $t" >> $LOG
  echo "$out" | grep -i -E '^(cache-control|age|x-floo|cf-cache|server|content-type|etag|expires|vary)' >> $LOG
  echo "body: $(cat /tmp/ec_body)" >> $LOG
}

echo "=== probes start $(date -u +%FT%TZ) ===" >> $LOG
fetch "papers/alpha #1" $BASE/papers/alpha
fetch "papers/alpha #2" $BASE/papers/alpha
fetch "papers/alpha #3" $BASE/papers/alpha
fetch "feed.xml #1" $BASE/feed.xml
fetch "feed.xml #2" $BASE/feed.xml
fetch "live #1 (no rule)" $BASE/live
fetch "live #2 (no rule)" $BASE/live
fetch "papers/alpha with Cookie" -H 'Cookie: session=probe' $BASE/papers/alpha
fetch "papers/alpha after cookie fetch" $BASE/papers/alpha
fetch "papers/alpha with Authorization" -H 'Authorization: probe-test-value' $BASE/papers/alpha
fetch "papers/alpha after auth fetch" $BASE/papers/alpha
fetch "papers/alpha?x=1 #1" "$BASE/papers/alpha?x=1"
fetch "papers/alpha?x=1 #2" "$BASE/papers/alpha?x=1"
fetch "papers/beta #1 (different path)" $BASE/papers/beta
fetch "papers/beta #2" $BASE/papers/beta
fetch "root (no rule)" $BASE/
echo "=== probes end $(date -u +%FT%TZ) ===" >> $LOG
