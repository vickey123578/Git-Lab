#!/bin/bash
dns_ok() {
  local i
  for i in 1 2 3; do
    timeout 5 getent hosts "$DNS_TARGET" > /dev/null && return 0
    sleep 2
  done
  return 1
}
check_network() {
  local rc=0 start took
  if ping -c 1 -W 2 "$PING_TARGET" > /dev/null 2>&1; then
    log_info "Ping $PING_TARGET OK"
  else
    log_error "Ping $PING_TARGET FAILED"
    rc=2
  fi
  start=$SECONDS
  if dns_ok; then
    took=$((SECONDS - start))
    log_info "DNS lookup $DNS_TARGET OK (${took}s)"
    if (( took >= DNS_SLOW_SECONDS && rc < 1 )); then
      log_warn "DNS lookup is slow"
      rc=1
    fi
  else
    log_error "DNS lookup $DNS_TARGET FAILED"
    rc=2
  fi
  return $rc
}
