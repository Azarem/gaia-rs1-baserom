?BANK 18

---------------------------------------------

map_record_A02C [
  map-header < &map_stream_16_CCA2, &map_stream_16_CCD5, #0D, #00, #0B, #02, #A1, #0B, #28 >
]
---------------------------------------------

map_record_A02C_object_set #04
---------------------------------------------

map_record_A02C_objects [
  map-object < #52, #04, #26, #1D, #03, #15, #0B, #00, #00, [
  ] >   ;00
  map-object < #52, #04, #2E, #14, #00, #15, #91, #03, #00, [
  ] >   ;01
  map-object < #52, #FF, #2E, #14, #00, #15, #06, #03, #00, [
  ] >   ;02
  map-object < #52, #04, #2E, #1D, #04, #15, #51, #01, #00, [
  ] >   ;03
  map-object-copy < #04, #2D, #14 >   ;04
  map-object < #52, #05, #11, #39, #2B, #41, #01, #0E, #01, [
    map-byte < #F3 >
  ] >   ;05
  map-object-copy < #05, #11, #3A >   ;06
  map-object-copy < #55, #33, #1C >   ;07
  map-object-copy < #55, #43, #1C >   ;08
  map-object-copy < #55, #43, #1D >   ;09
  map-object-copy < #55, #43, #1E >   ;0A
  map-object-copy < #55, #42, #1C >   ;0B
  map-object-copy < #55, #42, #1E >   ;0C
  map-object-copy < #55, #43, #43 >   ;0D
  map-object-copy < #55, #43, #44 >   ;0E
  map-object-copy < #55, #43, #45 >   ;0F
  map-object-copy < #55, #42, #43 >   ;10
  map-object-copy < #55, #42, #45 >   ;11
  map-object-copy < #55, #33, #1D >   ;12
  map-object-copy < #55, #3B, #1C >   ;13
  map-object-copy < #55, #3B, #1D >   ;14
  map-object-copy < #55, #3B, #1E >   ;15
  map-object-copy < #55, #3A, #1C >   ;16
  map-object-copy < #55, #3A, #1E >   ;17
  map-object-copy < #55, #3B, #43 >   ;18
  map-object-copy < #55, #3B, #44 >   ;19
  map-object-copy < #55, #3B, #45 >   ;1A
  map-object-copy < #55, #3A, #43 >   ;1B
  map-object-copy < #55, #3A, #45 >   ;1C
]
---------------------------------------------

map_record_A02C_triggers [
  map-triggers < #01, [
    map-trigger < #11, #3B, #1A >
  ] >
]
---------------------------------------------

map_record_A02C_args [
  #53   ;00
  #05   ;01
  #52   ;02
  #05   ;03
  #54   ;04
  #05   ;05
  #51   ;06
  #05   ;07
  #50   ;08
  #05   ;09
  #4F   ;0A
  #05   ;0B
]