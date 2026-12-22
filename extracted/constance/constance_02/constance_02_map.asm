?BANK 18

---------------------------------------------

map_record_CD31 [
  map-header < &map_stream_17_AA0C, &map_stream_17_AA1F, #0C, #00, #00, #21, #8B, #0C, #2C >
]
---------------------------------------------

map_record_CD31_object_set #04
---------------------------------------------

map_record_CD31_objects [
  map-object < #00, #0F, #43, #3C, #24, #43, #00, #0E, #01, [
    map-byte < #F4 >
  ] >   ;00
  map-object-copy < #0F, #43, #3B >   ;01
  map-object-copy < #0F, #44, #37 >   ;02
  map-object-copy < #0F, #44, #38 >   ;03
  map-object-copy < #0F, #45, #35 >   ;04
  map-object-copy < #0F, #45, #34 >   ;05
  map-object-copy < #0F, #3A, #3C >   ;06
  map-object-copy < #0F, #3A, #3B >   ;07
  map-object-copy < #0F, #39, #38 >   ;08
  map-object-copy < #0F, #39, #37 >   ;09
  map-object-copy < #0F, #38, #35 >   ;0A
  map-object-copy < #0F, #38, #34 >   ;0B
  map-object < #00, #0F, #33, #33, #28, #41, #01, #0E, #01, [
    map-byte < #F3 >
  ] >   ;0C
  map-object-copy < #0F, #32, #20 >   ;0D
  map-object-copy < #0F, #38, #1C >   ;0E
  map-object-copy < #0F, #45, #24 >   ;0F
  map-object-copy < #0F, #2B, #16 >   ;10
  map-object < #00, #0F, #2C, #1E, #28, #47, #04, #0E, #01, [
    map-byte < #F3 >
  ] >   ;11
  map-object-copy < #0F, #39, #16 >   ;12
  map-object-copy < #0F, #33, #23 >   ;13
  map-object-copy < #0F, #33, #24 >   ;14
  map-object-copy < #0F, #32, #20 >   ;15
  map-object < #00, #0F, #38, #1A, #28, #49, #05, #0E, #01, [
    map-byte < #F4 >
  ] >   ;16
  map-object-copy < #0F, #39, #1E >   ;17
]
---------------------------------------------

map_record_CD31_triggers [
  map-triggers < #04, [
    map-trigger < #46, #1F, #55 >   ;00
    map-trigger < #45, #21, #56 >   ;01
    map-trigger < #3E, #32, #57 >   ;02
    map-trigger < #3F, #32, #58 >   ;03
  ] >
]
---------------------------------------------

map_record_CD31_e6_e7 [
  map-e6-pair < #42, #00 >
]
---------------------------------------------

map_record_CD31_args [
  #B1   ;00
  #05   ;01
  #B0   ;02
  #05   ;03
  #AF   ;04
  #05   ;05
  #B3   ;06
  #05   ;07
  #B2   ;08
  #05   ;09
]