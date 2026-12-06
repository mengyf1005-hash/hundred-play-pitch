// The Hundred-Play Pitch Jam — u-stephenc98-the-hundred-play-pitch-jam-03cea4bd
//
// One pitch for an original game idea, in exactly four lines:
// Name, Hook (one sentence on why it is fun), Core loop (what the player
// does in the first 30 seconds), Why replay (what makes every run
// different). Within 120 words or 800 characters, plain text only.
// This program writes that pitch, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the pitch and nothing else, so its
// character count is the pitch's character count (415).
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const PITCH = readFileSync(join(dirname(fileURLToPath(import.meta.url)), "pitch.txt"), "utf8");

// Fail-fast guard: pitch must be non-empty, exactly 4 lines, within the
// 120-word / 800-character gate, and carry no trailing newline. Throw
// before any output directory or file is created.
if (PITCH.length === 0) throw new Error("pitch is empty");
if (PITCH.trim().length === 0) throw new Error("pitch is blank");
if (PITCH.endsWith("\n")) throw new Error("pitch must not end with a newline");
if (PITCH.split("\n").length !== 4) throw new Error("pitch must be exactly 4 lines");
const wordCount = PITCH.trim().split(/\s+/).length;
if (wordCount > 120) throw new Error(`pitch exceeds 120 words (${wordCount})`);
if (PITCH.length > 800) throw new Error(`pitch exceeds 800 characters (${PITCH.length})`);

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), PITCH, "utf8");
