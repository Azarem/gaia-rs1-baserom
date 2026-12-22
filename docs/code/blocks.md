# Code and data blocks

Each block is one file, `extracted/system/<block>.asm` (assets are in `jp/files.json` and not listed). This page is printed by `scripts/analysis/blocks-doc.mjs`.

- The code banks ($00-$04, $09) are cut into modules at borders that no private reference crosses (`scripts/analysis/module-borders.mjs`, segments under 1 KB joined to the one before), by `scripts/import/code-modules.mjs`. `module_BB_AAAA` names a module whose role is not known yet.
- Blocks stay at their original address, so the split does not change the ROM. A block cannot cross a 32 KB bank, which is why the bank-crossing audio blocks come in two halves.
- No block is marked `movable`. "Short refs" counts the 2-byte references and branches that cross the block's border (`scripts/analysis/movable-blocks.mjs`): a block with any must stay in its bank. A 0 does not make a block movable either: data is reached through pointers the text does not show as labels: map streams by 2-byte words whose bit 15 picks bank $16 or $17, audio blocks by 3-byte linear pointers ($04:C800/$C8C0), town and event tables by 2-byte pointers inside their bank, graphics by bank:address pairs built in code. Moving any of them needs those encodings typed first.

| Block | Range | Bytes | Parts | Short refs | Note |
| --- | --- | --- | --- | --- | --- |
| `engine_core` | $00:8000-$00:B937 | 14648 | 40 (23 code) | 409 | boot, reset, NMI, IRQ, the VRAM DMA service and the shared bank-0 helpers (157 outside users). |
| `module_00_B938` | $00:B938-$00:C707 | 3536 | 3 (2 code) | 162 |  |
| `module_00_C708` | $00:C708-$00:DD7B | 5748 | 6 (3 code) | 229 | party-record readers among them (TextSys_BattleMenu). |
| `event_interpreter` | $00:DD7C-$00:E5D4 | 2137 | 7 (4 code) | 4 | EventExecute_Dispatch and the EventOp_* handlers. |
| `map_screen` | $00:E5D5-$00:FFAF | 6619 | 2 (1 code) | 23 | MapScreen_Load and the country/town name writers. |
| `bank01_entry` | $01:8000-$01:A8FB | 10492 | 34 (17 code) | 103 | bank $01 entry thunks and the code reached from them. |
| `field_map` | $01:A8FC-$01:C383 | 6792 | 34 (17 code) | 121 | FieldCmd_Map (loads the map in $15F0) and the map/event script reader at $01:BC24. |
| `command_pool_reader` | $01:C384-$01:D2DB | 3928 | 6 (3 code) | 43 | the command pool readers (rs1 RUNBOOK 5.24.9), $01:C384-$01:D2DB. |
| `module_01_D2DC` | $01:D2DC-$01:D835 | 1370 | 5 (3 code) | 6 | reads the field-map word (rs1 RUNBOOK 5.26). |
| `module_01_D836` | $01:D836-$01:EF78 | 5955 | 2 (1 code) | 15 |  |
| `module_01_EF79` | $01:EF79-$01:FFFF | 4231 | 6 (3 code) | 0 |  |
| `bank02_entry` | $02:8000-$02:802F | 48 | 5 (2 code) | 4 | bank $02 IRQ wrapper and entry thunks. |
| `display_object_spawn` | $02:8030-$02:8A70 | 2625 | 8 (4 code) | 139 | display-object thunks, spawn and stack opcodes. |
| `display_object_ops` | $02:8A71-$02:A2A5 | 6197 | 5 (3 code) | 186 | display-object opcode handlers: call frames, node stack, position records. |
| `display_object_actor_ops` | $02:A2A6-$02:ACA2 | 2557 | 9 (5 code) | 107 | display-object opcode handlers: actor animation, BG1 scroll. |
| `display_object_engine` | $02:ACA3-$02:E91B | 15481 | 71 (36 code) | 323 | the display-object engine and the IRQ frame handler (141 outside users). |
| `display_object_sprites` | $02:E91C-$02:F769 | 3662 | 5 (3 code) | 55 | sprite records: allocation, attributes, OAM commit. |
| `bank02_tail` | $02:F76A-$02:FFFF | 2198 | 8 (3 code) | 62 |  |
| `bank03_slots_8000` | $03:8000-$03:9DF2 | 7667 | 11 (6 code) | 0 | bank $03 slot table at $8000 and its routines. |
| `bank03_data_9df3` | $03:9DF3-$03:B7FF | 6669 | 1 | 0 | data read by BalloonWindowOpen and BalloonWindowShape. |
| `bank03_slots_b800` | $03:B800-$03:FFFF | 18432 | 8 (4 code) | 0 | bank $03 slot table at $B800 and its routines. |
| `audio_service` | $04:8000-$04:8601 | 1538 | 3 (2 code) | 7 | sound service and SPC700 upload (SoundDriverUpload). |
| `audio_tables` | $04:C74F-$04:D2BF | 2929 | 4 | 7 |  |
| `audio_bank04_end` | $04:FDDC-$04:FFFF | 548 | 1 | 0 |  |
| `audio_bank05` | $05:8000-$05:81BC | 445 | 1 | 0 |  |
| `audio_bank05_end` | $05:FF98-$05:FFFF | 104 | 1 | 0 |  |
| `audio_bank06` | $06:8000-$06:81DC | 477 | 1 | 0 |  |
| `audio_bank06_end` | $06:FF78-$06:FFFF | 136 | 1 | 0 |  |
| `audio_bank07` | $07:8000-$07:8C96 | 3223 | 1 | 0 |  |
| `audio_bank07_end` | $07:F9B9-$07:FFFF | 1607 | 1 | 0 |  |
| `audio_bank08` | $08:8000-$08:83A4 | 933 | 1 | 0 |  |
| `audio_bank08_end` | $08:DC66-$08:FFFF | 9114 | 1 | 0 |  |
| `audio_bank09` | $09:8000-$09:A467 | 9320 | 1 | 0 |  |
| `bank09_head` | $09:A875-$09:C036 | 6082 | 2 (1 code) | 0 | data after the last audio block, and Bank09_InitTileRowBuffer. |
| `tile_rows` | $09:C037-$09:CB6F | 2873 | 5 (3 code) | 48 | tile-row upload and tile pattern drawing (bank $09). |
| `tilemap_transfer` | $09:CB70-$09:D494 | 2341 | 1 (1 code) | 36 | tile slots, tilemap blocks and the VRAM transfer queue (bank $09). |
| `sprite_windows` | $09:D495-$09:FFFF | 11115 | 8 (4 code) | 45 | sprite windows, node chains and the bank-$09 display-object bodies. |
| `graphics_bank11_e760` | $11:E760-$11:E8FF | 416 | 1 | 0 |  |
| `graphics_bank11_f100` | $11:F100-$11:FFFF | 3840 | 1 | 0 |  |
| `graphics_bank14_c500` | $14:C500-$14:FFFF | 15104 | 1 | 0 |  |
| `palettes_bank15_b180` | $15:B180-$15:B83F | 1728 | 1 | 0 |  |
| `palettes_bank15_ba40` | $15:BA40-$15:C83F | 3584 | 1 | 0 |  |
| `graphics_bank15_ca40` | $15:CA40-$15:CBDF | 416 | 1 | 0 |  |
| `graphics_bank15_ccc0` | $15:CCC0-$15:CFBF | 768 | 2 | 0 |  |
| `graphics_bank15_f7c0` | $15:F7C0-$15:FFFF | 2112 | 1 | 0 |  |
| `map_streams_16` | $16:8000-$16:FFFF | 32768 | 138 | 0 |  |
| `map_streams_17` | $17:8000-$17:FFFF | 32768 | 218 | 0 |  |
| `map_record_index` | $18:8000-$18:FFFF | 32768 | 232 | 40 |  |
| `world_map_tables` | $19:8000-$19:FFFF | 32768 | 38 | 0 |  |
| `command_pool_bank1a` | $1A:8000-$1A:FFFF | 32768 | 1 | 0 |  |
| `command_pool_bank1b` | $1B:8000-$1B:FFFF | 32768 | 1 | 0 |  |
| `command_pool_bank1c` | $1C:8000-$1C:A61F | 9760 | 3 | 0 |  |
| `pool_index_1a1b` | $1C:A620-$1C:ACF3 | 1748 | 1 | 0 |  |
| `pool_index_1c` | $1C:ACF4-$1C:AE21 | 302 | 2 | 0 |  |
| `name_tables` | $1C:AE22-$1C:FFFF | 20958 | 12 | 0 |  |
| `event_scripts` | $1D:8000-$1D:FFFF | 32768 | 69 | 0 |  |
| `display_objects` | $1E:8000-$1E:FFFF | 32768 | 293 | 0 |  |
| `bank1f_tail_block` | $1F:FFC0-$1F:FFFF | 64 | 1 | 0 |  |
