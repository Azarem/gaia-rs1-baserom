# Bosses

HP, weaknesses and behaviour from [GF], whose numbers come from play and other guides, not from the ROM. `Id` is the index in the ROM's monster name table [ROM]: 0-191 are `monster_names`, 192-255 continue in `bank1c_name_table_2` (see the note below). A second id is a second entry with the same name. An id shows the name exists; it does not prove that the fight uses that entry.

`ID` in the last column means the guide says instant death works.

| Boss | Japanese | Id | HP | Weak | Where | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Siriri Fers | シリリーファズ | 90 | ? | ? | O1 | Resets the count to 0 |
| Ahmad | アフマド | 201 | 40 | - | E1, O2, O5 | Weaker than street robbers |
| Snakeman | スネークマン | 65 | 200 | Wind | E3 | Theodore can nearly do it alone |
| Vampire | ヴァンパイア | 205 | 270 | Light | M1 | Undead; two servants (206), 160 HP each |
| Oannes | オアンネス | 68 | 300 | Wind | M2 | |
| Dowd | ダウド | 232 | 500 | - | M11 | Attacks from behind at the inn |
| Frozen Body | フローズンボディ | 175 | 1900 | Fire | M11 | Undead; about 300 per hit |
| Blue Dragon | ブルードラゴン | 179, 185, 241 | 2750 | - | M5 | Young and adult, same HP in [GF] |
| Farfadet | ファルファデ | 74 | ? | ? | M6 | Not in the guide's boss list |
| Water Dragon | 水竜 | 192, 248 | 10,000 | - | M8 | Not a dragon type; single targets only |
| Adyllis | アディリス | 181, 247 | 11,000 | - | M9 | Poison Mist on everyone |
| Tinyfeather | タイニィフェザー | 193, 249 | 9,500 | - | M9 | Stone Beak, front row only |
| Flame Tyrant | フレイムタイラント | 191, 246 | 10,000 | Wind | M9 | Aquamarine blocks his flame |
| Jewel Beast | ジュエルビースト | 190, 243 | 8,300 | - | L2 | Hits rows 1 and 2; nearly immune to magic |
| Minotaur | ミノタウロス | 188 | 3,000 | - | L3 | ID |
| Red Dragon | レッドドラゴン | 178, 183, 240 | 7,500 | - | L3 | ID |
| Ifrit | イフリート | 95 | 4,000 | Light, Water, Wind | L3 | Undead; Phoenix hits everyone; ID |
| Butcher | ブッチャー | 198 | 1,300 | - | L4 | ID |
| Cyclops | サイクロプス | 187 | 1,700 | - | L4 | Kill the priest first; ID |
| Saruin Priest | サルーインのしんかん | 203, 204 | 800 (red) | - | E6 (green, four), L4 (red) | Black Sphere kills |
| Sphinx | スフィンクス | 119 | 5,800 | anti-air techniques | L4, F1 | Blood Freeze, Mesmerize; ID |
| Gold Dragon | ゴールドドラゴン | 180, 184, 242 | 14,000 | - | L1, F1 | No instant death; sleep works |
| Earth Spirit | つちのせいれい | 35 | 4,500 | Wind | F1 | Petrifies; ID |
| Furfur | フルフル | 83 | 3,600 | anti-air techniques | F1, L5 | Blizzard, over 700 to everyone; save first; ID |
| Nuckelavee | ナックラビー | 174 | 6,000 | Fire, Light | F1 | Undead |
| Alm Amut | アルムアムト | 173 | 5,000 | - | F1 | Dodges almost everything except foils; magic does 1 |
| Giant | 巨人 | 186 | 5,500 | - | F1 | ID |
| Leviathan | リバイアサン | 153 | 5,500 | - | F1 | Optional; ID |
| Quetzalcoatl | ケツアルカトル | 142 | 4,300 | anti-air techniques | F1 | ID |
| Water Spirit | みずのせいれい | 34 | 4,600 | Wind | F1 | Maelstrom, 500-600 to everyone; ID |
| Wind Spirit | かぜのせいれい | 33 | 4,600 | - | F1 | Blizzard; ID |
| Fire Spirit | ひのせいれい | 32 | 4,600 | Water | F1 | ID |
| Death | デス | 197 | 10,000 | Light | F3 | Optional |
| Hate | ヘイト | 194 | 7,500 | Light | L5, F4 | Black Sphere |
| Strife | ストライフ | 195 | 7,500 | Light | F4 | Fire; the Flame Tyrant summon is immune |
| Weil | ワイル | 196 | 7,500 | Light | F4 | Animate only matters if someone is dead |
| Saruin | サルーイン | 254, 255 | 37,000 | - | F4 | Below |

The general advice in [GF] is to spend everything in the first rounds. Fatal Impact (spear, halberd) is its usual instant-death technique.

## Saruin

- He heals fully at the end of each of the **first seven rounds**. Use them to heal and strengthen the party, then attack.
- He can animate a dead member against the party, so keep everyone alive.
- Petrification can work at low odds: Stone Beak from the Tinyfeather summon, the Stone Statue spell, the Earth Sword's Petrify Slash.
- If Hate got the Obsidian Sword (L5), a bug makes Saruin copy the last party member's action each round. If that member defends, he is harmless. For a scripted run to the ending this is by far the simplest fight, but the guide saw it on the patched ROM (Q6).

## Note for the ROM mapping

`bank1c_name_table_2` (640 bytes, currently raw Binary in `chunk_0E2E22`) is the continuation of `monster_names`: 64 slots of 10 bytes, ids 192-255. Decoded with the name-page map on 2026-12-22, slots 192-207 and 232-255 are clean monster names. Slots 208-231 are unused as names and hold pieces of dialogue text instead.
