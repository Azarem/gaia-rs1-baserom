?BANK 18

---------------------------------------------

map_record_FBF8 [
  map-header < &map_stream_17_FA06, &map_stream_17_F859, #17, #00, #00, #4D, #24, #04, #68 >
]
---------------------------------------------

map_record_FBF8_tiles [
  map-tiles < #02, [
    map-tile < #23, #00 >   ;00
    map-tile < #23, #5F >   ;01
  ] >
]
---------------------------------------------

map_record_FBF8_object_set #11
---------------------------------------------

map_record_FBF8_objects [
  map-object < #00, #0F, #35, #29, #02, #2A, #FF, #00, #00, [
  ] >   ;00
  map-object < #00, #0F, #2F, #25, #02, #2D, #FF, #00, #00, [
  ] >   ;01
  map-object-copy < #0F, #2F, #29 >   ;02
  map-object < #00, #0F, #34, #25, #01, #2D, #FF, #00, #00, [
  ] >   ;03
  map-object-copy < #0F, #39, #25 >   ;04
  map-object < #00, #0F, #34, #2B, #00, #2D, #FF, #00, #00, [
  ] >   ;05
]
---------------------------------------------

map_record_FBF8_triggers [
  map-triggers < #01, [
    map-trigger < #3B, #28, #D2 >
  ] >
]
---------------------------------------------

map_record_FBF8_args [
  #F0   ;00
  #05   ;01
  #F1   ;02
  #05   ;03
]