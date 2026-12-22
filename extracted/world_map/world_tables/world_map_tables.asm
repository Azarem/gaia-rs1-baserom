?BANK 19

---------------------------------------------

; 16 x { word pointer, byte, byte }, one per world-map region (map_number $1681): the pointer is the region's map stream in bank $19, a file of type WorldMap (compression PlaneRLE, gaia-core; decoder code_000CB4). Regions $05-$07 and $0A point at region $04's map and have no map of their own.

world_map_regions [
  world-map-region < &world_map_melvir, #04, #02 >   ;00
  world-map-region < &world_map_loban, #01, #07 >   ;01
  world-map-region < &world_map_coral_sea, #13, #0A >   ;02
  world-map-region < &world_map_godongo, #12, #02 >   ;03
  world-map-region < &world_map_jelton, #04, #11 >   ;04
  world-map-region < &world_map_jelton, #00, #00 >   ;05
  world-map-region < &world_map_jelton, #00, #00 >   ;06
  world-map-region < &world_map_jelton, #00, #00 >   ;07
  world-map-region < &world_map_weston, #02, #02 >   ;08
  world-map-region < &world_map_estamir, #01, #06 >   ;09
  world-map-region < &world_map_jelton, #00, #00 >   ;0A
  world-map-region < &world_map_mirsaburg, #01, #06 >   ;0B
  world-map-region < &world_map_region_0c, #12, #02 >   ;0C
  world-map-region < &world_map_northpoint, #01, #01 >   ;0D
  world-map-region < &world_map_old_castle, #01, #03 >   ;0E
  world-map-region < &world_map_crystal_city, #05, #0A >   ;0F
]
---------------------------------------------

; Map-overlay text pool: 16 map pointers at 0xC8040, 65 16-byte town blocks at 0xC80D0-0xC85DF, and the 42 five-byte country/town-symbol records at 0xC8060. The families interleave, so one region covers them; codec rs1-town.
; rs1-baserom region `town_blocks` (text, mapped): 0xC8040..0xC85E0.

town_blocks [
  &town_blocks_map00   ;00
  &town_blocks_map01   ;01
  &town_blocks_map02   ;02
  &town_blocks_map03   ;03
  &town_blocks_map04   ;04
  &town_blocks_map05   ;05
  &town_blocks_map06   ;06
  &town_blocks_map07   ;07
  &town_blocks_map08   ;08
  &town_blocks_map09   ;09
  &town_blocks_map0A   ;0A
  &town_blocks_map0B   ;0B
  &town_blocks_map0C   ;0C
  &town_blocks_map0D   ;0D
  &town_blocks_map0E   ;0E
  &town_blocks_map0F   ;0F
]
---------------------------------------------

country_symbol_pointers [
  &country_symbols_map00   ;00
  &country_symbols_map01   ;01
  &country_symbols_map02   ;02
  &country_symbols_map03   ;03
  &country_symbols_map04   ;04
  &country_symbols_map05   ;05
  &country_symbols_map06   ;06
  &country_symbols_map07   ;07
  &country_symbols_map08   ;08
  &country_symbols_map09   ;09
  &country_symbols_map0A   ;0A
  &country_symbols_map0B   ;0B
  &country_symbols_map0C   ;0C
  &country_symbols_map0D   ;0D
  &country_symbols_map0E   ;0E
  &country_symbols_map0F   ;0F
]
---------------------------------------------

world_map_zero_fill [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
  #00   ;31
  #00   ;32
  #00   ;33
  #00   ;34
  #00   ;35
  #00   ;36
  #00   ;37
  #00   ;38
  #00   ;39
  #00   ;3A
  #00   ;3B
  #00   ;3C
  #00   ;3D
  #00   ;3E
  #00   ;3F
  #00   ;40
  #00   ;41
  #00   ;42
  #00   ;43
  #00   ;44
  #00   ;45
  #00   ;46
  #00   ;47
  #00   ;48
  #00   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #00   ;4D
  #00   ;4E
  #00   ;4F
]
---------------------------------------------

town_blocks_map08 [
  town-block < #04, #01, #0F, #02, ~ジュエルビースト~(10), #87, #01 >   ;00
  town-block < #04, #02, #03, #0B, ~どうくつ~(10), #D9, #00 >   ;01
  town-block < #04, #04, #10, #0D, ~ダンジョン~(10), #5B, #01 >   ;02
  town-block < #04, #08, #0E, #0E, ~ムラ~(10), #2B, #07 >   ;03
  town-block < #05, #01, #06, #0F, ~ムラ~(10), #2A, #07 >   ;04
  town-block < #05, #02, #06, #14, ~ウエストエンド~(10), #62, #07 >   ;05
  town-block < #05, #04, #0F, #14, ~バンパイア~(10), #80, #01 >   ;06
  town-block < #05, #08, #08, #16, ~ニューロード~(10), #2C, #07 >   ;07
]
---------------------------------------------

country_symbols_map08 [
  country-symbol < #05, #02, #06, #15, #7D >   ;00
  country-symbol < #05, #01, #05, #0F, #7D >   ;01
  country-symbol < #04, #08, #0D, #0E, #7D >   ;02
  country-symbol < #04, #02, #06, #0C, #7E >   ;03
  country-symbol < #04, #04, #10, #0E, #7E >   ;04
  country-symbol < #05, #04, #11, #15, #7E >   ;05
  country-symbol < #04, #01, #16, #03, #7E >   ;06
  country-symbol < #FE, #08, #07, #0C, #36 >   ;07
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields".

town_blocks_map09 [
  town-block < #06, #01, #00, #00, ~フロンティアヘ~(10), #63, #07 >   ;00
  town-block < #06, #02, #12, #00, ~エスタミル~(10), #B7, #03 >   ;01
  town-block < #06, #04, #03, #03, ~ドラドール~(10), #80, #06 >   ;02
  town-block < #06, #08, #13, #0B, ~コパー峠~(10), #9A, #06 >   ;03
  town-block < #07, #01, #0A, #0D, ~タルミッタ~(10), #74, #06 >   ;04
  town-block < #07, #02, #02, #0F, ~アサシンギルド~(10), #6D, #01 >   ;05
  town-block < #07, #04, #0C, #13, ~マラル湖~(10), #95, #03 >   ;06
]
---------------------------------------------

country_symbols_map09 [
  country-symbol < #07, #01, #0A, #0C, #7D >   ;00
  country-symbol < #06, #04, #03, #04, #7D >   ;01
  country-symbol < #07, #02, #01, #0F, #7E >   ;02
  country-symbol < #06, #02, #17, #00, #7D >   ;03
  country-symbol < #FE, #07, #08, #08, #12 >   ;04
]
---------------------------------------------

town_blocks_map0A [
]
---------------------------------------------

country_symbols_map0A [
]
---------------------------------------------

town_blocks_map0B [
  town-block < #08, #01, #06, #03, ~コパー峠~(10), #9B, #06 >   ;00
  town-block < #08, #02, #0C, #05, ~ミルザブール~(10), #76, #05 >   ;01
  town-block < #08, #04, #0A, #07, ~モンスター~(10), #79, #0C >   ;02
  town-block < #08, #08, #0B, #0A, ~バイゼルハイム~(10), #8D, #05 >   ;03
  town-block < #09, #01, #09, #0F, ~コンスタンツ~(10), #7A, #0C >   ;04
  town-block < #09, #02, #0B, #13, ~オイゲンシュタット~(10), #83, #05 >   ;05
  town-block < #09, #04, #08, #16, ~テオドール~(10), #7B, #0C >   ;06
  town-block < #09, #08, #0D, #17, ~バルハラントヘ~(10), #A3, #07 >   ;07
]
---------------------------------------------

country_symbols_map0B [
  country-symbol < #08, #02, #0C, #04, #7D >   ;00
  country-symbol < #09, #02, #0E, #12, #7D >   ;01
  country-symbol < #08, #08, #0A, #0A, #7D >   ;02
  country-symbol < #08, #04, #09, #07, #7E >   ;03
  country-symbol < #09, #01, #08, #0F, #7E >   ;04
  country-symbol < #09, #04, #07, #16, #7E >   ;05
  country-symbol < #FE, #07, #09, #0C, #46 >   ;06
]
---------------------------------------------

town_blocks_map0C [
]
---------------------------------------------

country_symbols_map0C [
  country-symbol < #FE, #09, #08, #0D, #00 >
]
---------------------------------------------

town_blocks_map0D [
  town-block < #0A, #01, #0D, #07, ~ノースポイント~(10), #4F, #02 >   ;00
  town-block < #0A, #02, #03, #0F, ~カクラムさばく~(10), #C0, #06 >   ;01
  town-block < #0A, #04, #0A, #17, ~ローザリアヘ~(10), #0E, #0D >   ;02
]
---------------------------------------------

country_symbols_map0D [
  country-symbol < #0A, #01, #11, #08, #7D >
]
---------------------------------------------

town_blocks_map0E [
  town-block < #0B, #01, #0E, #01, ~ノースポイントヘ~(10), #2D, #0D >   ;00
  town-block < #0B, #02, #06, #05, ~カクラムさばく~(10), #BD, #06 >   ;01
  town-block < #0B, #04, #0F, #06, ~オールドキャッスル~(10), #78, #0C >   ;02
  town-block < #0B, #08, #11, #0A, ~ウロ~(10), #C2, #06 >   ;03
  town-block < #0C, #01, #05, #12, ~ガレサステップ~(10), #9D, #06 >   ;04
]
---------------------------------------------

country_symbols_map0E [
  country-symbol < #0B, #08, #12, #0B, #7D >   ;00
  country-symbol < #0B, #04, #14, #07, #7E >   ;01
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

town_blocks_map0F [
  town-block < #0D, #01, #06, #01, ~ガレサステップ~(10), #9C, #06 >   ;00
  town-block < #0D, #02, #12, #03, ~スカーブ山~(10), #7D, #0C >   ;01
  town-block < #0D, #04, #0C, #06, ~クリスタルシティ~(10), #7F, #0C >   ;02
  town-block < #0D, #08, #0F, #09, ~クリスタルレイク~(10), #2C, #06 >   ;03
  town-block < #0E, #01, #08, #0E, ~アルツール~(10), #30, #06 >   ;04
  town-block < #0E, #02, #12, #11, ~イスマス~(10), #6C, #03 >   ;05
  town-block < #0E, #04, #0A, #14, ~オービル~(10), #35, #06 >   ;06
  town-block < #0E, #08, #02, #15, ~エスタミル~(10), #44, #06 >   ;07
]
---------------------------------------------

country_symbols_map0F [
  country-symbol < #0D, #04, #11, #07, #7D >   ;00
  country-symbol < #0E, #01, #0A, #0F, #7D >   ;01
  country-symbol < #0E, #04, #09, #14, #7D >   ;02
  country-symbol < #0E, #02, #13, #10, #7D >   ;03
  country-symbol < #0D, #02, #15, #04, #7E >   ;04
  country-symbol < #0E, #08, #02, #16, #7D >   ;05
  country-symbol < #FE, #06, #08, #08, #20 >   ;06
]
---------------------------------------------

town_blocks_map00 [
  town-block < #0F, #01, #11, #05, ~メルビル~(10), #2C, #03 >   ;00
  town-block < #0F, #02, #00, #0C, ~ローバーンヘ~(10), #11, #0D >   ;01
  town-block < #0F, #04, #0B, #11, ~まよいのもリ~(10), #2F, #03 >   ;02
  town-block < #0F, #08, #02, #13, ~ゴールドマイン~(10), #7C, #0C >   ;03
  town-block < #10, #01, #00, #17, ~ベイル高原~(10), #69, #05 >   ;04
]
---------------------------------------------

country_symbols_map00 [
  country-symbol < #0F, #01, #10, #05, #7D >   ;00
  country-symbol < #0F, #08, #07, #14, #7D >   ;01
  country-symbol < #FE, #05, #09, #09, #2C >   ;02
]
---------------------------------------------

town_blocks_map01 [
  town-block < #11, #01, #07, #01, ~イスマスヘ~(10), #6A, #03 >   ;00
  town-block < #11, #02, #10, #01, ~メルビルヘ~(10), #10, #0D >   ;01
  town-block < #11, #04, #07, #04, ~ローバーン~(10), #2A, #05 >   ;02
  town-block < #11, #08, #09, #0C, ~ベイル高原~(10), #68, #05 >   ;03
  town-block < #12, #01, #06, #10, ~ブルエーレ~(10), #3C, #05 >   ;04
  town-block < #12, #02, #02, #13, ~アイアンロック~(10), #77, #02 >   ;05
]
---------------------------------------------

country_symbols_map01 [
  country-symbol < #11, #04, #08, #03, #7D >   ;00
  country-symbol < #12, #01, #05, #10, #7D >   ;01
  country-symbol < #12, #02, #09, #13, #7D >   ;02
  country-symbol < #FE, #05, #09, #09, #2C >   ;03
]
---------------------------------------------

town_blocks_map02 [
  town-block < #13, #01, #12, #01, ~アロンとう~(10), #33, #0D >   ;00
  town-block < #13, #02, #01, #08, ~パイレーツコースト~(10), #D4, #02 >   ;01
  town-block < #13, #04, #0A, #0C, ~サンゴ海~(10), #00, #07 >   ;02
  town-block < #13, #08, #0B, #10, ~マスクとう~(10), #D7, #02 >   ;03
  town-block < #14, #01, #08, #12, ~カントとう~(10), #04, #07 >   ;04
  town-block < #14, #02, #05, #16, ~メルビル~(10), #00, #05 >   ;05
  town-block < #14, #04, #12, #17, ~リガウとう~(10), #04, #0D >   ;06
]
---------------------------------------------

country_symbols_map02 [
]
---------------------------------------------

town_blocks_map03 [
  town-block < #15, #01, #07, #01, ~ゴドンゴ~(10), #F5, #02 >   ;00
  town-block < #15, #02, #0A, #0A, ~ジャングル~(10), #CC, #05 >   ;01
  town-block < #15, #04, #08, #0E, ~ウェィプ~(10), #F3, #02 >   ;02
  town-block < #15, #08, #05, #15, ~サンゴ海~(10), #02, #0D >   ;03
]
---------------------------------------------

country_symbols_map03 [
  country-symbol < #15, #01, #06, #01, #7D >   ;00
  country-symbol < #15, #04, #09, #0F, #7D >   ;01
]
---------------------------------------------

town_blocks_map04 [
  town-block < #16, #01, #04, #01, ~サンゴ海~(10), #52, #0D >   ;00
  town-block < #16, #02, #08, #05, ~ジェルトン~(10), #6E, #07 >   ;01
  town-block < #16, #04, #0F, #12, ~トマエ火山~(10), #7E, #0C >   ;02
  town-block < #16, #08, #0F, #0C, ~草原~(10), #81, #07 >   ;03
]
---------------------------------------------

country_symbols_map04 [
  country-symbol < #16, #02, #0A, #04, #7D >   ;00
  country-symbol < #16, #04, #11, #13, #7F >   ;01
]
---------------------------------------------

town_blocks_map05 [
]
---------------------------------------------

country_symbols_map05 [
]
---------------------------------------------

town_blocks_map06 [
]
---------------------------------------------

country_symbols_map06 [
]
---------------------------------------------

town_blocks_map07 [
]
---------------------------------------------

country_symbols_map07 [
]