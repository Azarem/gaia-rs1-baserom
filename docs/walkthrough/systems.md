# Systems that gate the route

Source [GF] unless tagged. See [README](README.md) for the tags.

## Battle count

Time in this game is the number of battles entered.

- Entering a battle adds 1, whether it is won or fled.
- Enemies grow stronger as it rises. Bosses mostly do not.
- The world does not change the moment the count passes a breakpoint. It changes at the next **check event**, which applies the highest breakpoint at or below the count.
- Above 9,999 the game reportedly cannot be finished, and above about 32,000 it freezes.

**RAM lead:** `event_rank` `$7E:1125` (16-bit) is read when certain maps load and changes world state [RAM]. That behaviour fits the battle count, but nobody has shown they are the same value. The starting counts below give a cheap test (question Q1).

### Starting count

| Albert | Jamil | Gray | Hawk | Aisha | Claudia | Barbara | Sif |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 80 | 48 | 32 | 64 | 64 | 64 | 0 |

Beating the Siriri Fers in Albert's opening sets the count back to 0.

### Check events the guide lists

It says the list is incomplete and that most scenario endings probably count.

- **Travel:** leaving Isthmus by the south exit; entering Northpoint from the world map; boarding a ship at Mirsaburg.
- **Openings:** Aisha being kidnapped; Jean (ジャン; [GF] mostly calls him Gian) leaving after Claudia's rescue; getting the Knights Dominion map from the elder (Albert, Sif); returning to Melvir (Gray).
- **Items and quests:** leaving Crystal Lake with the Aquamarine; taking the Holy Chalice; praying to Nisa at the underground altar; accepting the Flame Tyrant's Ice Sword request; curing the Emperor.
- **Melvir:** destroying the underground temple; finishing the invasion.
- **Bosses:** Frozen Body, Gold Dragon, Butcher, Cyclops with the Saruin Priest, Water Dragon, Adyllis, Tinyfeather, Flame Tyrant.

### Scenario windows

| Count | Change |
| --- | --- |
| 80 | Aurefont Invasion closes |
| 96 | Hidden Saruin Temple opens |
| 112 | The Harem closes |
| 144 | Guella-Ha appears in Northpoint |
| 160 | Hidden Saruin Temple closes |
| 176 | Constance Kidnapped opens; Knights of Mirsaburg closes |
| 240 | Emperor's Sickness, Eule's Time Has Come and Water Dragon Sacrifice open |
| 400 | Isle of Evil opens |
| 476 | Galahad appears in Altours and buys the Ice Sword; Jelton invasion begins |
| 624 | Assassins' Guild opens |
| 800 | Melvir invasion and Theodore's Madness open |
| 880 | Semi-final routes and the Frozen Castle open |
| 960 | Last dungeon opens even without a semi-final |

The Missing Child also closes early, but the guide gives no number.

### Where the eight can be recruited

A main character who is not yours waits in the pub of the listed town (Albert and Sif also have the shipwreck and snowfield at 32). `-` means the table gives no entry; `x` means unavailable. Abbreviations: CC Crystal City, SE South Estamir, NE North Estamir, Br Bruelle, Lo Loban.

| Count | Albert | Jamil | Gray | Hawk | Aisha | Claudia | Barbara | Sif |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 32 | Shipwreck | - | - | - | - | - | - | Snowfield |
| 80 | - | - | - | - | CC | - | - | - |
| 96 | - | SE | - | - | SE | - | SE | - |
| 112 | CC | CC | - | - | CC | - | CC | CC |
| 144 | - | Uro | Lo | NE | Uro | Lo | Uro | - |
| 160 | - | NE | - | - | NE | - | NE | - |
| 176 | Lo | Uro | Lo | Uro | Uro | Lo | Uro | Lo |
| 240 | Br | SE | Br | SE | SE | Br | SE | Br |
| 336 | NE | - | NE | - | - | NE | - | NE |
| 400 | CC | CC | CC | CC | CC | CC | CC | CC |

From 416 on they move in two groups:

| Count | Albert, Gray, Aisha, Barbara | Jamil, Hawk, Claudia, Sif |
| --- | --- | --- |
| 416 | - | Br |
| 432 | - | SE |
| 448 | - | Br |
| 476 | x | - |
| 560 | - | Br |
| 576 | CC | - |
| 592 | Br | SE |
| 608 | SE | CC |
| 624 | CC | SE |
| 720 | Uro | - |
| 800 | CC | Br |
| 816 | x | - |
| 880 | CC | Uro |

At 960: Albert CC, Jamil SE, Gray Br, Hawk NE, Aisha NE, Claudia Br, Barbara SE, Sif CC. At 1040: everyone CC.

## Good and evil points

Both run from 0 to 15 and are never shown. They pick the semi-final route when the minstrel is asked about Saruin (count 880 or more).

| Evil | Charity | Route |
| --- | --- | --- |
| 10 or more | any | Underworld |
| 9 or less | 5 or more | Trial of Light |
| 9 or less | 4 or less | Old Castle and Giants' Village |

**Charity +1 each:** spare Ahmad (Harem); fight alongside Theodore and Raphael (Knights of Mirsaburg); free the Gecklings; rescue Constance; rescue the Water Dragon's sacrifice; the settlers' village kidnapping (the Missing Child); beat the Sphinx (Melvir invasion); rescue Jean; Albert: let Diana escape; Jamil: give Farah the Pretty Bracelet.

**Evil:** kill Galahad for the Ice Sword (+15, and reportedly charity -3); sacrifice a party member to Death (+15, perhaps charity -1); Hawk: kill merchants (+1); keep the Aurefont gold (+1).

**Undo:** asking Death to revive Galahad gives evil -6 and charity +1.

All three routes can be opened in one run: (a) reach 5-6 charity, open the Trial, kill Galahad, open the Underworld, have Death revive him, then open the Old Castle; or (b) stay at 3-4 charity, open the Old Castle, finish one more charity scenario, open the Trial, then kill Galahad or beat the Flame Tyrant.

**RAM lead:** the runbook mentions an unverified report that `$7E:10F8` holds good deeds. A 0-15 range fits a nibble (question Q2).

## Opening the world map

A place appears on the map after one of these:

- **Recruiting** a character who knows it. Aisha usually opens the Galessa Steppes; Sif opens Valhalland.
- **Being sent there** by a quest (Crystal Lake, Mt. Scurve).
- **Hearing about it** from a townsperson. A woman in Mirsaburg opens Eugenstadt; people in Weston and the other settlements open the Frontier.

Ships link North Estamir, Yeoville, Bruelle and Mirsaburg, so one of those ports gives all four. Fares are per person.

Every one of these is a bit in `$7E:109D`-`$7E:10A8` [RAM]; [names.md](names.md) has the table. A script can check the bit instead of looking at the map screen.

## Other rules that affect scripts

- Inns are free and unlimited.
- Saving works almost anywhere.
- Gold caps at 9,999. Selling an item that would pass the cap gives a jewel (worth 10,000) and the change.
- A dead party member cannot be revived during a battle.
- Running past enemies often gets the party hit from the side, which breaks the formation.
- Three or four members make battles shorter and fares cheaper early on.
- **Falcon Slash cancel:** pick Falcon Slash and a target, press B, then pick another action; that character still acts first.
