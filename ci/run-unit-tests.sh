#!/usr/bin/env bash
# Runs the unit and widget tests in two groups, so that the one thing that can block a
# test process for good — libmpv — is kept away from the tests that do not need it.
#
#   plain   every test file that never initialises media_kit. Pure Dart and Flutter;
#           a test that hangs here is stopped by its own timeout.
#   mpv     the files that call MediaKit.ensureInitialized() and so load the real
#           libmpv. A thread stuck inside it blocks the isolate, the test's own timeout
#           never fires, and the run used to sit there until the step's limit with
#           nothing to debug (2026-11-20: 3h50m; 2026-12-13/14: twice at test 1314 of
#           1315, right after a second `open`).
#
# The groups are told apart by that one call, read from the sources on every run: there
# is no list or tag to keep in step with the code.
#
# Both groups run under a watchdog. A test process (`flutter_tester`, one per file)
# older than $TEST_PROCESS_LIMIT seconds gets its native stacks printed with gdb and is
# killed, which fails that file and lets the rest of the run finish. Only for the mpv
# group, and only when the watchdog had to kill something, the group gets a second run:
# a native hang is not a verdict on the code under test, a failing assertion is — and
# that is never retried.
#
# Usage: ci/run-unit-tests.sh            (from the repository root)
#   TEST_PROCESS_LIMIT=300   seconds one test file may take
#   TEST_GROUPS="plain mpv"  which groups to run
#   MPV_RETRY=1              0 = no second run; a hang then exits with 86, which is how
#                            the hang hunt (mpv-hang-hunt.yml) tells "caught one" from
#                            a failing test
#   DEBUGINFOD_URLS          when set, gdb fetches debug symbols for the stacks
set -uo pipefail

cd "$(dirname "$0")/.."

limit="${TEST_PROCESS_LIMIT:-300}"
groups="${TEST_GROUPS:-plain mpv}"
mpv_retry="${MPV_RETRY:-1}"

# ccache's compiler links make the nativeapi build hook run `ccache -fPIC …` (see
# CLAUDE.md); harmless to drop where there is no ccache.
PATH=$(tr ':' '\n' <<<"$PATH" | grep -v ccache | paste -sd:)
export PATH

mapfile -t all_files < <(find test -name '*_test.dart' | sort)
mapfile -t mpv_files < <(grep -lE 'MediaKit\.ensureInitialized' "${all_files[@]}" | sort)
mapfile -t plain_files < <(comm -23 <(printf '%s\n' "${all_files[@]}") <(printf '%s\n' "${mpv_files[@]}"))

echo "unit tests: ${#plain_files[@]} files without libmpv, ${#mpv_files[@]} with"

killed_flag=$(mktemp)
trap 'rm -f "$killed_flag"' EXIT

gdb_cmd=()
if command -v gdb >/dev/null; then
  # A hosted runner needs root to attach (ptrace_scope); a developer machine may not
  # have passwordless sudo, and then an unprivileged attempt is the best there is.
  if sudo -n true 2>/dev/null; then gdb_cmd=(sudo -E gdb); else gdb_cmd=(gdb); fi
  [ -z "${DEBUGINFOD_URLS:-}" ] || gdb_cmd+=(-iex "set debuginfod enabled on")
fi

# Kills any test process that outlives the limit, after printing where it is stuck.
watchdog() {
  local flutter_pid="$1" p age
  while kill -0 "$flutter_pid" 2>/dev/null; do
    sleep 5
    for p in $(pgrep -x flutter_tester || true); do
      age=$(ps -o etimes= -p "$p" 2>/dev/null | tr -d ' ')
      [ -n "$age" ] && [ "$age" -gt "$limit" ] || continue
      echo "::error::flutter_tester $p is still running after ${age}s — native stacks follow, then it is killed"
      echo "--- $(tr '\0' ' ' < "/proc/$p/cmdline" 2>/dev/null | cut -c1-300)"
      if [ "${#gdb_cmd[@]}" -gt 0 ]; then
        "${gdb_cmd[@]}" -p "$p" -batch -ex "set pagination off" -ex "thread apply all bt 25" 2>&1 | tail -n 600
      else
        echo "(no gdb here — install it to get the stacks)"
      fi
      echo 1 > "$killed_flag"
      kill -9 "$p" 2>/dev/null || true
    done
  done
}

# run_group <name> <file>... — returns flutter test's exit code.
run_group() {
  local name="$1"; shift
  echo "::group::flutter test ($name, $# files)"
  : > "$killed_flag"
  flutter test -r expanded "$@" &
  local pid=$!
  watchdog "$pid" &
  local dog=$!
  local rc=0
  wait "$pid" || rc=$?
  wait "$dog" 2>/dev/null || true
  echo "::endgroup::"
  return "$rc"
}

status=0

if [[ " $groups " == *" plain "* ]] && [ "${#plain_files[@]}" -gt 0 ]; then
  run_group plain "${plain_files[@]}" || status=$?
  if [ -s "$killed_flag" ]; then
    echo "::error::a test without libmpv blocked for more than ${limit}s — see the stacks above"
  fi
fi

if [[ " $groups " == *" mpv "* ]] && [ "${#mpv_files[@]}" -gt 0 ]; then
  mpv_status=0
  run_group mpv "${mpv_files[@]}" || mpv_status=$?
  if [ "$mpv_status" -ne 0 ] && [ -s "$killed_flag" ] && [ "$mpv_retry" = 0 ]; then
    exit 86
  fi
  if [ "$mpv_status" -ne 0 ] && [ -s "$killed_flag" ]; then
    echo "::warning::a test process hung inside libmpv and was killed — running the mpv group once more"
    mpv_status=0
    run_group "mpv, second run" "${mpv_files[@]}" || mpv_status=$?
  fi
  [ "$mpv_status" -eq 0 ] || status=$mpv_status
fi

exit "$status"
