?BANK 18

---------------------------------------------

map_record_AF5B [
  map-header < &map_stream_16_E902, &map_stream_16_E981, #04, #00, #0A, #1C, #09, #08, #68 >
]
---------------------------------------------

map_record_AF5B_tiles [
  map-tiles < #02, [
    map-tile < #61, #5D >   ;00
    map-tile < #61, #5F >   ;01
  ] >
]
---------------------------------------------

map_record_AF5B_object_set #0B
---------------------------------------------

map_record_AF5B_objects [
  map-object < #59, #0E, #09, #07, #A4, #4D, #FF, #00, #01, [
    map-byte < #00 >
  ] >   ;00
  map-object < #59, #0E, #09, #08, #0C, #55, #C5, #0E, #01, [
    map-byte < #00 >
  ] >   ;01
  map-object < #00, #0F, #33, #2F, #28, #46, #07, #0E, #01, [
    map-byte < #F4 >
  ] >   ;02
  map-object-copy < #0F, #37, #30 >   ;03
  map-object-copy < #0F, #41, #29 >   ;04
  map-object-copy < #0F, #42, #2F >   ;05
  map-object-copy < #0F, #3F, #39 >   ;06
  map-object-copy < #0F, #35, #21 >   ;07
  map-object-copy < #0F, #3D, #1F >   ;08
  map-object-copy < #0F, #34, #11 >   ;09
  map-object-copy < #0F, #29, #12 >   ;0A
  map-object < #00, #0F, #23, #27, #24, #57, #02, #0E, #01, [
    map-byte < #F4 >
  ] >   ;0B
  map-object-copy < #0F, #2D, #21 >   ;0C
  map-object-copy < #0F, #2A, #34 >   ;0D
  map-object-copy < #0F, #1E, #30 >   ;0E
  map-object-copy < #0F, #23, #33 >   ;0F
  map-object-copy < #0F, #19, #19 >   ;10
  map-object < #00, #0F, #16, #31, #28, #41, #01, #0E, #01, [
    map-byte < #F4 >
  ] >   ;11
  map-object-copy < #0F, #1D, #3C >   ;12
  map-object-copy < #0F, #2E, #2D >   ;13
  map-object-copy < #0F, #13, #18 >   ;14
  map-object-copy < #0F, #1E, #18 >   ;15
  map-object-copy < #0F, #13, #1E >   ;16
  map-object-copy < #0F, #1E, #23 >   ;17
]
---------------------------------------------

map_record_AF5B_triggers [
  map-triggers < #01, [
    map-trigger < #22, #2A, #83 >
  ] >
]
---------------------------------------------

map_record_AF5B_args [
  #FF   ;00
  #08   ;01
  #73   ;02
  #01   ;03
]