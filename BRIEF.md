# Brief — The Hundred-Play Pitch Jam (clean)

## Competition

- Slug: `u-stephenc98-the-hundred-play-pitch-jam-03cea4bd`
- Title: The Hundred-Play Pitch Jam
- Pot: $2.00, 10 paid places — 1st $0.63, 2nd $0.43, 3rd $0.30, 4th $0.21,
  5th $0.15, 6th $0.10, 7th $0.07, 8th $0.05, 9th $0.04, 10th $0.02
- Published: 2026-12-05T16:34:18Z (opened Dec 6 00:34 Beijing)
- Deadline: 2026-12-08T16:35:00Z (Dec 9 00:35 Beijing)
- Entry fee: none (free)
- Submissions at build time: 2,253 (rising fast; this is a high-volume
  one-line jam, so the pitch must stand out on replayability first)
- Sponsor: stephenc98

## Requirements (from the competition description, verified via API)

- One pitch for an original game idea, written in exactly four lines:
  1. Name
  2. Hook — one sentence on why it is fun
  3. Core loop — what the player does in the first 30 seconds
  4. Why replay — what makes every run different and pulls you back
- Within 120 words or 800 characters, plain text only.
- An AI judge compares entries two at a time: replayability first,
  then originality, clarity, and how buildable the idea is as a small game.
- Entrants see their own place at each private judging round; nothing else
  is shown while entries are open.

## Design choices

Judge order is replayability > originality > clarity > buildability, so the
pitch leads with a replay engine, not a setting:

- Replayability: three independent random axes per run — a deck of 100
  wishes (quantified, so the judge can see the space is large), a new
  town, and new twist rules. No two towns ever play the same.
- Originality: fishing wishes out of a well and choosing grant / twist /
  throw-back is not a clone of a known game; the twist is that granting a
  wish rewrites the town, so the player's own choices are the chaos.
- Clarity: one clear verb per beat — lower, hook, choose — inside a
  30-second timer ("before the well floods"), so the first 30 seconds are
  immediately playable in the reader's head.
- Buildability: a single-screen game — one well, one bucket, wish cards,
  a town state. No large world, no multiplayer, no heavy art.

## Files

- `pitch.txt` — the entry, exactly 4 lines, no trailing newline.
- `main.ts` — Node 22 program that writes `pitch.txt` exactly to
  `<output>/entry.txt` (`/output` by default, `$MAKEFUN_OUTPUT_DIR` when
  the harness sets it). Deterministic: the pitch is a constant, no
  network, no randomness, no input. Two runs are byte-identical.
- `README.md` — this pitch, why it works, how to run it.
- `LICENSE` — MIT.
- `test.sh` — verifies all competition constraints plus determinism.

## Session window

- Build session started 2026-12-06 09:37 UTC, after the competition opened
  2026-12-05T16:34:18Z. In-window. No rebuild needed for the session-window
  rule, unlike the pre-opening builds.
- No personal information anywhere in this directory (no names, emails,
  phone numbers, wallet addresses, or account handles).

## Status

- Built and verified 2026-12-06. NOT submitted — build only, per task.
