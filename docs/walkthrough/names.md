# Names, map words and unlock bits

The guide uses the English patch's names. The ROM is Japanese. Tables here come from this package's data [ROM] and the RAM map [RAM]; the English column pairs them with the names in [GF] through the rs1-baserom unlock tables.

## Places on the region maps

`Address` and `Bit` say when the place is open. `Map word` is the last field of the place's `town-block` record in `world_map_tables`. For Crystal City it is `$0C7F`, which the rs1 runbook confirmed as the word the game dispatches when the place is picked. It is **not** always the value later seen in `$7E:1009`: the party stood in Crystal City with `$0612` there.

| Region | Place | Japanese | Address | Bit | Map word |
| --- | --- | --- | --- | --- | --- |
| Frontier | Jewel Beast | ジュエルビースト | `$7E:109F` | `10` | `$0187` |
| Frontier | Cave (E2) | どうくつ | `$7E:109F` | `20` | `$00D9` |
| Frontier | Dungeon (E8) | ダンジョン | `$7E:109F` | `40` | `$015B` |
| Frontier | Village (East) | ムラ | `$7E:109F` | `80` | `$072B` |
| Frontier | Village (North) | ムラ | `$7E:109F` | `01` | `$072A` |
| Frontier | Weston | ウエストエンド | `$7E:109F` | `02` | `$0762` |
| Frontier | Vampire | バンパイア | `$7E:109F` | `04` | `$0180` |
| Frontier | New Road | ニューロード | `$7E:109F` | `08` | `$072C` |
| Kjaraht | To Frontier | フロンティアヘ | `$7E:10A0` | `10` | `$0763` |
| Kjaraht | Estamir (South) | エスタミル | `$7E:10A0` | `20` | `$03B7` |
| Kjaraht | Doradol (broken) | ドラドール | `$7E:10A0` | `40` | `$0680` |
| Kjaraht | Copper Pass | コパー峠 | `$7E:10A0` | `80` | `$069A` |
| Kjaraht | Tarmitta | タルミッタ | `$7E:10A0` | `01` | `$0674` |
| Kjaraht | Assassins' Guild | アサシンギルド | `$7E:10A0` | `02` | `$016D` |
| Kjaraht | Lake Malar | マラル湖 | `$7E:10A0` | `04` | `$0395` |
| Knights Dominion | Copper Pass (dead end) | コパー峠 | `$7E:10A1` | `10` | `$069B` |
| Knights Dominion | Mirsaburg | ミルザブール | `$7E:10A1` | `20` | `$0576` |
| Knights Dominion | Monsters (E3) | モンスター | `$7E:10A1` | `40` | `$0C79` |
| Knights Dominion | Weiserheim | バイゼルハイム | `$7E:10A1` | `80` | `$058D` |
| Knights Dominion | Constance (M2) | コンスタンツ | `$7E:10A1` | `01` | `$0C7A` |
| Knights Dominion | Eugenstadt | オイゲンシュタット | `$7E:10A1` | `02` | `$0583` |
| Knights Dominion | Theodore (L3) | テオドール | `$7E:10A1` | `04` | `$0C7B` |
| Knights Dominion | To Valhalland | バルハラントヘ | `$7E:10A1` | `08` | `$07A3` |
| Northpoint | Northpoint | ノースポイント | `$7E:10A2` | `10` | `$024F` |
| Northpoint | Kaklim Desert (North) | カクラムさばく | `$7E:10A2` | `20` | `$06C0` |
| Northpoint | To Rosalia | ローザリアヘ | `$7E:10A2` | `40` | `$0D0E` |
| North Rosalia | To Northpoint | ノースポイントヘ | `$7E:10A2` | `01` | `$0D2D` |
| North Rosalia | Kaklim Desert (South) | カクラムさばく | `$7E:10A2` | `02` | `$06BD` |
| North Rosalia | Old Castle | オールドキャッスル | `$7E:10A2` | `04` | `$0C78` |
| North Rosalia | Uro | ウロ | `$7E:10A2` | `08` | `$06C2` |
| North Rosalia | Galessa Steppes (North) | ガレサステップ | `$7E:10A3` | `10` | `$069D` |
| South Rosalia | Galessa Steppes (South) | ガレサステップ | `$7E:10A3` | `01` | `$069C` |
| South Rosalia | Mt. Scurve | スカーブ山 | `$7E:10A3` | `02` | `$0C7D` |
| South Rosalia | Crystal City | クリスタルシティ | `$7E:10A3` | `04` | `$0C7F` |
| South Rosalia | Crystal Lake | クリスタルレイク | `$7E:10A3` | `08` | `$062C` |
| South Rosalia | Altours | アルツール | `$7E:10A4` | `10` | `$0630` |
| South Rosalia | Isthmus | イスマス | `$7E:10A4` | `20` | `$036C` |
| South Rosalia | Yeoville | オービル | `$7E:10A4` | `40` | `$0635` |
| South Rosalia | Estamir (North) | エスタミル | `$7E:10A4` | `80` | `$0644` |
| East Bafal | Melvir | メルビル | `$7E:10A4` | `01` | `$032C` |
| East Bafal | To Loban | ローバーンヘ | `$7E:10A4` | `02` | `$0D11` |
| East Bafal | Mazewood | まよいのもり | `$7E:10A4` | `04` | `$032F` |
| East Bafal | Aurefont | ゴールドマイン | `$7E:10A4` | `08` | `$0C7C` |
| East Bafal | Bayre Plateau (East) | ベイル高原 | `$7E:10A5` | `10` | `$0569` |
| West Bafal | To Isthmus | イスマスヘ | `$7E:10A5` | `01` | `$036A` |
| West Bafal | To Melvir | メルビルヘ | `$7E:10A5` | `02` | `$0D10` |
| West Bafal | Loban | ローバーン | `$7E:10A5` | `04` | `$052A` |
| West Bafal | Bayre Plateau (West) | ベイル高原 | `$7E:10A5` | `08` | `$0568` |
| West Bafal | Bruelle | ブルエーレ | `$7E:10A6` | `10` | `$053C` |
| West Bafal | Iron Rock (broken) | アイアンロック | `$7E:10A6` | `20` | `$0277` |
| Coral Sea | Walon Isle | アロンとう | `$7E:10A6` | `01` | `$0D33` |
| Coral Sea | Pirate Coast | パイレーツコースト | `$7E:10A6` | `02` | `$02D4` |
| Coral Sea | Coral Sea | サンゴ海 | `$7E:10A6` | `04` | `$0700` |
| Coral Sea | Mask Isle | マスクとう | `$7E:10A6` | `08` | `$02D7` |
| Coral Sea | Kant Isle (broken) | カントとう | `$7E:10A7` | `10` | `$0704` |
| Coral Sea | To Melvir | メルビル | `$7E:10A7` | `20` | `$0500` |
| Coral Sea | To Ligau Isle | リガウとう | `$7E:10A7` | `40` | `$0D04` |
| Walon Isle | Godongo | ゴドンゴ | `$7E:10A7` | `01` | `$02F5` |
| Walon Isle | Jungle | ジャングル | `$7E:10A7` | `02` | `$05CC` |
| Walon Isle | Oapu | ウェイプ | `$7E:10A7` | `04` | `$02F3` |
| Walon Isle | To Coral Sea | サンゴ海 | `$7E:10A7` | `08` | `$0D02` |
| Ligau Isle | To Coral Sea | サンゴ海 | `$7E:10A8` | `10` | `$0D52` |
| Ligau Isle | Jelton | ジェルトン | `$7E:10A8` | `20` | `$076E` |
| Ligau Isle | Mt. Tomae | トマエ火山 | `$7E:10A8` | `40` | `$0C7E` |
| Ligau Isle | Plains (E4) | 草原 | `$7E:10A8` | `80` | `$0781` |

"To ..." entries are exits to the neighbouring region. Region bits are in `$7E:109D` (01 East Bafal, 02 West Bafal, 04 Coral Sea, 08 Walon Isle, 10 Ligau Isle) and `$7E:109E` (01 Frontier, 02 Kjaraht, 08 Knights Dominion, 10 Valhalland, 20 Northpoint, 40 North Rosalia, 80 South Rosalia).

Names that do not look alike: Weston is ウエストエンド ("West End"), Aurefont is ゴールドマイン ("Gold Mine").

## Area label ids (`$7E:11A3`)

The name the save screen prints, an index into `area_names` [ROM]. The runbook checked `29`, `2B` and `2E` live; the English names of the others are matched by meaning here.

`00` Melvir, `01` Mazewood, `02` Aurefont, `03` Loban, `04` Bayre Plateau, `05` Bruelle, `06` Iron Rock, `07` Pirate Coast, `08` Coral Sea, `09` Mask Isle, `0A` Kant Isle, `0B` Godongo, `0C` Jungle, `0D` Oapu, `0E` Jelton, `0F` Mt. Tomae, `10` Plains, `11` Jewel Beast, `12` Cave, `13` Dungeon, `14` Village (East), `15` Village (North), `16` Weston, `17` Vampire, `18` New Road, `19` South Estamir, `1A` Copper Pass, `1B` Tarmitta, `1C` Assassins' Guild, `1D` Lake Malar, `1E` Mirsaburg, `1F` Monsters, `20` Weiserheim, `21` Constance, `22` Eugenstadt, `23` Theodore, `24` Valhalland, `25` Northpoint, `26` Kaklim Desert, `27` Old Castle, `28` Uro, `29` Galessa Steppes, `2A` Mt. Scurve, `2B` Crystal City, `2C` Crystal Lake, `2D` Altours, `2E` Isthmus, `2F` Yeoville, `30` Great Pit, `31` Isle of Evil, `32` Water Dragon's temple, `33` Underworld, `34` Giants' Village, `35` Under the desert, `36` Twinmoon Temple, `37` Silver's cave, `38` Dinosaur nest, `39` Geckling village, `3A` Tarlan village, `3B` Melvir sewers, `3C` Estamir sewers, `3D` Harem (セケトきゅうでん), `3E` Gato's village, `3F` Frozen Castle, `40` West cave, `41` South cave, `42` East cave, `43` Treasure hole, `44` North Estamir, `4D` Merchant ship, `4E` Last dungeon, `4F` Final trial.

Useful ones for dungeon checkpoints are `30`-`43`, which have no place on the region map.

## People

| Guide | Japanese | Guide | Japanese |
| --- | --- | --- | --- |
| Albert | アルベルト | Guella-Ha | ゲラハ |
| Jamil | ジャミル | Miriam | ミリアム |
| Gray, Grey | グレイ | Galahad | ガラハド |
| Hawk | ホーク | Raphael | ラファエル |
| Aisha | アイシャ | Herman | エルマン |
| Claudia | クローディア | Dowd | ダウド |
| Barbara | バーバラ | Sylvan / Brau | シルベン / ブラウ |
| Sif | シフ | Theodore | テオドール |
| Diana | ディアナ | Neidhart | ナイトハルト |
| Jean, Gian | ジャン | Constance | コンスタンツ |
| Ahmad, Ahmed | アフマド | Flammar | フラーマ |
| Heinrich | ハインリヒ | Butcher | ブッチャー |
| Elore | エロール | Saruin | サルーイン |

## Route items

Ids index `item_technique_names` [ROM]; the runbook says inventory slots use the same ids. Decimal.

| Item | Japanese | Id | Item | Japanese | Id |
| --- | --- | --- | --- | --- | --- |
| Ruby | ルビー | 224 | Ancient Scroll | こもんじょ | 237 |
| Aquamarine | アクアマリン | 225 | Amulet of Amut | アムトのシンボル | 235 |
| Topaz | トパーズ | 226 | Amulet of Eres | エリスのシンボル | 236 |
| Opal | オパール | 227 | Castle key (L3) | 騎士団のカギ | 239 |
| Moonstone | ムーンストーン | 230 | Pretty Bracelet | きれいな腕輪 | 234 |
| Amethyst | アメジスト | 233 | Holy Chalice | せいはい | 36 |
| Obsidian Sword | オブシダンソード | 38 | Egg | たまご | 89 |
| Earth Sword | 大地の剣 | 3 | Ice Sword | アイスソード | 15 |
| Lefthand Sword | レフトハンドソード | 7 | Raincloud Armlet | あまぐもの腕輪 | 88 |
| Yucomb's Spear | ウコムのほこ | 19 | Squall Shoes | はやてのくつ | 167 |
| Eres' Bow | エリスの弓 | 23 | Fire God Halo | 火神防御輪 | 150 |
| Death's Sword | 死の剣 | 40 | Expensive Ring | たかい指輪 | 148 |
| Balm | きずぐすり | 64 | Flickering Fire | 火のゆらめき | 114 |
| Cure Petrify | せきかをとく | 77 | Flowing Water | 水のながれ | 115 |
| Tonic | リフレッシュドリンク | 84 | Warming Earth | 土のぬくもり | 116 |
| Magical Shelter | マジカルシェルター | 85 | Whispering Wind | 風のささやき | 117 |

Boss names and ids are in [bosses.md](bosses.md).
