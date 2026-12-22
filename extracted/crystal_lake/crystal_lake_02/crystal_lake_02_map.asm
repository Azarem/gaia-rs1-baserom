?BANK 18

---------------------------------------------

map_record_8B11 [
  map-header < &map_stream_16_A3A1, &map_stream_16_A442, #04, #00, #0A, #2C, #C9, #0E, #E8 >
]
---------------------------------------------

map_record_8B11_colour [
  map-colour < #50, #17, #01 >
]
---------------------------------------------

map_record_8B11_tiles [
  map-tiles < #07, [
    map-tile < #23, #11 >   ;00
    map-tile < #23, #17 >   ;01
    map-tile < #23, #13 >   ;02
    map-tile < #23, #16 >   ;03
    map-tile < #23, #18 >   ;04
    map-tile < #30, #15 >   ;05
    map-tile < #61, #61 >   ;06
  ] >
]
---------------------------------------------

map_record_8B11_object_set #04
---------------------------------------------

map_record_8B11_objects [
  map-object < #8A, #0F, #2A, #33, #20, #4B, #BA, #0E, #00, [
  ] >   ;00
  map-object < #00, #0F, #32, #1B, #64, #57, #02, #0E, #01, [
    map-byte < #F4 >
  ] >   ;01
  map-object-copy < #0F, #30, #1D >   ;02
  map-object-copy < #0F, #26, #13 >   ;03
  map-object-copy < #0F, #28, #25 >   ;04
  map-object-copy < #0F, #18, #25 >   ;05
  map-object < #00, #0F, #1A, #23, #24, #4B, #0A, #0E, #01, [
    map-byte < #F4 >
  ] >   ;06
  map-object-copy < #0F, #35, #26 >   ;07
  map-object-copy < #0F, #39, #26 >   ;08
  map-object-copy < #0F, #20, #30 >   ;09
  map-object-copy < #0F, #24, #17 >   ;0A
  map-object < #00, #0F, #2B, #16, #28, #47, #04, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0B
  map-object-copy < #0F, #2E, #21 >   ;0C
  map-object-copy < #0F, #32, #26 >   ;0D
  map-object-copy < #0F, #19, #2A >   ;0E
  map-object-copy < #0F, #22, #27 >   ;0F
  map-object < #00, #0F, #35, #2C, #24, #4A, #08, #0E, #01, [
    map-byte < #F4 >
  ] >   ;10
  map-object-copy < #0F, #28, #2B >   ;11
  map-object-copy < #0F, #20, #35 >   ;12
  map-object-copy < #0F, #28, #3A >   ;13
  map-object < #00, #0F, #29, #3B, #68, #48, #0C, #0E, #01, [
    map-byte < #F3 >
  ] >   ;14
  map-object-copy < #0F, #31, #26 >   ;15
  map-object-copy < #0F, #1B, #2A >   ;16
  map-object-copy < #0F, #24, #28 >   ;17
]
---------------------------------------------

map_record_8B11_triggers [
  map-triggers < #07, [
    map-trigger < #29, #10, #04 >   ;00
    map-trigger < #32, #1A, #05 >   ;01
    map-trigger < #37, #25, #06 >   ;02
    map-trigger < #1C, #23, #07 >   ;03
    map-trigger < #22, #2E, #08 >   ;04
    map-trigger < #1B, #31, #09 >   ;05
    map-trigger < #2A, #32, #0D >   ;06
  ] >
]
---------------------------------------------

map_record_8B11_args [
  #53   ;00
  #03   ;01
  #53   ;02
  #03   ;03
]