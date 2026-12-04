#!/bin/sh
# Scaffold a day: src/dayNN.f90, app/dayNN.f90, test/test_dayNN.f90 and
# examples/dayNN.txt, and register the test suite in test/main.f90.
#
# Usage: scripts/new-day.sh N      (N is 1-25)
set -eu

if [ $# -ne 1 ]; then
  echo "usage: $0 N" >&2
  exit 2
fi

case "$1" in
  '' | *[!0-9]*)
    echo "error: day must be a number, got '$1'" >&2
    exit 2
    ;;
esac

n=$(($1 + 0))
if [ "$n" -lt 1 ] || [ "$n" -gt 25 ]; then
  echo "error: day must be between 1 and 25, got $n" >&2
  exit 2
fi
day=$(printf '%02d' "$n")

cd "$(dirname "$0")/.."

for f in "src/day$day.f90" "app/day$day.f90" "test/test_day$day.f90"; do
  if [ -e "$f" ]; then
    echo "error: $f already exists" >&2
    exit 1
  fi
done

render() {
  sed -e "s/@DAY@/$day/g" -e "s/@N@/$n/g" "$1" >"$2"
}

render templates/day.f90 "src/day$day.f90"
render templates/app.f90 "app/day$day.f90"
render templates/test.f90 "test/test_day$day.f90"
: >"examples/day$day.txt"

tmp=$(mktemp)
awk -v day="$day" '
  /! @suites-use/  { print "  use test_day" day ", only: collect_day" day }
  /! @suites-list/ { print "  testsuites = [testsuites, new_testsuite(\"day" day "\", collect_day" day ")]" }
  { print }
' test/main.f90 >"$tmp"
cat "$tmp" >test/main.f90
rm -f "$tmp"

echo "Created day $day:"
echo "  src/day$day.f90  app/day$day.f90  test/test_day$day.f90  examples/day$day.txt"
echo "Put your puzzle input in input/day$day.txt, then: just test"
