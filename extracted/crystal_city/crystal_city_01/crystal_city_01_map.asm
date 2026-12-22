?BANK 18

---------------------------------------------

; Map records, $18:8228-$18:FDFF: one part `map_record_<address>` per distinct target of bank18_pointer_table (230 of 276 entries are distinct; two records start 1 byte after another, so records can share bytes). code_00BAD6 reads the record of map $15E0 & $0FFF: word 0 -> $15E4 and word 2 -> $15E6 (the two tilemap streams, see map_stream_16_8000), then bytes -> $D8 (tileset; AND $0D, XBA -> $E2/$E4), $D9, $DA, $11A3, $15FE, $15FF, $DE (flags: bit 7 adds two bytes to $15DD/$15DE; bit 3 calls code_00A81C, which reads more of the record from $E8); the length depends on those flags, so the records stay Binary. The final 138 bytes $FD76-$FDFF (127 nonzero) follow the last record.
; rs1-baserom region `bank18_records` (data, partial): 0x0C0228..0x0C7E00.

map_record_8228 [
  map-header < #$0000, &map_stream_16_817B, #00, #00, #00, #2B, #54, #07, #70 >
]
---------------------------------------------

map_record_8228_tiles [
  map-tiles < #06, [
    map-tile < #B3, #10 >   ;00
    map-tile < #13, #11 >   ;01
    map-tile < #B3, #12 >   ;02
    map-tile < #13, #13 >   ;03
    map-tile < #B3, #14 >   ;04
    map-tile < #79, #4C >   ;05
  ] >
]
---------------------------------------------

map_record_8228_object_set #12
---------------------------------------------

map_record_8228_objects [
  map-object < #40, #0F, #7F, #7F, #05, #17, #FF, #00, #01, [
    map-byte < #00 >
  ] >   ;00
  map-object < #00, #0F, #57, #25, #04, #0D, #68, #03, #00, [
  ] >   ;01
  map-object < #00, #0F, #3F, #37, #04, #11, #F6, #02, #01, [
    map-byte < #00 >
  ] >   ;02
  map-object < #00, #0F, #40, #37, #04, #11, #F4, #02, #01, [
    map-byte < #00 >
  ] >   ;03
  map-object < #00, #0F, #7F, #7F, #09, #01, #FF, #00, #01, [
    map-byte < #00 >
  ] >   ;04
  map-object < #00, #0F, #41, #4E, #04, #11, #60, #03, #01, [
    map-byte < #00 >
  ] >   ;05
  map-object-copy < #0F, #3E, #4E >   ;06
  map-object < #00, #0F, #3E, #55, #04, #0D, #66, #03, #00, [
  ] >   ;07
  map-object < #00, #0F, #43, #59, #04, #0E, #64, #03, #00, [
  ] >   ;08
  map-object < #00, #0F, #3E, #41, #04, #0E, #61, #03, #00, [
  ] >   ;09
  map-object < #00, #0F, #44, #3B, #04, #0D, #62, #03, #00, [
  ] >   ;0A
  map-object < #00, #0F, #33, #39, #04, #10, #66, #02, #00, [
  ] >   ;0B
  map-object < #00, #0F, #2F, #37, #04, #10, #67, #03, #00, [
  ] >   ;0C
  map-object < #00, #0F, #4B, #3D, #04, #0D, #63, #03, #00, [
  ] >   ;0D
  map-object < #00, #0F, #49, #46, #04, #0F, #65, #03, #00, [
  ] >   ;0E
  map-object < #00, #0F, #4C, #47, #24, #08, #FF, #00, #00, [
  ] >   ;0F
]
---------------------------------------------

map_record_8228_fe_ff [
  map-event-pair < #73, #01 >
]
---------------------------------------------

map_record_8228_args [
  #0C   ;00
  #06   ;01
  #73   ;02
  #01   ;03
  #0A   ;04
  #06   ;05
  #0B   ;06
  #06   ;07
  #01   ;08
  #06   ;09
  #03   ;0A
  #06   ;0B
  #05   ;0C
  #06   ;0D
  #08   ;0E
  #06   ;0F
  #07   ;10
  #06   ;11
  #02   ;12
  #06   ;13
  #04   ;14
  #06   ;15
  #06   ;16
  #06   ;17
  #71   ;18
  #03   ;19
]