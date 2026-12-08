// The Hundred-Play Pitch Jam —
// u-stephenc98-the-hundred-play-pitch-jam-03cea4bd
//
// One pitch for an original game idea, written in exactly four lines:
// Name, Hook (one sentence on why it is fun), Core loop (what the
// player does in the first 30 seconds) and Why replay (what makes
// every run different and pulls you back). Max 120 words or 800
// characters, plain text. This program writes that pitch, exactly,
// to <output>/entry.txt. No trailing newline: the file holds the
// pitch and nothing else, so its character count is the pitch's
// character count (315).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const PITCH =
  `The Hum Cartographer
You map a dungeon that only exists while you hum — stop humming and the walls vanish.
Hum a tune and the dungeon builds itself to your melody; walk the corridors you sang into being.
Every hum is a new map, every melody a different dungeon — your next tune builds a world no one has played.`;

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), PITCH, "utf8");
