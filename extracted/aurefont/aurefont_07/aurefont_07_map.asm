?BANK 18

---------------------------------------------

map_record_A1FB [
  map-header < &map_stream_16_CF06, &map_stream_16_CF2B, #0D, #00, #0B, #02, #A2, #0B, #2C >
]
---------------------------------------------

map_record_A1FB_object_set #04
---------------------------------------------

map_record_A1FB_objects [
  map-object < #54, #05, #31, #19, #90, #4D, #C6, #0E, #00, [
  ] >   ;00
  map-object < #52, #0E, #27, #23, #28, #46, #07, #0E, #01, [
    map-byte < #F4 >
  ] >   ;01
  map-object-copy < #0E, #22, #25 >   ;02
  map-object-copy < #0E, #21, #2A >   ;03
  map-object-copy < #0E, #20, #2E >   ;04
  map-object-copy < #0E, #28, #30 >   ;05
  map-object-copy < #0E, #2C, #32 >   ;06
  map-object-copy < #0E, #49, #3E >   ;07
  map-object-copy < #0E, #44, #3D >   ;08
  map-object-copy < #0E, #46, #3F >   ;09
  map-object-copy < #0E, #42, #3E >   ;0A
  map-object-copy < #0E, #43, #3F >   ;0B
  map-object-copy < #0E, #44, #3D >   ;0C
  map-object-copy < #0E, #37, #35 >   ;0D
  map-object-copy < #0E, #38, #36 >   ;0E
  map-object-copy < #0E, #39, #35 >   ;0F
  map-object-copy < #0E, #33, #32 >   ;10
  map-object-copy < #0E, #2F, #1B >   ;11
  map-object-copy < #0E, #30, #1B >   ;12
  map-object-copy < #0E, #31, #1B >   ;13
  map-object-copy < #0E, #32, #1B >   ;14
  map-object-copy < #0E, #33, #1B >   ;15
  map-object-copy < #0E, #2D, #1F >   ;16
  map-object-copy < #0E, #2B, #22 >   ;17
]
---------------------------------------------

map_record_A1FB_triggers [
  map-triggers < #03, [
    map-trigger < #30, #10, #1B >   ;00
    map-trigger < #31, #10, #1C >   ;01
    map-trigger < #32, #10, #1D >   ;02
  ] >
]
---------------------------------------------

map_record_A1FB_e6_e7 [
  map-e6-pair < #14, #00 >
]
---------------------------------------------

map_record_A1FB_args [
  #53   ;00
  #05   ;01
  #FF   ;02
  #08   ;03
]