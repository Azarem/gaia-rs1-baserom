?BANK 18

---------------------------------------------

map_record_E433 [
  map-header < &map_stream_17_D7E1, &map_stream_17_D81A, #12, #00, #00, #36, #0B, #08, #28 >
]
---------------------------------------------

map_record_E433_object_set #04
---------------------------------------------

map_record_E433_objects [
  map-object < #00, #0F, #33, #2D, #24, #41, #01, #0E, #01, [
    map-byte < #F4 >
  ] >   ;00
  map-object-copy < #0F, #35, #30 >   ;01
  map-object-copy < #0F, #3C, #2D >   ;02
  map-object-copy < #0F, #44, #2E >   ;03
  map-object-copy < #0F, #30, #35 >   ;04
  map-object-copy < #0F, #37, #33 >   ;05
  map-object-copy < #0F, #3D, #34 >   ;06
  map-object-copy < #0F, #3D, #38 >   ;07
  map-object-copy < #0F, #44, #34 >   ;08
  map-object-copy < #0F, #3E, #3D >   ;09
  map-object-copy < #0F, #3F, #33 >   ;0A
  map-object-copy < #0F, #3F, #2E >   ;0B
  map-object < #00, #0F, #4A, #36, #18, #4C, #06, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0C
  map-object-copy < #0F, #36, #3D >   ;0D
  map-object-copy < #0F, #31, #41 >   ;0E
  map-object-copy < #0F, #39, #44 >   ;0F
  map-object-copy < #0F, #3F, #3D >   ;10
  map-object-copy < #0F, #46, #3C >   ;11
  map-object-copy < #0F, #44, #43 >   ;12
  map-object < #00, #0F, #4A, #3C, #28, #46, #07, #0E, #01, [
    map-byte < #F3 >
  ] >   ;13
  map-object-copy < #0F, #45, #44 >   ;14
  map-object-copy < #0F, #42, #44 >   ;15
  map-object-copy < #0F, #47, #3C >   ;16
  map-object-copy < #0F, #4A, #2E >   ;17
]
---------------------------------------------

map_record_E433_triggers [
  map-triggers < #05, [
    map-trigger < #30, #2F, #A8 >   ;00
    map-trigger < #4B, #30, #A9 >   ;01
    map-trigger < #3F, #38, #AA >   ;02
    map-trigger < #3F, #39, #AB >   ;03
    map-trigger < #42, #3D, #AC >   ;04
  ] >
]
---------------------------------------------

map_record_E433_args [
  #E2   ;00
  #05   ;01
  #E3   ;02
  #05   ;03
]