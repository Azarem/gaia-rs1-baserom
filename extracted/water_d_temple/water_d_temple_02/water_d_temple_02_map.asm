?BANK 18

---------------------------------------------

map_record_B0BC [
  map-header < &map_stream_16_EFE0, &map_stream_16_F060, #03, #00, #00, #32, #0E, #08, #68 >
]
---------------------------------------------

map_record_B0BC_tiles [
  map-tiles < #04, [
    map-tile < #13, #20 >   ;00
    map-tile < #13, #21 >   ;01
    map-tile < #10, #22 >   ;02
    map-tile < #13, #23 >   ;03
  ] >
]
---------------------------------------------

map_record_B0BC_object_set #04
---------------------------------------------

map_record_B0BC_objects [
  map-object < #00, #0F, #22, #04, #24, #57, #02, #0E, #01, [
    map-byte < #F4 >
  ] >   ;00
  map-object-copy < #0F, #27, #0E >   ;01
  map-object-copy < #0F, #1D, #08 >   ;02
  map-object-copy < #0F, #27, #12 >   ;03
  map-object-copy < #0F, #20, #1A >   ;04
  map-object-copy < #0F, #27, #1B >   ;05
  map-object-copy < #0F, #26, #33 >   ;06
  map-object < #00, #0F, #30, #4B, #28, #49, #05, #0E, #01, [
    map-byte < #F3 >
  ] >   ;07
  map-object-copy < #0F, #2B, #4C >   ;08
  map-object-copy < #0F, #2B, #3F >   ;09
  map-object < #00, #0F, #2E, #3A, #28, #41, #01, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0A
  map-object-copy < #0F, #24, #3C >   ;0B
  map-object < #00, #0F, #24, #04, #24, #4B, #0A, #0E, #01, [
    map-byte < #F4 >
  ] >   ;0C
  map-object-copy < #0F, #1F, #0C >   ;0D
  map-object-copy < #0F, #27, #0B >   ;0E
  map-object-copy < #0F, #28, #0C >   ;0F
  map-object-copy < #0F, #29, #3C >   ;10
  map-object-copy < #0F, #2F, #3B >   ;11
  map-object-copy < #0F, #34, #36 >   ;12
  map-object-copy < #0F, #20, #1E >   ;13
]
---------------------------------------------

map_record_B0BC_triggers [
  map-triggers < #01, [
    map-trigger < #33, #4B, #FC >
  ] >
]
---------------------------------------------

map_record_B0BC_args [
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