#!/usr/bin/env bash
# Harmless jobs only (sleep, echo). Takes about 15 seconds.
set -u
s=$(dirname "$(readlink -f "$0")")/long-run.sh; d=$(mktemp -d); id=t$$; failed=0
export LONG_RUN_POLL_SECONDS=1
trap 'for j in twice stopped killed; do "$s" stop "$id-$j" > /dev/null 2>&1; done; rm -rf "$d"' EXIT
check() { # <what> <expected exit code> <expected text> <command ...>
    local what=$1 expected=$2 text=$3 out code; shift 3
    out=$("$@" 2>&1); code=$?
    if [ $code = "$expected" ] && grep -qF -- "$text" <<< "$out"; then echo "PASS $what"; else echo "FAIL $what: exit $code (expected $expected): $out"; failed=1; fi
}
check "a job that passes starts" 0 "started" "$s" start $id-ok "$d/ok" bash -c 'sleep 2; echo "two  words"; exit 0'
check "wait reports success" 0 "SUCCESS" "$s" wait $id-ok "$d/ok"
check "the exit code is the last line" 0 "job-exit=0" tail -n 1 "$d/ok"
check "a job that fails starts" 0 "started" "$s" start $id-bad "$d/bad" bash -c 'sleep 1; exit 7'
check "wait reports the failure" 1 "job-exit=7" "$s" wait $id-bad "$d/bad"
check "a job that prints exit=0 itself and fails" 0 "started" "$s" start $id-lie "$d/lie" bash -c 'echo exit=0; printf job-exit=0; exit 3'
check "is still a failure" 1 "job-exit=3" "$s" wait $id-lie "$d/lie"
check "a job that is stopped halfway starts" 0 "started" "$s" start $id-stopped "$d/stopped" sleep 60
check "stop" 0 "stopped" "$s" stop $id-stopped
check "wait says that it was killed" 3 "it was killed" "$s" wait $id-stopped "$d/stopped"
check "a job for kill -9 starts" 0 "started" "$s" start $id-killed "$d/killed" sleep 60
( sleep 2; systemctl --user kill --signal=SIGKILL "long-run-$id-killed.scope" ) &
check "wait notices kill -9 while it waits" 3 "it was killed" "$s" wait $id-killed "$d/killed"
check "a name starts" 0 "started" "$s" start $id-twice "$d/twice" sleep 30
check "the same name again is refused" 2 "in use" "$s" start $id-twice "$d/twice2" sleep 1
check "stop it" 0 "stopped" "$s" stop $id-twice
check "a log that is not empty is refused" 2 "not empty" "$s" start $id-log "$d/ok" true
check "a missing command is refused" 2 "command not found" "$s" start $id-none "$d/none" no-such-command-here
check "a folder that is missing is refused" 2 "cannot write" "$s" start $id-dir "$d/no/log" true
check "a unit that never starts is an error" 2 "did not start" env DBUS_SESSION_BUS_ADDRESS=unix:path=/nonexistent XDG_RUNTIME_DIR=/nonexistent "$s" start $id-bus "$d/bus" true
check "wait on a job that never started" 3 "never started" "$s" wait $id-bus "$d/bus"
check "wait with another job's log" 3 "another job's log" "$s" wait $id-other "$d/ok"
[ $failed = 0 ] && echo "all passed" || { echo "SOME FAILED"; exit 1; }
