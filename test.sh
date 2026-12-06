#!/bin/sh
# Verify The Hundred-Play Pitch Jam constraints on pitch.txt, plus determinism.
# Usage: ./test.sh  (run from this directory)
set -e
cd "$(dirname "$0")"

fail=0
check() { # $1 = description, $2 = shell test (0 = pass)
  if eval "$2"; then echo "PASS: $1"; else echo "FAIL: $1"; fail=1; fi
}

LINES=$(wc -l < pitch.txt)
# wc -l counts newlines; with no trailing newline, lines = newlines + 1.
# Command substitution strips a trailing newline, so a non-empty result
# means the last byte is NOT a newline.
LAST_BYTE=$(tail -c 1 pitch.txt)
if [ -n "$LAST_BYTE" ]; then LINES=$((LINES + 1)); fi
WORDS=$(wc -w < pitch.txt)
CHARS=$(wc -c < pitch.txt)
HOOK_SENTENCES=$(sed -n '2p' pitch.txt | grep -o '\.' | wc -l)

check "exactly 4 lines (got $LINES)" "[ \"$LINES\" -eq 4 ]"
check "at most 120 words (got $WORDS)" "[ \"$WORDS\" -le 120 ]"
check "at most 800 characters (got $CHARS)" "[ \"$CHARS\" -le 800 ]"
check "no trailing newline in pitch.txt" "[ -n \"$(tail -c 1 pitch.txt)\" ]"
check "line 1 is the Name line" "grep -q '^Name: ' pitch.txt"
check "line 2 is the Hook line" "grep -q '^Hook: ' pitch.txt"
check "line 3 is the Core loop line" "grep -q '^Core loop: ' pitch.txt"
check "line 4 is the Why replay line" "grep -q '^Why replay: ' pitch.txt"
check "Hook is exactly one sentence (got $HOOK_SENTENCES period)" "[ \"$HOOK_SENTENCES\" -eq 1 ]"
check "no markdown/formatting chars (# * \` _ [ ])" "! grep -q '[#*\`_\\[\\]]' pitch.txt"
check "no blank lines" "! grep -q '^$' pitch.txt"
check "no personal info (generic shapes only: email, phone-like digits, wallet-like token, home path)" "! grep -qiE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|1[0-9]{10}|[1-9A-HJ-NP-Za-km-z]{32,44}' pitch.txt && ! grep -qF '/home/hatch' pitch.txt"

# Determinism: main.ts run twice -> byte-identical output, equal to pitch.txt
rm -rf /tmp/pitch-out1 /tmp/pitch-out2
MAKEFUN_OUTPUT_DIR=/tmp/pitch-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/pitch-out2 node main.ts
check "main.ts runs twice byte-identical" "cmp -s /tmp/pitch-out1/entry.txt /tmp/pitch-out2/entry.txt"
check "entry.txt equals pitch.txt exactly" "cmp -s /tmp/pitch-out1/entry.txt pitch.txt"

echo "lines=$LINES words=$WORDS chars=$CHARS"
if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
