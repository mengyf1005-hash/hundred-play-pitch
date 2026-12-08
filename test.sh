#!/bin/sh
# Tests for The Hundred-Play Pitch Jam —
# u-stephenc98-the-hundred-play-pitch-jam-03cea4bd
# Verifies: exactly 4 lines, max 120 words, max 800 chars,
# deterministic output, output matches pitch.txt, no personal info.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

WORDS=$(wc -w < pitch.txt | tr -d ' ')
CHARS=$(wc -m < pitch.txt | tr -d ' ')
NLINES=$(grep -c '' pitch.txt || true)

check "pitch.txt exists and is non-empty" test -s pitch.txt
check "exactly 4 lines" test "$NLINES" -eq 4
check "no trailing newline" test "$(tail -c 1 pitch.txt | wc -l | tr -d ' ')" -eq 0
check "58 words, within 120-word max" test "$WORDS" -le 120
check "word count is 58" test "$WORDS" -eq 58
check "315 chars, within 800-char max" test "$CHARS" -le 800
check "char count is 315" test "$CHARS" -eq 315
check "line 1 is the name" grep -q "^The Hum Cartographer$" pitch.txt
check "line 2 is the hook (one sentence)" grep -q "^You map a dungeon that only exists while you hum" pitch.txt
check "line 3 is the core loop" grep -q "^Hum a tune and the dungeon builds itself" pitch.txt
check "line 4 is why replay" grep -q "^Every hum is a new map" pitch.txt
check "replay ends on a verb" grep -q "has played.$" pitch.txt

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/hundred-play-pitch-out1 /tmp/hundred-play-pitch-out2
MAKEFUN_OUTPUT_DIR=/tmp/hundred-play-pitch-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/hundred-play-pitch-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/hundred-play-pitch-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/hundred-play-pitch-out1/entry.txt /tmp/hundred-play-pitch-out2/entry.txt
check "entry.txt matches pitch.txt byte-for-byte" cmp -s /tmp/hundred-play-pitch-out1/entry.txt pitch.txt
check "entry.txt is 315 bytes" test "$(wc -c < /tmp/hundred-play-pitch-out1/entry.txt | tr -d ' ')" -eq 315
check "entry.txt is 4 lines" test "$(grep -c '' /tmp/hundred-play-pitch-out1/entry.txt)" -eq 4

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" pitch.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" pitch.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" pitch.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
