# Romancing SaGa walkthrough (notes for scripted play)

Super Famicom *Romancing SaGa* (Square, 1992), Japanese v1.1, the ROM this package maps. The game is open: eight starting characters, about thirty scenarios, and a hidden battle count that opens and closes them.

This suite exists so that Mesen2 can be driven through the game by scripted MCP sequences. It gives the route, the menu choices, the windows and the values to watch. It is written in our own words and is not a copy of the source guide; read the guide itself for its screenshots, its longer boss advice and its weapon technique tables.

**Nothing here has been played in Mesen2 yet.** Route facts are claims to check, not ground truth.

## Sources

| Tag | Source | Used for |
| --- | --- | --- |
| [GF] | Fox73, *Romancing SaGa Guide and Walkthrough (SNES)*, v1.2.1, 2022-02-20, [GameFAQs 78029](https://gamefaqs.gamespot.com/snes/588632-romancing-saga/faqs/78029). Read in full on 2026-12-22 (all 13 content pages; the pictures were not copied). | Everything not tagged otherwise |
| [RAM] | [`docs/ram/ram-map.md`](../ram/ram-map.md) and the rs1-baserom runbook it comes from | Addresses to watch, unlock bits |
| [ROM] | This package's `extracted/system` (`world_map_tables` and the name table blocks such as `monster_name_table`) | Japanese names, name-table ids, map words |

[GF] credits other people for parts of what it says: SchlossRitter (party size advice, armour data), Topazlight (scroll, Aquamarine and Galahad details), AlyceAmbrosia (chalice counter), TheSpelunker (Flame Tyrant summon against Strife), Vault_Zero (petrifying Saruin), alcahest_g (WonderSwan Color content). Its battle-count table comes from a Japanese wiki, and it says it could not fully verify it.

## Read this before scripting

1. **The guide plays the English fan patch; our ROM is Japanese.** It warns that the patch fixes some bugs, so behaviour can differ. On screen everything is Japanese. [names.md](names.md) maps the names.
2. **Menu choices are given by position** ("option 2") only where the guide gives one. Otherwise the meaning is given and the position has to be read off the screen once.
3. **Directions are relative** ("north-west path"). The guide gives no coordinates. Record `$7E:100B`/`$7E:100C` and `$7E:1009` at each checkpoint as they are reached, and add them here.
4. **Enemies are visible on the map** and touching one starts a battle. There are no random encounters. They move, so a fixed input list drifts: re-check state after every battle.

## Files

| File | Contents |
| --- | --- |
| [scripting.md](scripting.md) | How to drive Mesen2 for this game: inputs, values to watch, checkpoints, and the proposed code/data log runs |
| [systems.md](systems.md) | Battle count, scenario windows, recruit positions, good and evil points, unlocking places |
| [01-openings.md](01-openings.md) | The eight character openings |
| [02-early-scenarios.md](02-early-scenarios.md) | Scenarios available from the start or that close early |
| [03-mid-scenarios.md](03-mid-scenarios.md) | Destiny Stone and dragon quests, and the count 176-624 scenarios |
| [04-late-scenarios.md](04-late-scenarios.md) | Count 800 and later, before the endgame |
| [05-endgame.md](05-endgame.md) | The three semi-final routes and the last dungeon |
| [bosses.md](bosses.md) | Boss table with HP, weaknesses and name-table ids |
| [party-and-shops.md](party-and-shops.md) | Characters, shops, equipment, spells, items |
| [names.md](names.md) | English to Japanese names, map words and unlock bits |
| [open-questions.md](open-questions.md) | Contradictions, gaps and things to check in Mesen2 |

## Reading a scenario entry

Each scenario has an id (`E1`, `M3`, ...) for use in checkpoint names, then:

- **Window**: battle count range, where known.
- **Needs**: party members, items or earlier scenarios.
- **Route**: numbered steps. `Fight:` marks a fixed battle.
- **Gains**: rewards, charity or evil points, places opened.
- **Chests**: gold is written as `120g`. Gold is capped at 9,999, so late chests rarely matter.
