#!/usr/bin/env bash
# Runs a long job in its own systemd scope, so that it does not end with the chat, the terminal or the editor that started it.
# A reboot still stops it, and so does a logout, unless lingering is on (loginctl enable-linger). Needs Linux with systemd.
# Usage: long-run.sh start <name> <new log file> <command> [argument ...]   Exit 0 = the job is running or has ended already
#        long-run.sh wait <name> <log file>   Waits for the end. Exit 0 = success, 1 = the job failed, 3 = killed or never started
#        long-run.sh stop <name>
# The last line of the log is job-exit=<n>. Without that line the job was killed.
# Test: long-run.test.sh
set -u
fail() { echo "FAILED: $1" >&2; exit "${2:-2}"; }
action=${1:-}; name=${2:-}; log=${3:-}
[[ $name =~ ^[A-Za-z0-9][A-Za-z0-9_-]*$ ]] || fail "usage: long-run.sh start|wait|stop <name> <log file> ...; the name has only letters, digits, - and _"
unit="long-run-$name.scope"
isActive() { case "$(systemctl --user is-active "$unit" 2>/dev/null)" in active|activating|deactivating) return 0 ;; *) return 1 ;; esac; }
isStarted() { grep -q "^job-start unit=$unit " "$log" 2>/dev/null; }
exitLine() { tail -n 1 "$log" 2>/dev/null | grep -E '^job-exit=[0-9]+$'; }

case "$action" in
start)
    shift 3 2>/dev/null && [ $# -gt 0 ] || fail "usage: long-run.sh start <name> <new log file> <command> [argument ...]"
    command -v -- "$1" > /dev/null || fail "command not found: $1"
    ! isActive || fail "the name $name is in use: $unit is running"
    # An old job-exit line must never count for the new job
    [ ! -s "$log" ] || fail "the log $log is not empty: give a new file"
    : >> "$log" || fail "cannot write the log $log"
    # shellcheck disable=SC2016
    setsid -f systemd-run --user --scope --quiet --collect -p OOMPolicy=continue --unit="$unit" bash -c '
        grep -q "/$0\$" /proc/self/cgroup || { echo "not in the scope $0"; exit 1; }
        echo "job-start unit=$0 $(date +%FT%T%z) command: $*"
        "$@"; jobExitCode=$?
        printf "\njob-exit=%s\n" "$jobExitCode"' "$unit" "$@" > "$log" 2>&1 < /dev/null
    for _ in $(seq 50); do isStarted && break; sleep 0.2; done
    isStarted || { cat "$log" >&2; fail "the unit $unit did not start within 10 seconds"; }
    echo "started $unit, log $log" ;;
wait)
    [ -f "$log" ] || fail "no log $log" 3
    isStarted || fail "$log has no start line of $unit: the job never started, or this is another job's log" 3
    while isActive && [ -z "$(exitLine)" ]; do sleep "${LONG_RUN_POLL_SECONDS:-10}"; done
    result=$(exitLine)
    [ -n "$result" ] || fail "$unit ended without a job-exit line: it was killed. Last lines of $log:"$'\n'"$(tail -n 3 "$log")" 3
    [ "$result" = job-exit=0 ] || fail "$unit ended with $result, log $log" 1
    echo "SUCCESS: $unit ended with $result" ;;
stop)
    isActive || fail "$unit is not running"
    systemctl --user stop "$unit" && echo "stopped $unit" ;;
*) fail "usage: long-run.sh start|wait|stop <name> <log file> ..." ;;
esac
