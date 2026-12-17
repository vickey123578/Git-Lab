#!/bin/bash
ALERT_CONF="/etc/server-health-monitor/alert.conf"


send_alert() {
  local status="$1" results="$2"
  if [[ ! -r "$ALERT_CONF" ]]; then
    log_error "alert.conf not found, mail not sent"
    return 1
  fi
 # shellcheck source=/dev/null
 source "$ALERT_CONF"
  printf "From: %s\nTo: %s\nSubject: Health alert: status %s on %s\n\nTime: %s\nResults:%s\n" \
     "$SMTP_USER" "$ALERT_TO" "$status" "$(hostname)" "$(date '+%F %T')" "$results" |
  curl -s --max-time 20 --ssl-reqd --url "smtps://smtp.gmail.com:465" \
   --user "$SMTP_USER:$SMTP_PASS" --mail-from "$SMTP_USER" \
   --mail-rcpt "$ALERT_TO" --upload-file -
  local rc=$?
  unset SMTP_PASS
  if (( rc == 0 )); then
    log_info "Alert mail sent (status $status)"
  else
     log_error "Alert mail failed (curl rc=$rc)"
  fi
  return $rc
}
