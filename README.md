# @gaialabs/rs1-baserom

GaiaLabs base ROM package for **Romancing SaGa** (Super Famicom, Japan, Rev 1).

This package supplies the game-specific database that [gaia-core](https://github.com/Azarem/gaia-core) needs to extract the ROM into assembly and asset files and to rebuild a byte-identical ROM from them. It holds the ROM map and its documentation only: no translation, no save editor, no patches.

The mapping started from [ViewtifulSlayer/rs1-baserom](https://github.com/ViewtifulSlayer/rs1-baserom), whose region names, routine names, notes and table layouts were imported here (see `NOTICE.md`).

You need your own copy of the ROM. This repository does not include ROM images.

| | |
| --- | --- |
| ROM | `Romancing Sa-Ga (Japan) (Rev 1)`, 1,048,576 bytes, unheadered |
| SHA-1 | `6ab826e716869d4065307186a09925dde7cd488d` |
| Mapping | LoROM, 32 banks of `$8000` (file offset = bank × `$8000` + address − `$8000`) |

## Usage

```sh
npm install
echo ROM_PATH=path/to/romancing-saga-jp.sfc > .env.local
npm run extract:lt     # ROM -> extracted/ (assembly with line tracking, assets)
npm run rebuild        # extracted/ (+ baserom/) -> rebuilt/, prints the SHA-1
npm test               # byte-exact test: extracted/ alone, pinned, compared with the original ROM
```

A rebuild of an unchanged extract must print the SHA-1 above.

From code, the package exports `db` (the `DbGameRomModule`), `extract(romPath, outPath)` and `rebuild(inPath, outPath, baseRomPath)`.

## Layout

| Path | What it is |
| --- | --- |
| `jp/config.json` | Header, LoROM mapping, vectors, compression settings. |
| `jp/blocks.json` | Code and data blocks and their parts (code, tables, scripts, pointer tables). Extract writes these as `.asm`. |
| `jp/files.json` | Assets written as their own files: graphics, palettes, tilemaps, battle and field sprites, map tile blocks, the SPC700 driver and the audio blocks. |
| `jp/structs.json`, `jp/types.json` | Record layouts (event scripts, display-object scripts, town blocks, battle sprite records and more). |
| `jp/stringTypes.json` | Text encodings: the kana/kanji dictionary, dialog, pool and name strings. |
| `jp/copdef.json` | Script command definitions. |
| `jp/overrides.json` | Per-address hints, mostly accumulator/index width (`M`, `X`) where static decoding needs them. |
| `jp/fileTypes.json` | Asset kinds and their extensions. |
| `jp/names/` | Label names by file offset, one file per bank. |
| `notes/` | Block notes, part notes and inline comments, one file per bank. The extractor writes them into the `.asm`. |
| `docs/ram/` | The RAM map. |
| `docs/code/blocks.md` | Every block with its range, role and what ties it to its bank. |
| `docs/reference/` | Reference write-ups carried over from rs1-baserom (display-object opcodes, bank-9 far calls and scroll API, map tables). |
| `docs/walkthrough/` | A scenario walkthrough, used to find test points for runtime checks. |
| `plans/mapping/` | The mapping plan and the edit specs that produced the current state, in order. |
| `../gaia-analysis/games/rs1/scripts/import/` | Generators for those specs (from rs1-baserom data or from tables read out of the ROM). They moved to the gaia-analysis package. |
| `../gaia-analysis/games/rs1/scripts/analysis/` | Runtime probes (Mesen2), renderers and decoders used to find and check the mapping. |

## Editing the map

Change the map with the tools, not by hand, so every change is checked. The tools come from `@gaialabs/analysis` (`../gaia-analysis`, configured by `gaia.config.ts`); run `npm install` once to link it.

| Command | Does |
| --- | --- |
| `npm run blocks -- <spec>` | Split, merge, retype, rename or move parts, or turn parts into files. It extracts and rebuilds before and after and refuses an edit that changes the ROM or the text of any label it did not touch. |
| `npm run names -- <spec>` | Rename labels by file offset. `--check` verifies every name resolves. |
| `npm run merge -- <spec>` | Set block notes, part notes and comments. `--check` verifies every note has a home. |
| `npm run audit` | Looks for raw addresses that should be labels, orphan notes and similar. |

The gate after every change: `npm run extract:lt`, `npm run rebuild` (same SHA-1), `npm run names -- --check`, `npm run merge -- --check`, `npm run audit` (no findings), `npm test` (byte-exact with the original ROM) and `node ../gaia-analysis/games/rs1/scripts/analysis/boot-shot.mjs` (boots to the title in Mesen2).

## Status

- Byte-identical rebuild.
- 73 groups and 252 scenes (`jp/groups.json`): one group per area with a scene per map record, the world map regions, the title screen and the shared system scenes. Every block and file is in a scene.
- 271 blocks (238 code parts) and 803 asset files; no block holds a `Binary` part. The 74 parts nothing reads are `Byte` arrays, listed with the reason in `docs/code/unknown-data.md`.
- Mapped: the event script and display-object script machines, the command pool, text and dictionaries, town blocks, map records and streams, battle sprite records and sprites, field sprites, map tiles, palettes, the SPC700 driver and audio data.
- Code is cut into 22 module blocks (`docs/code/blocks.md`); no block is movable yet: they are tied to their banks by 2-byte references and by pointer encodings that are not typed yet.

See `plans/mapping/mapping-action-plan.md` for the phase-by-phase state and what is open.

## License

Licensed under the GNU General Public License, version 3 or (at your option) any later version (`GPL-3.0-or-later`); see [LICENSE](LICENSE).

Game data, and disassembly derived from the ROMs, belong to their respective rights holders and are not covered by this license.

Parts imported from ViewtifulSlayer/rs1-baserom keep their MIT License notice; see [NOTICE.md](NOTICE.md).
