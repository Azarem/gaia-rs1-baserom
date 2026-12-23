# Mapping audit plan

Written 2026-12-22 for User. Status: **phases 0 to 3 are done (2026-12-22), phase 4 is under way.** Nothing is committed. The findings below describe the state before phase 1.

Goal: someone who opens `extracted/` for the first time can tell what each file, routine, text command and variable does. After that, the documentation pass can describe the game instead of decoding names.

The companion page [name-mapping.md](name-mapping.md) lists the original rs1-baserom names next to the proposed ones. The method follows `gaia-core/docs/rom-mapping/` (the guide).

## Summary

1. **The dialogue is partly decoded wrong, not only badly named.** One text command has a variable length, but our definition gives it three bytes. In 166 of 1,023 text streams, commands and letters appear that are not there. This must be fixed before anything in the text is renamed.
2. **The text command names say nothing.** `OP10`, `SW0`, `ENTF` and `S:47` cover almost 15,000 commands. The handlers are readable, so nearly all can get a real name now.
3. **The code blocks were cut by reference borders, not by purpose.** `engine_core` holds the save system, the windows and most text commands. 95 purpose-named blocks can replace the large ones in banks $00 to $03 and $09.
4. **About 700 names came over unchanged from the research repository.** Many hold a wrong bank (`FUN_00e41a` is in bank $02) or only an address.
5. **Several guide steps were skipped.** The largest ones are line comments (none exist), subsystem pages, the scene list and the code/data log runs.

The work is ten phases. Both decisions at the end are made.

## Findings

### 1. Text decoding errors

The type `PoolString` in `jp/stringTypes.json` was checked against the command handlers at $00:A151 to $D579. All 1,023 text streams were then decoded twice, with the current operand sizes and with the sizes the handlers really read.

| Check | Current | Corrected |
|---|---:|---:|
| Streams where the last command runs past the end | 47 | 1 |
| Streams with at least one wrong command border | 166 | 0 by definition |
| Commands that occur only by mistake (`OP16`, `OP20`, `OP21`, `OP23` to `OP27`, `OP2E`, `OP2F`, `OP31`, `OP35` to `OP37`, `OP39`, `OP3D`, `OP3E`, `OP41` to `OP45`, `OP48`, `OP4B`, `ENT9` to `ENTE`) | present | 0 uses |

The fact that these rare commands all vanish is the strongest sign that the corrected sizes are right. One stream (index $385) still ends one byte late and needs a look.

| Problem | Example | Correction |
|---|---|---|
| `OP4A` is a walking path: slot, count, then *count* step bytes. We read three bytes | `[OP4A:D,5,2][OP20:28,41][OP30:4A][ENTC:6]` is really one path of five steps, followed by a second path | Needs a counted operand in gaia-core, see decision 1. 651 real uses |
| `OP1C` holds one stream number for each choice and one for cancel, two bytes each. We read three bytes | `[OP1C:0,FF,0]` | Same core feature, or a list by hand. 8 real uses |
| Sub-commands of `S` have wrong sizes | `S:4B` takes no operand, we read three. `S:69` takes one, we read two. `S:25`, `S:33`, `S:37` and `S:38` are also too long, and `S:2F` is too short | Correct `subTypes` now, no core change |
| `SW0` to `SW3` are marked `halt` | After a test or a choice, the text goes on behind the jump. The `halt` cuts it there | Remove `halt`. The 2,595 `poolstring_` labels should then shrink to about the 1,021 that are real stream starts |
| `[FE]` is printed as a raw byte 152 times | `こんな女は[FE]あいてにしない` | A space: the font tile is blank and the build stamp routine at $00:B4F1 writes $FE for a space. Mapped to `　` |
| `NameString` has 87 kanji as `[K:nn]`, `PoolString` knows all 192, and the two disagree on 4 | Index 156 and 157 read 近衛 in one and 名誉 in the other | **No error.** The names and the dialogue use two different fonts that differ above index $80. The dialogue font (1bpp, file $AD7C0) was compared in the ROM. Do not give both types one table |

The rebuild was never wrong, because wrong names still give the right bytes. A matching SHA-1 does not prove that text is decoded correctly.

### 2. Names that say nothing at first glance

| What | Count | Example | Proposal |
|---|---:|---|---|
| Text commands | 76 definitions, 122 sub-commands | `[OP28:41,E]` | `[SKIP_IF_FLAG_IN:41,E]`, name mapping 1 to 4 |
| Path steps inside `OP4A` | 16 | `F4` | `path_chase`, name mapping 3 |
| Text labels | 2,595 | `poolstring_0D85BF` | `text_1C4`: the stream index, so that `[GOTO1:C4]` can be found by search |
| Event script structs | 366 | `ev_set_5`, `ex_var0c_imm16` | Name the width and the operator. 270 of them are never used |
| Display object structs | 257 | `do_blit_a`, `do_class_2_call_c579_a_00` | Name the difference. 129 are unused `do_nop` entries |
| Scripts | 101 + 287 + 695 | `display_object_4A`, `do_script_0F6...`, `event_script_0E9...` | Script number, then what it shows or does |
| Routines named after an address | about 330 | `Bank09_Thunk_E406`, `FUN_00ec18` | Name of the target, name mapping 10 |
| Parts `binary_XXXXXX` | 163 | `binary_00800B` is code | Name by content. The word "binary" is false for all of them, since no part has that type |
| Map records | 230 | `map_record_XXXX` | The scene that owns the record |
| Files named by position | about 580 | `map_stream_16_8B00`, `tile_block_1F` | Guide prefixes `map_`, `gfx_`, `pal_`, `bgm_`, `smp_` |
| Unnamed RAM | about 290 addresses in $1000-$1FFF with 2,360 uses, 210 direct-page addresses with 9,800 uses | `$143E` (98 uses) | `npcFacing`, name mapping 9 |
| RAM style | 131 names | `party_record0_name_lo` | camelCase as in the guide |
| Address operands in text | 766 | `[OP47:11,6B,0]` | Prints as three bytes. Give `POKE` a readable operand if core allows it (high byte comes first) |

Direct-page numbers mean different things in different routines (D is $0000, $1200, $1700 or $1800). Name them per base address and never as one list.

### 3. Files and blocks

- 272 `.asm` files with 182,000 lines. The largest are `display_objects` (21,500 lines), `event_scripts` (18,000), `display_object_engine` (11,200) and `engine_core` (10,100).
- `scripts/import/code-modules.mjs` cut the code where no private reference crosses, and joined pieces below 1 KB. That is safe but shows no purpose.
- Names that mislead: `command_pool_reader` does not read the command pool. It moves the NPCs and loads the map objects. `engine_core` is mostly text and menus. `module_00_B938`, `module_00_C708`, `module_01_D2DC`, `module_01_D836`, `module_01_EF79`, `bank01_entry`, `bank02_entry`, `bank02_tail`, `bank03_slots_8000`, `bank03_data_9df3`, `bank03_slots_b800`, `bank09_head` and `bank1f_tail_block` are addresses.
- `map_screen` is the world map screen, not the field map.
- The scene `system/engine` is a store room for everything without a place.
- The mapped parts are otherwise in order: every block and file has a valid scene, no scene id is double, no part has the type `Binary`.

### 4. A wrong register width

`FUN_00ae35` ($01:AE35) is decoded with a 16-bit accumulator, but it runs with 8 bits. Therefore it shows nonsense such as `LDA #$8D80`, `ORA $21, X` and a call to `code_00A943`, which is no routine. `jp/overrides.json` holds `"44597": { "M": 0 }`; the original research says M = 1. A search for the same pattern in all code found no second case. Correct it before the split, because the false label sits on a block border.

### 5. Guide steps that were missed or only half done

| Guide | Step | State here |
|---|---|---|
| 01 | `extracted/` ignored by git | 656 files are tracked. Decide on purpose or remove them from git |
| 01 | README and status current | README says 271 blocks (272). `docs/code/blocks.md` describes the layout before the scenes. The action plan still says that nothing is committed |
| 03 | Code/data log of a real play-through | Open (action plan 2.4). The runs R1 to R5 are in [walkthrough/scripting.md](walkthrough/scripting.md) |
| 03 | Warp to every scene, with a picture | Not done. 252 scenes have no picture and no way in |
| 05 | Scene list tied to the walkthrough | Scenes are numbers (`melvir_01`). No crosswalk page. The groups `cave`, `dungeon` and `monsters` name no place |
| 06 | M/X correct at every entry | One error, finding 4. 1,847 overrides: check which are still needed |
| 07 | Unknown data list current | 74 parts with 27,000 bytes are typed `Byte` without a meaning. They are listed, which is correct |
| 08 | No bank number or raw pointer left | One pointer list is still `&Binary` (`bank18_pointer_table`) |
| 08 | Movable blocks tested | No block is `movable`, no test was made |
| 09 | Operand sizes from the jump table; no visible glyph as `[XX]` | Finding 1 |
| 09 | Texts compared on screen | Not done |
| 10 | Files named by type and scene, pictures checked | Position names |
| 11 | One line for every class of data | No `docs/code/compression.md` |
| 14 | A note for every block | Many are missing or say only which script made the block |
| 14 | Notes explain when, what and why | 97 notes only point into the RUNBOOK of rs1-baserom, which a reader does not have |
| 14 | Line comments | `notes/comments/` does not exist |
| 14 | One page per subsystem | Only three generated pages. `docs/reference/` holds four copied pages with the old names |
| 14 | RAM in camelCase | snake_case |

## Naming rules for this work

1. A name says what the thing does in the game. No bank, no address, no `module`, `misc`, `data` or `tail`.
2. No evidence, no name. An unread routine is `sub_BBAAAA` with the true bank. A guess is allowed only with a note and an open question.
3. Routines in PascalCase, tables and blocks in snake_case, RAM in camelCase, text commands in capitals.
4. Handlers carry their family: `TextCmd_`, `TextSys_`, `EventOp_`, `EventExpr_`, `DisplayObjectOp_`, `NpcPath_`.
5. A stub has the name of its target plus `_Far` or `_Entry`.
6. Two things with one name differ by meaning, not by `A` and `B`.
7. The numbers a script uses stay visible (`text_1C4`, `bgm_05_...`).
8. A block covers one subject. About 200 to 2,000 lines of code is comfortable. Tables next to their only reader stay with it.
9. Every new name gets an entry in the name mapping, and every renamed routine a note of one to three sentences.

## Proposed code blocks

Every cut below is an existing label. For the cuts inside the present blocks, the instruction in front was looked at where the listing allowed it. `npm run blocks -- <spec> --dry-run` must confirm all of them, because `split-part` does not see code that falls through. Blocks below about 256 bytes may join a neighbour.

| Bank | Start | About bytes | Block | Purpose |
|---|---|---:|---|---|
| $00 | $8000 | 256 | `engine_entry_jumps` | far jump table 1 |
| $00 | $8100 | 428 | `engine_boot` | reset, hardware setup, clearing RAM |
| $00 | $82AC | 112 | `engine_joypad` | pads and button repeat |
| $00 | $831C | 364 | `engine_ppu_setup` | video registers, BG3 clear, blinking sprites |
| $00 | $8488 | 458 | `engine_vblank_nmi` | NMI, VRAM DMA, game clock, OAM |
| $00 | $8652 | 553 | `save_slots` | write, read and check the save slots |
| $00 | $887B | 61 | `engine_random` | random number in a range |
| $00 | $88B8 | 584 | `engine_frame_wait` | run one frame, wait for a button, IRQ |
| $00 | $8B00 | 436 | `window_hdma` | window shading and scrolling text |
| $00 | $8CB4 | 1612 | `world_map_decoder` | unpacks the world maps |
| $00 | $9300 | 470 | `scene_launch` | starts title, menus and message screens |
| $00 | $94D6 | 810 | `party_portraits` | party sprites in menus |
| $00 | $9800 | 72 | `engine_far_jumps` | far jump table 2 |
| $00 | $9848 | 1762 | `message_window` | open, close and frame windows |
| $00 | $9F2A | 584 | `text_script_engine` | main loop of the text scripts |
| $00 | $A172 | 450 | `text_script_dispatch` | command tables, GOTO, field command |
| $00 | $A334 | 722 | `text_glyph_draw` | letters, kanji, text cursor |
| $00 | $A606 | 1286 | `text_cmd_flags_inventory` | story flags, bag, equipment |
| $00 | $AB0C | 794 | `text_cmd_character_info` | names, class, sex, homeland |
| $00 | $AE26 | 308 | `text_cmd_spell_params` | spell targets, clearing the text |
| $00 | $AF5A | 1067 | `text_cmd_cursor_boxes` | cursor moves, boxes, writes to RAM |
| $00 | $B385 | 457 | `text_cmd_flow` | calls, tests, skips |
| $00 | $B54E | 351 | `name_entry_screen` | name entry |
| $00 | $B6AD | 436 | `text_cmd_numbers` | numbers, calls by choice |
| $00 | $B861 | 1862 | `menu_choice` | choices, cursor, list scrolling |
| $00 | $BFA7 | 670 | `formation_screen` | 3 x 3 formation |
| $00 | $C245 | 77 | `text_cmd_window_colour` | window colour |
| $00 | $C292 | 622 | `party_roster` | join, leave, character templates |
| $00 | $C500 | 676 | `text_cmd_wait_clear` | waits, closing and clearing windows |
| $00 | $C7A4 | 139 | `flag_nibbles_and_names` | 4-bit flags, printing names |
| $00 | $C82F | 793 | `screen_setup` | save menu, menu screens, fonts |
| $00 | $CB48 | 439 | `item_menu` | item list, digits, record pointers |
| $00 | $CCFF | 1909 | `battle_command_menu` | battle commands, items, weapons and techniques (one block since 2026-12-23: the item menu ends with BRA into the command menu) |
| $00 | $D474 | 1263 | `battle_spell_menu` | spell pages |
| $00 | $D963 | 861 | `battle_target_select` | picking a target |
| $00 | $DCC0 | 188 | `menu_helpers` | sounds, frame wait, field wait |
| $00 | $DD7C | 668 | `event_interpreter` | event script commands |
| $00 | $E018 | 1469 | `event_expressions` | event script arithmetic |
| $00 | $E5D5 | 1589 | `map_screen` | the map screen (Select) and the destination picker |
| $00 | $EC0A | 1574 | `map_screen_labels` | country and town names, side panel tiles |
| $00 | $F000 | 4016 | `system_stream_table` | system text stream index, build stamp |
| $01 | $8000 | 615 | `field_main_loop` | start of the field, main loop, opening menus |
| $01 | $8267 | 1032 | `field_party_path` | follower facing, X button, field objects, party path scripts |
| $01 | $866F | 1652 | `field_party_walk` | walking by pad |
| $01 | $8CE3 | 1881 | `field_tile_checks` | tile checks before a step, tiles that open and close |
| $01 | $943C | 450 | `field_npc_checks` | who stands on a cell |
| $01 | $95FE | 850 | `field_step_events` | recorded tiles, step events, the A button |
| $01 | $9950 | 3913 | `map_build` | interpreter that builds the maps |
| $01 | $A899 | 287 | `field_palettes_and_vram_queue` | palettes, the VRAM queue step and its sends |
| $01 | $A9B8 | 1149 | `map_rows_columns` | rows and columns of the map |
| $01 | $AE35 | 1574 | `field_tile_upload` | row, column and cell uploads |
| $01 | $B45B | 219 | `field_camera` | whole map, camera |
| $01 | $B536 | 1440 | `field_screen_effects` | fade, tint, mosaic |
| $01 | $BAD6 | 982 | `map_load` | loads a map entry |
| $01 | $BEAC | 769 | `field_commands` | field commands and their sub-commands |
| $01 | $C1AD | 471 | `field_event_start` | event start, facing |
| $01 | $C384 | 2886 | `npc_movement` | NPC path steps |
| $01 | $CECA | 671 | `map_npc_loader` | which NPCs a map has, by story flag |
| $01 | $D169 | 371 | `field_tile_sheets` | tile sheet uploads, OAM buffer |
| $01 | $D2DC | 1370 | `field_leader_sprite` | leader sprite |
| $01 | $D836 | 5096 | `field_npc_sprites` | NPC sprites |
| $01 | $EC1E | 311 | `field_party_npcs` | PartyNpcsSetup |
| $01 | $ED55 | 4779 | `field_tile_animation` | water and other moving tiles |
| $02 | $8000 | 96 | `display_object_far_jumps` | far entries of bank $02 |
| $02 | $8060 | 2300 | `display_object_runtime` | nodes, positions, script reader |
| $02 | $895C | 683 | `display_object_stack` | script stack |
| $02 | $8C07 | 587 | `display_object_flow` | calls, loops, waits, end |
| $02 | $8E52 | 1472 | `display_object_spawn` | waits, hiding, spawning children |
| $02 | $9412 | 952 | `display_object_colour` | sound, fixed colour, palettes |
| $02 | $97CA | 878 | `display_object_motion` | frames, moves, sprites, links |
| $02 | $9B38 | 620 | `display_object_windows` | sprite windows |
| $02 | $9DA4 | 1461 | `display_object_actors` | battle actors, buffers |
| $02 | $A359 | 588 | `display_object_scroll` | BG1 scroll, fades |
| $02 | $A5A5 | 1111 | `display_object_descriptors` | graphics descriptors, blits |
| $02 | $A9FC | 267 | `display_object_far_calls` | interrupt commit, stubs into bank $09 |
| $02 | $AB07 | 2036 | `actor_slots` | actor slots, grid cells, rows |
| $02 | $B2FB | 2231 | `formation_grid` | formation grid cells, rolls, compacting |
| $02 | $BBB2 | 396 | `display_irq` | IRQ on and off, frame waits, three window row wrappers |
| $02 | $BD3E | 1618 | `display_engine_start` | display engine start and stop, start scripts, pools |
| $02 | $C390 | 573 | `sprite_far_calls` | frame update and the far stubs into bank $09 |
| $02 | $C5CD | 1589 | `runtime_library` | bit helpers, square root, memory fill, find and copy, random |
| $02 | $CC02 | 2638 | `window_tiles` | window clipping, tile blits, map tile placing |
| $02 | $D650 | 2025 | `window_objects` | palettes, view slots, window images, fades, window objects |
| $02 | $DE39 | 1505 | `map_buffer` | map buffer cells, parts, window writes, bounds |
| $02 | $E41A | 449 | `bg2_scroll` | BG2 scroll and map buffer shifts |
| $02 | $E5DB | 228 | `palette_presets` | palette presets at $7F:820C |
| $02 | $E6BF | 470 | `tilemap_rows` | tilemap cells, row priority, scrolling |
| $02 | $E895 | 2306 | `sprite_canvas` | sprite buffers, object slots, sprite chains and canvas |
| $02 | $F197 | 514 | `sprite_descriptors` | descriptor slots, sprite palettes, sprite reset |
| $02 | $F399 | 2897 | `object_movement` | object moves, frames, move modes, stepping |
| $02 | $FEEA | 154 | `object_palettes` | object palette effects |
| $02 | $FF84 | 124 | `display_far_entries` | far stubs at the end of bank $02 |
| $03 | $8000 | 528 | `opening_sequence` | jump table of bank $03, the opening run (system/opening) |
| $03 | $8210 | 949 | `title_screen` | title menu, save check (title/title_screen) |
| $03 | $85C5 | 1858 | `opening_scenes` | opening scenes, HDMA, fades, sprites (system/opening) |
| $03 | $8D07 | 3270 | `ending_scenes` | the scene before the last battle and the ending (system/ending) |
| $03 | $99CD | 194 | `opening_gradient_hdma` | HDMA starts and the gradient of the opening (system/opening) |
| $03 | $9A8F | 868 | `ending_screen` | ending screen setup, shared title and ending uploads, palettes, bands (system/ending) |
| $03 | $9DF3 | 4621 | `window_shape_data` | balloon styles, window shape lists (system/text) |
| $03 | $B000 | 2048 | `scene_tables` | opening script, scene objects, ending tables (system/ending) |
| $03 | $B800 | 1207 | `battle_status_display` | status icons, number and label popups (system/battle) |
| $03 | $BCB7 | 841 | `title_unread_table` | no reader found (title/title_screen) |
| $03 | $DC80 | 128 | `title_palettes` | palettes copied to $7F:2B90 (title/title_screen) |
| $03 | $F0C0 | 2048 | `ending_text` | ending_text_data (system/ending) |
| $03 | $FDE0 | 544 | `ending_tiles` | tiles written by EndingSetup (system/ending) |
| $09 | $A875 | 6027 | `sprite_frame_table` | unread data, the sprite frame pointer table |
| $09 | $C000 | 2018 | `tile_rows` | tile row buffer and patterns, upload queues |
| $09 | $C7E2 | 534 | `bg1_scroll` | BG1 scroll steps |
| $09 | $C9F8 | 284 | `palette_buffers` | palettes at $7F:819A and $819C |
| $09 | $CB14 | 1235 | `tilemap_buffers` | tilemap allocation |
| $09 | $CFE7 | 1059 | `vram_transfer_queue` | transfer queue |
| $09 | $D40A | 1364 | `sprite_windows` | sprite windows |
| $09 | $D95E | 1091 | `oam_sprites` | sprite pool, OAM shadow |
| $09 | $DDA1 | 720 | `palette_slots` | sprite order table, palette slots |
| $09 | $E071 | 917 | `display_object_pool` | object pool, palette upload |
| $09 | $E406 | 1392 | `display_object_create` | create, draw, free objects |
| $09 | $E976 | 459 | `display_object_palettes` | palette effects, links |
| $09 | $EB41 | 915 | `display_object_movement` | moves, positions, animation tick |
| $09 | $EED4 | 122 | `vram_transfers` | direct transfers |
| $09 | $EF4E | 4274 | `tile_objects` | objects built from tiles, face sprites |

Not cut yet, because the code was read only in part:

- **Bank $04:** `sound_driver_upload` with the sound service. It is fine as it is.

Scenes for the blocks: `system/engine`, `system/text`, `system/menus`, `system/battle`, `system/field`, `system/world_map`, `system/events`, `system/display_objects`, `system/sound` and `title`.

Data blocks: split `event_scripts` by entry script, `display_objects` into scripts, sprite records and character templates, and `name_tables` into one block for each name table. The text pool stays in its two halves, because its streams are shared by many scenes.

Done in phase 5 (`r5-data-blocks.json`): `name_tables` became 8 blocks, one per table (`item_technique_name_table`, `technique_name_table`, `template_name_table` in menus, `monster_name_table` in battle, `area_name_table`, and three `unread_` blocks with no reader); `display_objects` became `display_object_lookup_tables`, `display_unread_data`, `character_templates` (menus), `battle_sprite_records`, `display_object_tile_data` and `display_objects`, which keeps the scripts; `event_scripts` keeps the scripts, and its tables went to `item_and_spell_tables` (menus: the item, equipment and spell code reads them) and `unread_tables_after_items`. Not done: `event_scripts` by entry script, which waits until the event scripts are read (phase 7).

## Phases

One kind of change per step. Each step keeps its spec in `plans/mapping/specs/`. After every step:

1. `npm run extract:lt`, then `npm run rebuild`. SHA-1 must stay `6ab826e716869d4065307186a09925dde7cd488d`.
2. `npm run names -- --check`, `npm run merge -- --check`, `npm run audit`.
3. The boot picture.
4. User reviews. Since 2026-12-22 (from phase 4 part 28) User asked Claude to make the local commits and go on until the plan is done, stopping for verification or sync.

| Phase | Work | Done when |
|---|---|---|
| 0. Baseline. **Done** | Run the gate once and store the result. `extracted/` is no longer tracked; `plans/` and `scripts/` are still untracked | All five checks passed, SHA-1 as above |
| 1. Correct decoding. **Done** | `subTypes`, `halt`, the $01:AE35 width, the `[FE]` glyph, `OP4A` with a counted operand, `OP1C` without operands (its table prints as GOTO entries) | Text labels went from 2,595 to 1,021, the real number of streams. The unused commands have 0 uses. **Not yet done:** compare a sample on screen |
| 2. Text command names. **Done** | Name mapping 1, 2 and 4. Labels `text_000` to `text_3FE` | No `OP`, `SW` or `ENT` left in `extracted/` |
| 3. False labels. **Done** | 490 labels: `binary_`, `FUN_` and `BankNN_Thunk_`. A stub has the name of the routine it really calls. Unread code is `sub_` and data is `data_`, with bank and address | No `binary_`, `FUN_` or `BankNN_Thunk_` name left |
| 4. Read the rest. **Done** (226 table handlers, 32 bank $02 runtime names, 80 wrong RAM names removed; then 139 display engine names, including 63 `_Far` stubs and the palette routines the original called "tile row"; then 37 sprite frame, canvas and object names; then 54 window, map buffer and palette fade names; then 25 engine start and display script names; then 26 formation grid names; then 27 actor slot names; then 15 bank $00 names: frame wait, joypads, random; then 29 bank $03 title, HDMA, VRAM and CGRAM names; then 33 bank $03 battle status icon, popup, scene and ending names; then 19 ending fade, scroll, text and palette names; then 21 bank $01 NPC step and field tile loading names; then 26 field scroll, fade, color math and reload names; then 22 map streaming, VRAM queue and leader step names; then 25 field frame, button, party step and palette names; then 26 leader and NPC sprite, tile animation and A button names; then 23 tile animation handler, text stream and map screen names; then 26 map drawing command names, then 19 more (map ops 0 and 4-F, NPC and recorded tile searches), then 17 step event and tile attribute check names, then 17 field frame mode and input handler names, then 19 field command dispatch, event start, map tile queue and color math names, then 15 map tile open/close, tile pair queue, tile atlas and map record names, then 31 more (map row/column tile writers, party NPCs, party path, tile animation kinds; fixed `map_tile_anim7_handlers`, which part 17 had put on the kind 0 handler); then 32 bank $00 map screen names, then 27 event interpreter, menu cursor and formation grid names, then 41 text window, number printing, font upload and sound helper names, then 54 battle command, item, spell and target menu names, then 60 engine start, save/load, NMI, OAM and jump table names, then 71 text stream, window, glyph, face, inventory and world map decoder names, then 36 last bank $00 names (menu cursor moves and scrolling, formation sprites, event skips and operands, map screen panels), which leaves bank $00 with no generic routine; part 26 had put 3 event names 2 bytes into their routines, moved to the routine starts (`r4-fix-event-offsets.json`), then 51 bank $02 tail names (object move modes and their table, step toward a point, object palette effects), then 45 bank $03 opening, title and ending names (the title code shows that system stream 9 is the continue menu and $0A the new game: GameStartContinue, GameStartNew), then 50 bank $02 display script record, queue, actor row script and helper names, which clears the bank $02 leftovers, then the last 40 (sound driver upload and commands, field leftovers, descriptor slots, frame exits, field_sub_handlers): no routine has a generic `code_`/`sub_` name now; then 19 data tables with known users (`r4-data-tables.json`) and `PartyFieldSlotsInit` renamed `FieldObjectSlotsInit` (open question on $100D). The unread rest is listed under "Unread rest" below. Found: `map_plot_mode2` in bank $01 is code decoded as bytes, to split in phase 5; `SpellLinePrint` ($00:D854) is decoded with an 8-bit accumulator where it is 16-bit, to fix in phase 5) | Bank $02 from $AB07, the 458 generic routines, the `_A`/`_B` pairs. Update the name mapping | Every block has a subject; the unread rest is listed |
| 5. Split and name blocks. **Done** (151 blocks outside the map scenes, listed by scene in `docs/code/blocks.md`, which is printed by `plans/mapping/blocks-doc.mjs`). Bank $00 done: 5 blocks became 42 (`r5-bank00-blocks.json`), in the scenes engine, text, menus, battle, events and world_map (menus, battle and world_map are new system scenes in groups.json); `CloseAllWindows` is cut at $9848 so it sits with the windows. Bank $01 done: 6 blocks became 22 (`r5-bank01-blocks.json`), all in system/field; $A899 and $A968 are one block. `map_plot_mode2` decoded as code (`MapPlotPattern`). Bank $02 done: 7 blocks became 29 (`r5-bank02-blocks.json`), the part from $AB07 cut after phase 4 read it; all in system/display_objects but `runtime_library` (system/engine). Bank $03 done: 7 blocks became 13 (`r5-bank03-blocks.json`); new system scenes opening and ending; the title data blocks named after addresses are renamed by content. Bank $09 done: 4 blocks became 15 (`r5-bank09-blocks.json`), cut before each `_Entry` stub; `bank09_head` is `sprite_frame_table`. The last blocks named after an address are renamed: `sprite_far_calls`, `command_pool_a`/`_b`/`_c`, `command_pool_ab_index`, `command_pool_c_index`, `rom_end_padding` (`r5-rename-address-blocks.json`). Vector labels named `Reset`, `Nmi`, `IrqHandler`; `SpellLinePrint` decoded with M = 0. Data blocks split (see under the block table). `docs/code/blocks.md` rewritten; block notes for the blocks that had none or a wrong one (`r5-block-notes.json`); `docs/code/unknown-data.md` and the name mapping point at the new blocks | The table above, one bank per step. Then `docs/code/blocks.md` new | No block is named after an address |
| 6. Routine and RAM names. **Done** (first pass of the direct page; see the end of this cell): 346 bank prefixes dropped as the name mapping says (`Bank09_X` is `X`, `Bank02_DisplayObject_X` is `DisplayObjectOp_X`; `r6-prefix-strip.json`); 48 names that held an address or a bank now say what they call or do (`r6-address-names.json`: the display object ops by their target, `SoftReset`, `InitHardware`, `SoftRestart` (the mapping guessed ClearJoypadState), `ColdataStepDown`, `Scene1Main`, the frame exits) | Name mapping 9 and 10, one block at a time. Use the direct page names of gaia-core (51ffb60): `"directPage": 4608` ($1200) in config.json: the reset code sets D = $1200 and the main code runs with it. Exceptions that need `direct` on their block or part: the bank $01 field blocks from `field_main_loop` to `field_event_start` ($01:8000-$C383, before phase 5 `bank01_entry` and `field_map`) set D = $1800, audio_service $1700 and $1F00. RS1 sets D with `LDX #imm`, `PHX`, `PLD` (29 places); core follows A, X, Y and the stack, so these set D (5b8954a). Core also keeps the offset of X and Y in a slot (`INX`, `INY`), takes a constant in X or Y as an exact address, merges the state that branches carry, forgets registers after a loop, and starts fresh after `RTS`/`BRA` where no branch leads (gaia-core working tree). Banks $02 and $09 are compiled C that set D to their stack frame, so they get no direct page names: `direct` 4608 ($1200) is set on the 48 code blocks of banks $00 and $03 (`r6-direct-page-main.json`) instead of `directPage` in config.json. Set: `direct` 6144 on the 22 bank $01 field blocks and 5888 on audio_service, `index` 0 (party records, $0000 + $80 x slot) and `indexY` $0300 (roster records) on the party_roster parts (`r6-direct-page.json`); `TextSys_Join` is its own part without `index`, since it reads a ROM table through Y (`r6-direct-page-fix.json`).  `npm run blocks` sets `direct`/`index`/`indexY` on blocks or parts; `npm run names` takes RAM names (`"ram": "$1207"`). $1712 was rs1's `battle_mode`; audio_service reads it as `$12` with D = $1700, the bank byte of the upload pointer `[$10]`, so it is `soundPointer+2` and $1710 `soundPointer` (`r6-ram-sound-pointers.json`). Caution for RAM names below $0200 (party records): parts without direct page names (banks $02, $09, data) still name `$000A, X` after the RAM at $000A. A first trial with four names ($1207 random_min, $1208 random_max, $1210 random_seed, $1211 random_step), before D was set for audio_service, named 15 operands wrongly there; with the values above the same names name 45 operands, all checked by hand. Direct page names done 2026-12-23 (core 1.0.14, tools from gaia-analysis): the 49 rs1 RAM names in camelCase as name mapping 9 says (`r6-ram-camel.json`; a byte of a longer variable is `name+n`, which the names tool now takes), then 326 direct page names: 153 for D = $1200 (`r6-ram-dp-main.json`), 145 for the field, D = $1800 (`r6-ram-dp-field.json`), 28 for audio_service, D = $1700 (`r6-ram-dp-audio.json`), listed in `docs/ram/ram-map.md`. Of these, 113 are scratch bytes that unrelated routines share (`temp` + address) and 51 field variables not read yet (`field` + address), by rule 2. The text stream stack is read with X, so its part has `index` 0 (`r6-text-stream-index.json`). Four routines named after an address are renamed after their variable (`r6-ram-routine-names.json`: `TextSys_MenuScreenOff`, `TextCmd_WindowScrollToggle`, `TextSys_WindowSkipRedraw`, `TextCmd_GlyphPalette2`). Banks $00 and $01 have no bare direct page operand left; 6,631 operands print a name. Left: 17 indexed operands in audio_service (bank $04): `index` there would name three operands wrongly, because core takes D = $1700 at the target of a backward branch that runs with D = $1F00 (SoundSampleDirUpload); `display_object_pool` ($7F:9E00) keeps its snake_case name, since the block of that name would be renamed with it; `eventPc` ($126F) is also a loop count in EndingSetup | The most used 100 addresses have names; no direct page operand of bank $00 or $01 is a bare number |
| 7. Structs | Event and display object families, name mapping 5 and 6 | No bare width number, no code in an operator that has a name |
| 8. Scenes and files | Warp to each scene, one picture each. Scene names, map records, files | Each scene has a name, a picture and a way in |
| 9. Notes | Replace the 97 RUNBOOK pointers, one note per block, line comments at the hard places | Each block note answers: when does it run, what does the player see |
| 10. Documentation start | `docs/code/index.md` and pages for main loop, text scripts, event scripts, menus, field, battle, display objects, sound, saving, compression. `docs/walkthrough/crosswalk.md` | Each block is reached from the index |

Phases 1 to 3 give the most for the least work. Phase 8 needs the emulator, all others only the files.

## Unread rest (end of phase 4)

Every routine has a name that says what it does. What is still named by its address, and where the work goes:

- **Script entries**: 695 `event_script_XXXXXX` labels in event_scripts.asm and 287 `do_script_XXXXXX` in display_objects.asm. They are entries of the event and display object scripts; they get names with the scenes (phase 8) and the structs (phase 7).
- **Data tables without a known user or meaning** (39): `data_008033`, `data_008993`, `data_008E7F`, `data_0096DF`, `data_00C3E9`, `data_00DD31`, `data_00DD60`, `data_00DDCF`, `data_018604`, `data_01D343`, `data_01FAB2`, `data_01FEC0`, `data_01FED0`, `data_01FEE0`, `data_01FEF8`, `data_01FF00`, `data_0294ED`, `data_029C67`, `data_02AB59`, `data_02C6E5`, `data_02C837`, `data_02C8C2`, `data_02C93D`, `data_02CBDE`, `data_02FFCF`, `data_0382D2`, `data_038D5D`, `data_039BB6`, `data_039DF3`, `data_03A008`, `data_0482AC`, `data_04C74F`, `data_09A875`, `data_09B000`, `data_09C6BE`, `data_09CB12`, `data_09EA3C`, `data_09EF25`, `data_09F57B`. Most sit in blocks that phase 5 splits; each gets a name when its block is read.
- **Vector labels**: `emulation_reset_00811B` and `native_nmi_008488`/`native_irq_00898F` come from config.json and the block parts; renamed to `Reset`, `Nmi` and `IrqHandler` in phase 5 (`r5-vector-names.json`).
- **Operands that resolve to the wrong label** (phase 6): `engine_boot.loc_0001F1+N` is RAM $01F8 and up; `engine_boot.Bank00_Init_813E+42` is $7F:8168 (the display script records); `engine_entry_jumps.Bank00_EntryJumps` in bank $02 is $7F:8000 (the script queue); `engine_boot.ClearOamShadow+19` is $7F:81E4; `#$&system_stream_index` in ClearOamShadow is the immediate $F000.
- **Decoding** (phase 5): `map_plot_mode2` ($01:A0E6) was code decoded as bytes: done, it is now `MapPlotPattern` with the tables `map_pattern_column_bits` and `map_pattern_row_nibbles` (`r5-map-plot-decode.json`); the second table part still holds the code of `MapPlotRecord` and `MapPlotPatternRecord`, which the extraction prints as code; `SpellLinePrint` ($00:D854) was decoded with an 8-bit accumulator: done, `jp/overrides.json` offset 22612 has M = 0.
- **Bytes typed `Byte` without a meaning**: the 74 parts of finding 07, unchanged.

## Decisions for User

1. **Two string features in gaia-core. Decided 2026-12-22: yes to both.** The names for sub-commands (`subNames`) already existed in the Brain Lord work. The counted operand (`Type[@N]` in the `types` of a command) was added.
2. **`extracted/` in git. Decided 2026-12-22: removed until the mapping and the documentation are finished.** The files stay on disk.

3. **Fields of heap records.** Most records in bank $02 and $09 (windows, sprite objects, palettes) live in the heap at $7F:8264 and up, so X holds a pointer with no fixed slot address, and `index` has nothing to point at. Options: give each kind a nominal address in a range nobody uses, only for naming; or ask core for an `index` that names a struct instead of an address. Needed before phase 7.

## Open questions

- What do `[FIELD:FA]` and `[FIELD:FB]` (bit 7 of $11AD) change on screen?
- Text stream $385 ends one byte too late: its last bytes read as `[SKIP_IF_CHOSEN]ぽ[04]`. Is it used at all?
- $00:FF88 holds the build stamp. Which screen prints it?
- Are the three objects at $01:EC1E ships? They have their own map and position in $100D to $1022.
- `[BANK03_SCENE1]` ($03:8D07) is used once. Which scene is it? `[SCENE_ENDING]` ($03:8D63) is used 8 times, and the game has 8 heroes.
- What are the steps $E0 to $EF for the party path (table $01:83A6)?
- Which scenes use the 356 map streams?
- Free layout (2026-12-23, core 1.0.14): `npm test` is byte-exact. A rebuild without `pinnedLayout` now completes (two 8-bit branches between blocks fixed by `r6-free-layout.json`, three zero runs at bank ends made `Filler` files by `r6-filler.json`, and a core packer fix for bank $18, which is full to the byte), but the result is not usable yet: the 229 map record blocks and the command pool use `base`, so their offsets count from a fixed origin ($16:8000, $1A:8000, $1C:8000) and they and their targets must keep their place. `pinnedLayout` stays on until core can keep such targets in range of their origin.
- Follow-up (Bryan, 2026-12-23): audit the script changes of this work (`src/blocks-edit.ts`, `src/names-merge.ts` and the other tool scripts) for a merge into the gaia-analysis package.

## How this was checked

The counts come from scripts that read `jp/`, `extracted/` and the data files of rs1-baserom on 2026-12-22. After each step of phases 1 to 3, extract, rebuild (SHA-1 unchanged), names check, notes check and audit passed. Nothing was tested in an emulator; the rebuilt ROM is byte-identical to the one that was boot-tested before. rs1-baserom was only read.
