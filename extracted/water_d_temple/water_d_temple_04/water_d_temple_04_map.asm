?BANK 18

---------------------------------------------

map_record_B1FF [
  map-header < &map_stream_16_EFE0, &map_stream_16_F060, #03, #00, #00, #32, #07, #08, #68 >
]
---------------------------------------------

map_record_B1FF_tiles [
  map-tiles < #02, [
    map-tile < #22, #20 >   ;00
    map-tile < #22, #21 >   ;01
  ] >
]
---------------------------------------------

map_record_B1FF_object_set #04
---------------------------------------------

map_record_B1FF_objects [
  map-object < #00, #0F, #42, #68, #28, #41, #01, #0E, #01, [
    map-byte < #F3 >
  ] >   ;00
  map-object-copy < #0F, #3B, #6A >   ;01
  map-object-copy < #0F, #2D, #70 >   ;02
  map-object-copy < #0F, #2F, #74 >   ;03
  map-object-copy < #0F, #30, #71 >   ;04
  map-object < #00, #0F, #33, #6F, #18, #4C, #06, #0E, #01, [
    map-byte < #F3 >
  ] >   ;05
  map-object-copy < #0F, #38, #6F >   ;06
  map-object-copy < #0F, #42, #5D >   ;07
  map-object-copy < #0F, #3C, #64 >   ;08
  map-object-copy < #0F, #38, #63 >   ;09
  map-object < #00, #0F, #32, #69, #28, #44, #03, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0A
  map-object-copy < #0F, #2A, #68 >   ;0B
  map-object-copy < #0F, #2A, #6E >   ;0C
  map-object-copy < #0F, #20, #76 >   ;0D
  map-object-copy < #0F, #2D, #75 >   ;0E
  map-object < #00, #0F, #29, #6C, #24, #4B, #0A, #0E, #01, [
    map-byte < #F4 >
  ] >   ;0F
  map-object-copy < #0F, #2F, #68 >   ;10
  map-object-copy < #0F, #3C, #5D >   ;11
  map-object-copy < #0F, #3E, #65 >   ;12
  map-object-copy < #0F, #3C, #6B >   ;13
  map-object-copy < #0F, #40, #6E >   ;14
  map-object-copy < #0F, #3B, #74 >   ;15
  map-object-copy < #0F, #43, #65 >   ;16
  map-object-copy < #0F, #25, #6E >   ;17
]
---------------------------------------------

map_record_B1FF_triggers [
  map-triggers < #01, [
    map-trigger < #3B, #6B, #FF >
  ] >
]
---------------------------------------------

map_record_B1FF_args [
  #FC   ;00
  #03   ;01
  #92   ;02
  #06   ;03
  #94   ;04
  #06   ;05
  #96   ;06
  #06   ;07
  #98   ;08
  #06   ;09
  #97   ;0A
  #06   ;0B
  #95   ;0C
  #06   ;0D
  #93   ;0E
  #06   ;0F
  #91   ;10
  #06   ;11
  #FD   ;12
  #0C   ;13
  #FC   ;14
  #03   ;15
]