?BANK 18

---------------------------------------------

map_record_B62C [
  map-header < &map_stream_16_FB20, &map_stream_16_FB26, #0C, #53, #05, #12, #85, #0C, #68 >
]
---------------------------------------------

map_record_B62C_tiles [
  map-tiles < #02, [
    map-tile < #12, #51 >   ;00
    map-tile < #12, #53 >   ;01
  ] >
]
---------------------------------------------

map_record_B62C_object_set #0B
---------------------------------------------

map_record_B62C_objects [
  map-object < #67, #0D, #0F, #1A, #20, #49, #A1, #0E, #00, [
  ] >   ;00
  map-object < #67, #0E, #12, #15, #00, #56, #B9, #02, #00, [
  ] >   ;01
  map-object < #67, #0D, #1C, #1B, #28, #49, #05, #0E, #01, [
    map-byte < #F4 >
  ] >   ;02
  map-object-copy < #0D, #22, #1B >   ;03
  map-object-copy < #0D, #0E, #0E >   ;04
  map-object-copy < #0D, #22, #18 >   ;05
  map-object-copy < #0D, #31, #13 >   ;06
  map-object-copy < #0D, #19, #21 >   ;07
  map-object-copy < #0D, #19, #1E >   ;08
  map-object-copy < #0D, #17, #20 >   ;09
  map-object-copy < #0D, #11, #21 >   ;0A
  map-object < #00, #0F, #25, #17, #24, #4B, #0A, #0E, #01, [
    map-byte < #F4 >
  ] >   ;0B
  map-object-copy < #0F, #2A, #16 >   ;0C
  map-object-copy < #0F, #1D, #12 >   ;0D
  map-object < #00, #0F, #18, #1E, #24, #43, #03, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0E
  map-object-copy < #0F, #1A, #10 >   ;0F
  map-object-copy < #0F, #16, #0B >   ;10
]
---------------------------------------------

map_record_B62C_triggers [
  map-triggers < #02, [
    map-trigger < #31, #10, #2E >   ;00
    map-trigger < #11, #16, #2F >   ;01
  ] >
]
---------------------------------------------

map_record_B62C_args [
  #4C   ;00
  #08   ;01
]