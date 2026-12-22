?BANK 18

---------------------------------------------

map_record_B4B7 [
  map-header < &map_stream_16_F74E, &map_stream_16_F814, #10, #00, #00, #14, #62, #05, #6C >
]
---------------------------------------------

map_record_B4B7_tiles [
  map-tiles < #02, [
    map-tile < #12, #3C >   ;00
    map-tile < #12, #3D >   ;01
  ] >
]
---------------------------------------------

map_record_B4B7_object_set #1A
---------------------------------------------

map_record_B4B7_objects [
  map-object < #65, #06, #38, #24, #00, #12, #BA, #02, #00, [
  ] >   ;00
  map-object < #65, #06, #34, #18, #04, #0F, #8C, #01, #00, [
  ] >   ;01
  map-object < #65, #06, #38, #12, #00, #0F, #8D, #01, #00, [
  ] >   ;02
  map-object < #65, #06, #35, #10, #04, #10, #8E, #01, #00, [
  ] >   ;03
  map-object < #65, #06, #3F, #10, #04, #0F, #BB, #02, #00, [
  ] >   ;04
  map-object < #65, #7E, #3C, #26, #08, #17, #01, #0E, #01, [
    map-byte < #F3 >
  ] >   ;05
  map-object-copy < #7E, #40, #22 >   ;06
  map-object-copy < #7E, #40, #10 >   ;07
  map-object-copy < #7E, #37, #2A >   ;08
  map-object-copy < #7E, #37, #32 >   ;09
  map-object < #65, #7E, #37, #4E, #28, #44, #09, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0A
  map-object-copy < #7E, #36, #47 >   ;0B
  map-object-copy < #7E, #38, #40 >   ;0C
  map-object-copy < #7E, #37, #3A >   ;0D
]
---------------------------------------------

map_record_B4B7_triggers [
  map-triggers < #01, [
    map-trigger < #39, #0D, #46 >
  ] >
]
---------------------------------------------

map_record_B4B7_e6_e7 [
  map-e6-pair < #09, #0C >
]
---------------------------------------------

map_record_B4B7_args [
  #73   ;00
  #01   ;01
]