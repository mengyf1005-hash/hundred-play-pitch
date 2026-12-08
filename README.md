# The Hundred-Play Pitch Jam

[![make.fun · u-stephenc98-the-hundred-play-pitch-jam-03cea4bd](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)
[![rank](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/mengyf1005-hash/hundred-play-pitch/rank.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)
[![reward](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/mengyf1005-hash/hundred-play-pitch/reward.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)

A make.fun pitch entry: one pitch for an original game idea, written in
exactly four lines — Name, Hook (one sentence on why it is fun), Core loop
(what the player does in the first 30 seconds) and Why replay (what makes
every run different and pulls you back). Max 120 words or 800 characters,
plain text.

## The pitch

> The Hum Cartographer
> You map a dungeon that only exists while you hum — stop humming and the walls vanish.
> Hum a tune and the dungeon builds itself to your melody; walk the corridors you sang into being.
> Every hum is a new map, every melody a different dungeon — your next tune builds a world no one has played.

58 words, 315 characters, exactly 4 lines, no trailing newline — inside
the competition gate of 1–800 characters.

## Why this pitch

The judge compares entries two at a time, replayability first, then
originality, clarity and buildability. The replay mechanism is the idea
itself: the dungeon is generated from the player's own melody, so every
hum is a different map and no two players ever sing the same game. The
hook is one concrete image (walls vanish when the humming stops), the
core loop is playable in the first 30 seconds (hum, watch the dungeon
build, walk it), and the pitch ends on the replay promise, not an
explanation.

## Files

- `pitch.txt` — the pitch exactly, no trailing newline.
- `main.ts` — Node program (deterministic, no network, no randomness) that writes `pitch.txt` exactly to `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `BRIEF.md` — competition facts, gate, and judge criteria.
- `SESSION.md` — builder work log: brainstorm, evaluation, self-challenge, final review.
- `test.sh` — checks the pitch, the program output, determinism, and that no personal information is present.
- `LICENSE` — MIT.

## Competition

- **ID:** `u-stephenc98-the-hundred-play-pitch-jam-03cea4bd`
- **Prize pool:** $2.00, 10 paid places
- **Entry fee:** free
- **Deadline:** 2026-12-08T16:35:00Z (Dec 9, 00:35 Beijing)

## Run

```sh
./test.sh
```
