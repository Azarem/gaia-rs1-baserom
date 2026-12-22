?BANK 18

---------------------------------------------

map_record_B06E [
  map-header < &map_stream_16_EFE0, &map_stream_16_F060, #03, #00, #00, #32, #04, #08, #60 >
]
---------------------------------------------

map_record_B06E_tiles [
  map-tiles < #02, [
    map-tile < #32, #20 >   ;00
    map-tile < #32, #21 >   ;01
  ] >
]
---------------------------------------------

map_record_B06E_object_set #04
---------------------------------------------

map_record_B06E_objects [
  map-object < #00, #0F, #07, #04, #24, #57, #02, #0E, #01, [
    map-byte < #F4 >
  ] >   ;00
  map-object-copy < #0F, #05, #07 >   ;01
  map-object-copy < #0F, #0A, #07 >   ;02
  map-object-copy < #0F, #0A, #08 >   ;03
  map-object-copy < #0F, #03, #08 >   ;04
  map-object-copy < #0F, #02, #03 >   ;05
  map-object-copy < #0F, #08, #03 >   ;06
  map-object-copy < #0F, #0D, #0C >   ;07
]
---------------------------------------------

map_record_B06E_args [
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