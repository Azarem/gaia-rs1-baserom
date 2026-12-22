# Party, shops, equipment and spells

Source [GF] unless tagged. The guide's weapon technique tables are not repeated here; read them [in the guide](https://gamefaqs.gamespot.com/snes/588632-romancing-saga/faqs/78029/weapon-techs). Technique names are in the ROM's `item_technique_names` from id 336.

## Party members

| Character | Good at | Row | How to get |
| --- | --- | --- | --- |
| Albert | All-round, left-handed | Front | Main or [pub](systems.md#where-the-eight-can-be-recruited); needed for M3 |
| Jamil | Fastest | Second, spear | Main or pub |
| Gray | Physical | Front | Main or pub |
| Hawk | Physical, tough | Front | Main or pub |
| Aisha | All-round | Any | Main or pub; opens the Galessa Steppes |
| Claudia | All-round | Any | Main or pub; needed for M7 and so M6 |
| Barbara | Magic, bows | Back | Main or pub; brings the Amethyst |
| Sif | Most HP, slow | Front | Main or pub; opens Valhalland |
| Guella-Ha | Tough, slow | Front | With Hawk; Northpoint pub from 144. Needed for E7 |
| Miriam | Magic (knows Hellfire) | Back | With Gray; North Estamir pub |
| Galahad | Tough, slow | Front | With Gray; Altours after 476 |
| Raphael | All-round | Any | Guest in E3; permanent from L3 |
| Herman / Dowd / Sylvan, Brau | - | - | Only with Barbara / Jamil / Claudia |

Guests: Diana and two soldiers (O1), Neidhart (one battle, O5), Theodore (E3, L3), Jean (O6), the red mage (L5).

- The eight and Raphael can be dismissed and found again, and come back stronger. Everyone else is gone for good once dismissed.
- Party members are dismissed through the bartender. After recruiting Galahad in Altours he stops offering this for a while.
- Sylvan and Brau cannot change equipment.

The character template ids are the order of `template_names` [ROM]: 0 Albert, 1 Jamil, 2 Gray, 3 Hawk, 4 Aisha, 5 Claudia, 6 Barbara, 7 Sif, 8 Diana, 9 Galahad, 10 Miriam, 11 Guella-Ha, 12 Herman, 13 Dowd, 14 Sylvan, 15 Brau, 16 Theodore, 17 Neidhart, 18 Shirach (シェリル), 19 Haoran (ハオラーン), 20 Jean, 21 Raphael. The RAM map confirms 0 and 8 against `$7E:000A`; the rest is read from the table order.

## Shops by town

Weapon shops, with prices in gold.

| Town | Weapons | Magic |
| --- | --- | --- |
| Altours | Steel Sword 490, Ice Sword 30000 (until 476), Battle Axe 1330, Flail 220, Rapier 90, Estoc 220 | - |
| Aurefont | Axe 490 | - |
| Bruelle | Garal Sword 3590, Garal Axe 9690, Garal Flail 1600, Garal Spear 4300 | - |
| Crystal City | Vernie Sword 9600, Halberd 590, Vernie Rapier 1600, Vernie Bow 5170, Punch 90, Kick 1000 | Water, Spirit |
| Eugenstadt | Mace 90, Spear 210, Punch, Kick | Mirage |
| Godongo | Great Bow 700, Punch, Kick | Mirage |
| Jelton | Mace 90, Spear 210, Punch, Kick | Fire |
| Loban | Iron Sword 180 | Water |
| Melvir | Steel Sword 490, Greatsword 1330, Battle Axe 1330, Estoc 220, Great Bow 700 | Light (until L4), Mirage |
| Mirsaburg | Bastard Sword 490, Flail 220, Punch, Kick | Sorcery |
| North Estamir | Garal Sword 3590, Vernie Sword 9600, Garal Axe 9690, Vernie Rapier 1600, Punch, Kick | Sorcery |
| Northpoint | Bastard Sword 490 | Wind |
| Oapu | - | Sorcery |
| Pirate Coast | Estoc 220, Vernie Rapier 1600 | - |
| South Estamir | Greatsword 1330, Garal Spear 4300. Also Cure Petrify 100 | Fire, Wind |
| Tarlan village | Bow 260, Punch, Kick | Earth (only in O5) |
| Tarmitta | Bow 260, Great Bow 700, Vernie Bow 5170 | Water |
| Uro | Spear 210, Halberd 590, Garal Spear 4300, Rapier 90 | Sorcery |
| Valhalland | Iron Sword 180 | Fire |
| Weiserheim | - | Fire, Water, Wind, Earth (from Flammar) |
| Weston | Bastard Sword 490, Garal Flail 1600 | - |

### Giants' Village

Zircon Axe, Amber Jack, Ice Sword and Mardas Shield 30,000 each; Mage Staff, Raincloud Armlet, Squall Shoes and Fire God Halo 10,000 each. It teaches every school except Dark and Evil, including the top spell of each.

## Weapons by attack

| Type | Ladder (attack) |
| --- | --- |
| Sword | Iron 7, Steel 8, Garal 10, Lefthand 15 |
| Greatsword (no shield) | Bastard 8, Greatsword 9, Vernie 11, Ice 16 |
| Axe (needs strength) | Axe 8, Battle 9, Garal 11, Zircon 16 |
| Mace (ignores some defence) | Mace 6, Flail 7, Garal Flail 9, Amber Jack 14 |
| Spear (works from row 2) | Spear 7, Halberd 8, Garal 10, Yucomb's 15 |
| Foil (never misses) | Rapier 6, Estoc 7, Vernie 9, Earth Sword 14 |
| Bow (any row, damage from skill level only) | Bow 6, Great 7, Vernie 9, Eres' 13 |
| Martial | Punch 5, Kick 7 |

Techniques unlock at skill levels 3, 6, 10 and 15.

## Accessories that matter for the route

| Item | Effect |
| --- | --- |
| Aquamarine | Immune to fire and instant death |
| Ruby | Immune to water and instant death |
| Topaz | Immune to wind and instant death |
| Opal | Immune to earth and instant death |
| Moonstone | Immune to most illusion effects (charm) |
| Amethyst | Resists illusion and instant death |
| Fire God Halo | Resists fire and water |
| Coral Ring | Immune to instant death |
| Expensive Ring | Heals each round |
| Squall Shoes | Agility +10 |
| Cursed Shoes | Weak to everything |

Obtainable Destiny Stones are the six above plus the Obsidian Sword. The Diamond, Emerald and Black Diamond cannot be had in this version, although their names are in the item table.

## Useful spells

| Spell | School | Price | Use in a scripted run |
| --- | --- | --- | --- |
| Healing Water | Water | 150 | Cheapest healing |
| Purifying Water | Water | 250 | Cures ailments. Do not cast on a panicked member (glitch) |
| Starfire, Hellfire, Energy Bolt | Light, Fire, Sorcery | 150 | Early damage against high defence |
| Ice Javelin | Wind | 150 | Can kill outright |
| Way of Strength | Spirit | 150 | Up to +55 strength per battle |
| Way of Virtue | Spirit | 600 | Hits all undead |
| Simulacrum | Wind | 9900 | Survive one death; for Saruin |

## Items

Balm 30, Quality Balm 250, Ultimate Balm 2000, Tonic 3000 (full HP, one member), Magical Shelter 5000 (everything, everyone, outside battle), Cure Petrify 100 (outside battle), Panacea 500, essences 500 each (20 MP of one school). Many items hold three uses.
