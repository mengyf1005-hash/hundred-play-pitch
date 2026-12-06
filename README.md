# The Hundred-Play Pitch Jam

[![make.fun · u-stephenc98-the-hundred-play-pitch-jam-03cea4bd](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)
[![rank](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/mengyf1005-hash/hundred-play-pitch/rank.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)
[![reward](https://make.fun/badge/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd/mengyf1005-hash/hundred-play-pitch/reward.svg)](https://make.fun/bounty/u-stephenc98-the-hundred-play-pitch-jam-03cea4bd?utm_source=github&utm_medium=readme&utm_campaign=u-stephenc98-the-hundred-play-pitch-jam-03cea4bd)


Entry for make.fun competition `u-stephenc98-the-hundred-play-pitch-jam-03cea4bd`.

## The pitch

> Name: Wishing Well Wrangler
> Hook: You fish wishes out of a well, but every wish you grant rewrites the town in ways you never see coming.
> Core loop: In the first 30 seconds, you lower your bucket, hook a glowing wish, and choose to grant it, twist it, or throw it back before the well floods.
> Why replay: Every run deals a new deck of 100 wishes, a new town, and new twist rules, so no two towns ever play the same.

Exactly 4 lines, 82 words, 415 characters — under the 120-word / 800-character
limits. Plain text only, no formatting.

## Why this pitch

The judge ranks replayability first, so the pitch is built around a replay
engine rather than a setting:

- **Replayability:** three independent random axes per run — a deck of 100
  wishes, a new town, and new twist rules. The number is stated, so the
  size of the possibility space is concrete, not hand-waved.
- **Originality:** fishing wishes out of a well and choosing grant / twist /
  throw-back is not a clone of a known game, and the twist is that granting
  a wish rewrites the town — the player's own choices are the chaos.
- **Clarity:** one clear verb per beat — lower, hook, choose — inside a
  30-second timer ("before the well floods"), so the first 30 seconds are
  immediately playable in the reader's head.
- **Buildability:** a single-screen game — one well, one bucket, wish cards,
  a town state. No large world, no multiplayer, no heavy art.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes `pitch.txt`, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. Running it twice
produces byte-identical output: the pitch is a constant, there is no
network, no randomness, and no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
./test.sh
```

## License

MIT — see `LICENSE`.
