?BANK 18

---------------------------------------------

map_record_AAC2 [
  map-header < &map_stream_16_E65A, &map_stream_16_E71E, #04, #00, #0A, #3C, #D4, #07, #68 >
]
---------------------------------------------

map_record_AAC2_tiles [
  map-tiles < #01, [
    map-tile < #61, #60 >
  ] >
]
---------------------------------------------

map_record_AAC2_object_set #00
---------------------------------------------

map_record_AAC2_objects [
  map-object < #00, #0F, #08, #07, #04, #15, #51, #02, #00, [
  ] >   ;00
  map-object-copy < #0F, #07, #07 >   ;01
  map-object-copy < #0F, #09, #07 >   ;02
  map-object-copy < #0F, #06, #07 >   ;03
  map-object < #59, #01, #07, #04, #00, #20, #93, #01, #00, [
  ] >   ;04
  map-object-copy < #01, #08, #04 >   ;05
  map-object-copy < #01, #09, #04 >   ;06
  map-object-copy < #01, #0A, #04 >   ;07
  map-object-copy < #01, #0B, #04 >   ;08
]
---------------------------------------------

map_record_AAC2_triggers [
  map-triggers < #05, [
    map-trigger < #07, #04, #0A >   ;00
    map-trigger < #08, #04, #F2 >   ;01
    map-trigger < #09, #04, #F3 >   ;02
    map-trigger < #0A, #04, #F4 >   ;03
    map-trigger < #0B, #04, #F5 >   ;04
  ] >
]
---------------------------------------------

map_record_AAC2_args [
  #FF   ;00
  #08   ;01
  #73   ;02
  #01   ;03
  #89   ;04
  #06   ;05
]