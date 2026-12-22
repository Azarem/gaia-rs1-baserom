# Driving the game in Mesen2

What a scripted run needs to know about RS1. Tool names are those of the GaiaMesen / mesen2-mcp server (`MCP_README.md`). The headless `--testrunner` way of `scripts/analysis/boot-shot.mjs` works too, with the same Lua calls.

## Inputs

| Button | Effect | Evidence |
| --- | --- | --- |
| D-pad | Walk; walking into an enemy starts a battle | [GF] |
| A | Confirm in menus; steps ashore when a ship faces a dock | Menus: rs1 runbook tests. Docking: [GF] |
| B | Cancels a battle command | [GF] |
| Y | Opens the field menu | rs1 runbook, `rs1-jp-field-quiet` test |
| Select | Opens the region map; L/R turn its pages | rs1 runbook |
| Title to field | Played headless 2026-12-22 (`scripts/analysis/play-probe.mjs`): Start on the title (NEW GAME) at ~frame 260; gender page from ~380, A picks 男; character page, A picks the highlighted Albert (18, きぞくのむすこ); name page from ~650 with the cursor on the kana switch: A switches kana, Up wraps to the bottom row, A types, **Start ends the name**; then about 800 frames of intro text (A pressed every ~45 frames) to the field at about frame 2500 | Played |
| Talk | Not recorded yet | Q3 |

At normal speed a 36-frame hold to the right moved the party 3 units (`$7E:100B` `$40` to `$43`), so about **12 frames per map unit** [RAM]. The low nibble of `$7E:11A0` is the walking speed (0 slow, 4 normal, F fast).

## Values to watch

All in work RAM; the MCP `workRam` type uses the offset without the bank (`$7E:1712` is `0x1712`, `$7F:600E` is `0x1600E`).

| Address | Meaning | Use |
| --- | --- | --- |
| `$7E:1712` | Scene mode: 7 field, 8 battle, `$E0` leaving battle | Main loop: branch on this |
| `$7E:1009` (16-bit) | Field map word | Which room we are in. This is the real map id |
| `$7E:100B` / `$7E:100C` | Party X / Y | Position. X rises to the right, Y rises downward |
| `$7E:11A0` | Facing and speed. Read in Albert's opening (2026-12-22): `$04` down, `$14` up, `$24` right, `$34` left (high nibble = facing, low = speed 4); the `$8x`-`$Bx` values above `$80` were not seen | Face before talking |
| `$7E:11A3` | Area label shown on the save screen | Cheap "which place" check; ids in [names.md](names.md) |
| `$7E:1133`-`$1162` | X,Y of 24 map symbols | Where the enemies and people are |
| `$7E:119D` | Party size | Someone joined or left |
| `$7E:000A` + `$80`n | Character id of party slot n | Who is in the party |
| `$7E:000E` + `$80`n | Current HP on the field | Heal when low |
| `$7F:600E` + `$100`n | Current HP in battle | Same, in battle |
| `$7E:1006`, `$7E:1008` | Gold, jewels | Chest or reward received |
| `$7E:101D`-`$1098` | 62 item slots (id, quantity; `$FF` empty) | Item received |
| `$7E:109D`-`$10A8` | Region and place unlock bits | Place opened |
| `$7E:10FC` | Vehicle: 0 walk, 1 horse, 2 wagon, 3 ship, 4 Lady Luck | Aisha and Hawk openings |
| `$7E:1125` (16-bit) | Event rank, probably the battle count (Q1) | Scenario windows |

Do **not** use `$7E:1681` to tell where the party is: the region map viewer overwrites it and does not restore it.

## Working pattern

1. `load_state_file` the last checkpoint.
2. `play_input` one short leg (one corridor or one conversation), or `run_until` with `memoryEquals` on the map word, a coordinate or the scene mode.
3. Read `$1712`. If it is 8, run the battle routine until it returns to 7, then read the position again. A battle can also interrupt a leg halfway.
4. At the leg's end compare the map word and X/Y with the expected values, and `take_screenshot`.
5. `save_state_file` with `meta` holding the checkpoint name, map word, X, Y, party size and `$1125`.

Rules that come from the game:

- **Do not replay one long blind input file across moving enemies.** Record per leg from a saved state. A recording from a fixed state is repeatable; a leg replayed from a slightly different state is not.
- **Save before every fixed fight and before every choice.** Each choice in these notes is a branch point.
- **Dialogue:** press and release A with a gap instead of holding it, and stop when the scene mode and the coordinates respond again. There is no known "text box open" flag yet (Q4).
- **Battle routine, simplest form:** confirm the default attack for everyone. Heal at an inn (free) between dungeon runs.
- **Every battle advances the count.** Retrying from a state does not, because the state restores it.

Checkpoint names: `<run>_<scenario id>_<step>`, for example `albert_O1_04_cave_boss_before`.

## Shortcuts that alter memory

They reach a place without playing to it. Say so in the state's `meta` (`poked: true`), and never use such a state as evidence for how the game opens things.

- **Open the map:** the rs1 "safe" values are `$109D`=`1F`, `$109E`=`FB`, `$109F`=`FF`, `$10A0`=`37`, `$10A1`=`EF`, `$10A2`=`7F`, `$10A3`=`1F`, `$10A4`=`FF`, `$10A5`=`1F`, `$10A6`=`1F`, `$10A7`=`6F`, `$10A8`=`F0`. The bits left out are Copper Pass, plus Doradol, Iron Rock and Kant Isle, which the runbook marks as broken (Doradol and Kant Isle lock the game).
- **Move the clock:** write `$7E:1125`, then enter a map that runs the check.
- **Survive:** write the current HP words. Unlike the two above this changes no world state.

## Proposed code/data log runs

Goal (plan item 7.B): find which code reads the tile banks `$0F`-`$11`, `$13` and `$14`, and which bytes belong to which image. That needs variety on screen (monster families, party members, towns, dungeons, menus), not story progress. `reset_cdl` at the start of each run, `save_cdl` at the end, and merge.

| Run | Follow | What it puts on screen |
| --- | --- | --- |
| R1 | Albert, [O1](01-openings.md#o1-albert) to Mirsaburg | Castle, field, cave, ship deck, snowfield, village, region map, two boss fights, guests. The widest single opening, and it needs no recruiting |
| R2 | Gray, [O3](01-openings.md#o3-gray), sail straight back, then [E5](02-early-scenarios.md#e5-aurefont-invasion) | Ship, Jelton, Melvir (the largest town), its sewers, the gold mine, goblin group fight. Starts at count 48, so E5 is still open until 80 |
| R3 | Hawk, [O4](01-openings.md#o4-hawk) | Sailing, ship boarding, pirate and sailor enemies, the storm |
| R4 | Aisha, [O5](01-openings.md#o5-aisha) | Horse riding, steppe animals, bandits, the harem |
| R5 | Menus, from any state | Every page of the Y menu, equipment, magic, formation, the Select map pages, a shop, the save screen |

R1 with R5 is the best first log: it covers all the kinds of scene asked for (battles, menus, town and field maps).

These runs will not show late monsters or most bosses. Once R1 has exposed the routine that loads a monster's tiles, it is cheaper to feed that routine each of the 256 name-table ids than to play to every monster.
