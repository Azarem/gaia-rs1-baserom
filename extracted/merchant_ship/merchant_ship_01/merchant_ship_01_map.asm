?BANK 18

---------------------------------------------

map_record_FB00 [
  map-header < &map_stream_17_F792, &map_stream_17_F859, #17, #00, #00, #4D, #25, #04, #60 >
]
---------------------------------------------

map_record_FB00_tiles [
  map-tiles < #02, [
    map-tile < #23, #00 >   ;00
    map-tile < #23, #5F >   ;01
  ] >
]
---------------------------------------------

map_record_FB00_object_set #09
---------------------------------------------

map_record_FB00_objects [
  map-object < #43, #0E, #2D, #27, #0F, #52, #CA, #0C, #01, [
    map-byte < #00 >
  ] >   ;00
  map-object < #43, #FF, #2D, #27, #0F, #52, #CB, #0C, #01, [
    map-byte < #00 >
  ] >   ;01
  map-object < #00, #0F, #2D, #26, #03, #50, #C8, #0E, #00, [
  ] >   ;02
  map-object-copy < #0F, #2E, #27 >   ;03
  map-object-copy < #0F, #2D, #28 >   ;04
  map-object < #00, #0F, #32, #26, #08, #50, #C8, #0E, #01, [
    map-byte < #F4 >
  ] >   ;05
  map-object-copy < #0F, #32, #27 >   ;06
  map-object-copy < #0F, #32, #28 >   ;07
  map-object-copy < #0F, #34, #25 >   ;08
  map-object-copy < #0F, #34, #29 >   ;09
  map-object-copy < #0F, #35, #26 >   ;0A
  map-object-copy < #0F, #35, #27 >   ;0B
  map-object-copy < #0F, #36, #25 >   ;0C
  map-object-copy < #0F, #36, #29 >   ;0D
  map-object-copy < #0F, #37, #26 >   ;0E
  map-object-copy < #0F, #37, #27 >   ;0F
  map-object-copy < #0F, #38, #25 >   ;10
  map-object-copy < #0F, #38, #29 >   ;11
  map-object-copy < #0F, #39, #26 >   ;12
  map-object-copy < #0F, #39, #27 >   ;13
  map-object-copy < #0F, #3B, #25 >   ;14
  map-object-copy < #0F, #3C, #25 >   ;15
  map-object-copy < #0F, #3D, #25 >   ;16
  map-object-copy < #0F, #3E, #25 >   ;17
  map-object-copy < #0F, #3F, #25 >   ;18
]
---------------------------------------------

map_record_FB00_args [
  #EA   ;00
  #05   ;01
  #EB   ;02
  #05   ;03
]