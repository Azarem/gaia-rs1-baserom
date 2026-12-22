?BANK 1D

---------------------------------------------

; Bank-$1D event-script pointer table at $1D:8000-$1D:8019 (13 little-endian words) plus the $0000 sentinel word at $1D:801A (file 0x0E8000-0x0E801C). Loader $00:DD7C reads the table ($00:DD85/$00:DD8B load $1D:8000/$1D:8001 indexed). Entries tile $1D:B4C9-$1D:BE2E with pool tail $1D:BE42.
; rs1-baserom region `event_script_table` (table, mapped): 0x0E8000..0x0E801C.

event_script_table [
  &event_script_cave_overlay   ;00
  &event_script_dungeon_beast_overlay   ;01
  &event_script_cape_rock_overlay   ;02
  &event_script_town_forwarder_a   ;03
  &event_script_unreferenced_4   ;04
  &event_script_town_forwarder_b   ;05
  &event_script_plateau_town_overlay   ;06
  &event_script_field_overlay_stub   ;07
  &event_script_unreferenced_8   ;08
  &event_script_unreferenced_9   ;09
  &event_script_unreferenced_10   ;0A
  &event_script_unreferenced_11   ;0B
  &event_script_city_overlay   ;0C
  #$0000   ;0D
]
---------------------------------------------

; Bank-$1D secondary script pointer table at $1D:801C-$1D:804F (26 little-endian words, file 0x0E801C-0x0E8050). 25 words decode cleanly to script boundaries (72 segments, 1126 commands); word 14 ($8C7C) is invalid because the walk truncates at 0x97F9 on opcode $16 and yields no clean segments. No caller of this table is identified; it sits between the 13-word table and the first pool byte.
; rs1-baserom region `event_script_secondary_table` (table, mapped): 0x0E801C..0x0E8050.

event_script_secondary_table [
  &event_script_pool   ;00
  &event_script_2nd_01   ;01
  &event_script_unreferenced_8   ;02
  &event_script_2nd_03   ;03
  &event_script_2nd_04   ;04
  &event_script_2nd_05   ;05
  &event_script_2nd_06   ;06
  &event_script_2nd_07   ;07
  &event_script_2nd_08   ;08
  &event_script_2nd_09   ;09
  &event_script_2nd_0A   ;0A
  &event_script_2nd_0B   ;0B
  &event_script_2nd_0C   ;0C
  &event_script_2nd_0D   ;0D
  &event_script_2nd_0E   ;0E
  &event_script_2nd_0F   ;0F
  &event_script_2nd_10   ;10
  &event_script_2nd_11   ;11
  &event_script_2nd_12   ;12
  &event_script_2nd_13   ;13
  &event_script_2nd_14   ;14
  &event_script_2nd_15   ;15
  &event_script_2nd_16   ;16
  &event_script_2nd_17   ;17
  &event_script_2nd_18   ;18
  &event_script_2nd_19   ;19
]
---------------------------------------------

; Bank-$1D event-script pool at $1D:8050-$1D:D8FF (file 0x0E8050-0x0ED900, 22704 bytes). The 13 entry graphs decode 82 segments / 1432 entry commands (2370 all-segment) with 0 problems; with the 25 valid secondary roots and the transitive $05 script-jsr walk (27 seed targets, 99 distinct targets, 368 segments, 191902 commands) they cover 15460 bytes (68.09%). Adding the 86 table roots at $1D:97F5 raises the walk to 22322 bytes (98.32%) in 638 segments; the remaining 382 bytes are 168 uncovered table bytes at $97F9-$98A0, 47 padding bytes ($C509-$C52F zero, $D8F8-$D8FF $FF), 119 unrooted script bytes at $BEB4-$BF2A and 48 $1F terminator bytes. The tracked walk truncates at $97F9 (opcode $16).
; rs1-baserom region `event_script_pool` (script, partial): 0x0E8050..0x0ED900.

event_script_pool [
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_5 < #$10BB, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_set < #F6, [
    ex_var0c_imm < #02 >
  ] >   ;02
  ev_set_1 < #F7, [
    ex_varabs_v1 < #$15F0 >
  ] >   ;03
  ev_jsr < &event_script_0ED1A9 >   ;04
  ev_setc < #B6, [
    ex_var10_imm < #80 >
  ] >   ;05
  ev_goto < &event_script_0EBD67 >   ;06
  ev_jsr < &event_script_0E807C >   ;07
  ev_jsr < &event_script_0ED7DA >   ;08
  ev_jsr < &event_script_0ED390 >   ;09
  ev_end <  >   ;0A
]!

event_script_0E807C [
  ev_set_5 < #$1701, [
    ex_var0c_imm < #8C >
  ] >   ;00
  ev_jsr < &event_script_0ED390 >   ;01
  ev_set_6 < #$15F0, [
    ex_var0c_imm16 < #$0FFE >
  ] >   ;02
  ev_call < #$8005, #01 >   ;03
  ev_set_6 < #$15F0, [
    ex_var0c_v1 < #F7 >
  ] >   ;04
  ev_set_5 < #$1880, [
    ex_varabs_v0 < #$1880 >   ;00
    ex_and_imm < #DF >   ;01
  ] >   ;05
  ev_bank < #1D >   ;06
  ev_set_6 < #$1123, [
    ex_varabs_v1 < #$1123 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;07
  ev_set_6 < #$1125, [
    ex_varabs_v1 < #$1125 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;08
  ev_set_5 < #$1701, [
    ex_var0c_v0 < #F6 >
  ] >   ;09
  ev_jsr < &event_script_0ED390 >   ;0A
  ev_setc < #F7, [
    ex_var0d_imm < #FE >
  ] >   ;0B
  ev_goto < &event_script_0E80DE >   ;0C
  ev_set < #B6, [
    ex_varabs_v0 < #$10CB >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;0D
  ev_setc < #B6, [
    ex_var0c_imm < #01 >
  ] >   ;0E
  ev_set_5 < #$15F0, [
    ex_var0c_imm < #FF >
  ] >   ;0F
  ev_call < #$8050, #02 >   ;10
  ev_goto < &event_script_0E80E2 >   ;11
]!

event_script_0E80DE [
  ev_call < #$8000, #02 >
]!

event_script_0E80E2 [
  ev_set < #AE, [
    ex_varabs_v0 < #$15F3 >
  ] >   ;00
  ev_set < #B0, [
    ex_var0c_v0 < #AE >
  ] >   ;01
  ev_set < #01, [
    ex_varabs_v0 < #$119D >
  ] >   ;02
  ev_set < #AF, [
    ex_var0c_v0 < #01 >
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$8030 >
  ] >   ;04
  ev_set < #B1, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_set_1 < #96, [
    ex_varabs_v0 < #$15FD >   ;00
    ex_and_imm < #1F >   ;01
    ex_add_imm16 < #$FD2D >   ;02
  ] >   ;06
  ev_set < #DA, [
    ex_var0c_p3 < #96 >
  ] >   ;07
  ev_set_1 < #96, [
    ex_varabs_v0 < #$15FE >   ;00
    ex_shr_imm < #04 >   ;01
    ex_add_imm16 < #$FD4D >   ;02
  ] >   ;08
  ev_set < #DA, [
    ex_var0c_p3 < #96 >   ;00
    ex_or_v0 < #DA >   ;01
  ] >   ;09
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;0A
  ev_jsr < &event_script_0EC9EA >   ;0B
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_goto < &event_script_0E8172 >   ;0D
]!

event_script_0E8135 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606E >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #70, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_set < #72, [
    ex_var0c_imm < #11 >   ;00
    ex_subz_v0 < #70 >   ;01
    ex_div_imm < #04 >   ;02
    ex_add_imm < #10 >   ;03
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_sub_imm16 < #$606E >   ;01
    ex_add_imm16 < #$6070 >   ;02
  ] >   ;04
  ev_copy_3 < #96, [
    ex_var0c_v0 < #72 >
  ] >   ;05
  ev_jsr < &event_script_0ED713 >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6065 >
  ] >   ;07
  ev_jsr < &event_script_0ECD07 >   ;08
  ev_copy_3 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_jsr < &event_script_0ECED3 >   ;0A
]!

event_script_0E8172 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E8135 >   ;02
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;03
]!

event_script_0E8183 [
  ev_jsr < &event_script_0EC9D1 >   ;00
  ev_setc_6 < #40, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;01
  ev_dec < #AF >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606C >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_set < #6E, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_set < #72, [
    ex_var0c_v0 < #6E >   ;00
    ex_sub_imm < #12 >   ;01
    ex_div_imm < #04 >   ;02
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_sub_imm16 < #$606C >   ;01
    ex_add_imm16 < #$6070 >   ;02
  ] >   ;07
  ev_copy_3 < #96, [
    ex_var0c_v0 < #72 >
  ] >   ;08
  ev_inc < #00 >   ;09
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;0A
  ev_goto < &event_script_0E8183 >   ;0B
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;0C
  ev_setc < #F7, [
    ex_var0c_imm < #F9 >
  ] >   ;0D
  ev_copy_3 < #96, [
    ex_var0c_imm < #10 >
  ] >   ;0E
  ev_setc < #F7, [
    ex_var0d_imm < #FE >
  ] >   ;0F
  ev_goto < &event_script_0E8287 >   ;10
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$703A >
  ] >   ;11
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0609 >
  ] >   ;12
  ev_inc_1 < #96 >   ;13
  ev_inc_1 < #96 >   ;14
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$1509 >
  ] >   ;15
  ev_inc_1 < #96 >   ;16
  ev_inc_1 < #96 >   ;17
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0D00 >
  ] >   ;18
  ev_inc_1 < #96 >   ;19
  ev_inc_1 < #96 >   ;1A
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007F >
  ] >   ;1B
  ev_inc_1 < #96 >   ;1C
  ev_inc_1 < #96 >   ;1D
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$1D01 >
  ] >   ;1E
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0090 >
  ] >   ;1F
  ev_jsr < &event_script_0ED720 >   ;20
  ev_set_5 < #$1701, [
    ex_var0c_imm < #25 >
  ] >   ;21
  ev_jsr < &event_script_0ED390 >   ;22
  ev_set < #FA, [
    ex_var0c_imm < #10 >
  ] >   ;23
]!

event_script_0E8224 [
  ev_setc < #F7, [
    ex_var0d_imm < #FE >
  ] >   ;00
  ev_goto < &event_script_0E8287 >   ;01
  ev_setc < #FA, [
    ex_var0f_imm < #09 >
  ] >   ;02
  ev_goto < &event_script_0E8269 >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$700E >
  ] >   ;04
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$7010 >
  ] >   ;05
  ev_set_1 < #D7, [
    ex_var7f_p4 < #96 >
  ] >   ;06
  ev_set_1 < #D7, [
    ex_var7f_p4 < #98 >   ;00
    ex_sub_v1 < #D7 >   ;01
  ] >   ;07
  ev_copy_4 < #96, [
    ex_var7f_p4 < #98 >
  ] >   ;08
  ev_dec < #FA >   ;09
  ev_call < #$8054, #02 >   ;0A
  ev_set_1 < #FB, [
    ex_var0c_v1 < #FB >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;0B
  ev_setc < #FA, [
    ex_var0c_imm < #09 >
  ] >   ;0C
  ev_jsr < &event_script_0ED8C9 >   ;0D
  ev_goto < &event_script_0E8287 >   ;0E
]!

event_script_0E8269 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$700E >
  ] >   ;00
  ev_set < #B6, [
    ex_var7f_p4 < #96 >   ;00
    ex_div_imm16 < #$0BB8 >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;01
  ev_setc < #B6, [
    ex_var0e_v0 < #FA >
  ] >   ;02
  ev_goto < &event_script_0E8287 >   ;03
  ev_dec < #FA >   ;04
  ev_call < #$8054, #02 >   ;05
]!

event_script_0E8287 [
  ev_set_1 < #C6, [
    ex_var0c_imm16 < #$6650 >
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6640 >
  ] >   ;01
  ev_copy_4 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #96 >   ;04
  ev_copy_4 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;06
]!

event_script_0E82A6 [
  ev_jsr < &event_script_0EC990 >   ;00
  ev_inc < #00 >   ;01
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E82A6 >   ;03
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;04
]!

event_script_0E82BA [
  ev_jsr < &event_script_0EC9D1 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0F >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E95C5 >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0F >   ;00
    ex_and_imm < #E8 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E83B3 >   ;04
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0E >   ;00
    ex_and_imm < #20 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E83C0 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0E >   ;00
    ex_and_imm < #02 >   ;01
  ] >   ;07
  ev_goto < &event_script_0E83B3 >   ;08
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0E >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;09
  ev_goto < &event_script_0E83D5 >   ;0A
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0F >   ;00
    ex_and_imm < #17 >   ;01
  ] >   ;0B
  ev_goto < &event_script_0E95C5 >   ;0C
]!

event_script_0E82F9 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$011E >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$16BE >
  ] >   ;02
  ev_goto < &event_script_0E8324 >   ;03
]!

event_script_0E830C [
  ev_setc < #00, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0E82BA >   ;01
  ev_dec < #00 >   ;02
  ev_jsr < &event_script_0EC9D1 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #0E >   ;00
    ex_and_imm16 < #$FF32 >   ;01
  ] >   ;04
  ev_goto < &event_script_0E830C >   ;05
]!

event_script_0E8324 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6073 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_add_imm16 < #$8000 >   ;01
  ] >   ;03
  ev_copy_3 < #96, [
    ex_var0c_imm < #CC >
  ] >   ;04
  ev_call < #$8034, #02 >   ;05
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$011F >
  ] >   ;06
  ev_jsr < &event_script_0ED720 >   ;07
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$1615 >
  ] >   ;08
  ev_goto < &event_script_0E8359 >   ;09
  ev_goto < &event_script_0E82F9 >   ;0A
]!

event_script_0E8359 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6073 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #75, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_setc < #75, [
    ex_var0c_imm < #FF >
  ] >   ;03
  ev_goto < &event_script_0E8324 >   ;04
]!

event_script_0E836F [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_set_1 < #73, [
    ex_var7f_p4 < #96 >
  ] >   ;01
  ev_jsr < &event_script_0ED035 >   ;02
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_add_imm16 < #$8000 >   ;01
  ] >   ;03
  ev_copy_3 < #96, [
    ex_var0c_imm < #CF >
  ] >   ;04
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;05
  ev_copy_3 < #96, [
    ex_var0c_imm < #CE >
  ] >   ;06
  ev_setc < #73, [
    ex_var0f_imm < #7A >
  ] >   ;07
  ev_copy_3 < #96, [
    ex_var0c_imm < #CD >
  ] >   ;08
  ev_call < #$8034, #02 >   ;09
  ev_jsr < &event_script_0ECD39 >   ;0A
  ev_jsr < &event_script_0ED629 >   ;0B
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6073 >
  ] >   ;0C
  ev_jsr < &event_script_0ECD07 >   ;0D
  ev_copy_3 < #96, [
    ex_var0c_v0 < #75 >
  ] >   ;0E
]!

event_script_0E83B3 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E82BA >   ;02
  ev_goto < &event_script_0E83EA >   ;03
]!

event_script_0E83C0 [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0078 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_copy_4 < #96, [
    ex_var0c_v0 < #00 >
  ] >   ;04
  ev_goto < &event_script_0E83B3 >   ;05
]!

event_script_0E83D5 [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0077 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_copy_4 < #96, [
    ex_var0c_v0 < #00 >
  ] >   ;04
  ev_goto < &event_script_0E83B3 >   ;05
]!

event_script_0E83EA [
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >
]!

event_script_0E83EF [
  ev_jsr < &event_script_0EC9EA >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E84FD >   ;02
  ev_jsr < &event_script_0EC99A >   ;03
  ev_setc < #0C, [
    ex_var0c_imm < #FF >
  ] >   ;04
  ev_goto < &event_script_0E864C >   ;05
  ev_jsr < &event_script_0EC9D1 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0F >   ;00
    ex_and_imm < #F0 >   ;01
  ] >   ;07
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$007F >
  ] >   ;08
  ev_setc_6 < #20, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #20 >   ;01
  ] >   ;09
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$0078 >
  ] >   ;0A
  ev_setc_6 < #10, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;0B
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$0077 >
  ] >   ;0C
  ev_setc_6 < #00, [
    ex_var0c_v1 < #0E >   ;00
    ex_and_imm16 < #$F030 >   ;01
  ] >   ;0D
  ev_goto < &event_script_0E843D >   ;0E
  ev_goto < &event_script_0E84FA >   ;0F
]!

event_script_0E843D [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6022 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6065 >
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_imm < #24 >
  ] >   ;02
  ev_jsr < &event_script_0ECD12 >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #B1 >   ;00
    ex_add_imm16 < #$F460 >   ;01
  ] >   ;04
  ev_set < #AD, [
    ex_var0c_v0 < #24 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_p3 < #96 >   ;02
  ] >   ;05
  ev_setc_6 < #FF, [
    ex_var0f_v0 < #24 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_p3 < #96 >   ;02
  ] >   ;06
  ev_set < #AD, [
    ex_var0c_imm < #FF >
  ] >   ;07
  ev_set < #B3, [
    ex_var0c_rnd < #09 >
  ] >   ;08
  ev_set < #9F, [
    ex_var0c_v0 < #B3 >
  ] >   ;09
  ev_goto < &event_script_0E8485 >   ;0A
]!

event_script_0E847D [
  ev_setc < #9F, [
    ex_var0c_v0 < #B3 >
  ] >   ;00
  ev_goto < &event_script_0E8554 >   ;01
]!

event_script_0E8485 [
  ev_set_1 < #B4, [
    ex_var0c_imm < #28 >   ;00
    ex_add_v0 < #9F >   ;01
    ex_add_imm16 < #$1300 >   ;02
  ] >   ;00
  ev_setc_3 < #B4, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E84A8 >   ;02
  ev_inc < #9F >   ;03
  ev_setc < #9F, [
    ex_var0e_imm < #09 >
  ] >   ;04
  ev_set < #9F, [
    ex_var0c_v0 < #9F >   ;00
    ex_sub_imm < #0A >   ;01
  ] >   ;05
  ev_goto < &event_script_0E847D >   ;06
]!

event_script_0E84A8 [
  ev_set < #73, [
    ex_var0c_v0 < #9F >   ;00
    ex_add_imm < #80 >   ;01
  ] >   ;00
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F350 >   ;00
    ex_add_v0 < #0C >   ;01
  ] >   ;02
  ev_set < #B9, [
    ex_var0c_p3 < #96 >
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #B1 >   ;00
    ex_add_imm16 < #$F450 >   ;01
  ] >   ;04
  ev_setc < #B3, [
    ex_var0e_v0 < #B9 >   ;00
    ex_add_p3 < #96 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E855D >   ;06
  ev_set_1 < #96, [
    ex_var0c_v0 < #9F >   ;00
    ex_add_imm16 < #$133C >   ;01
  ] >   ;07
  ev_jsr < &event_script_0ED713 >   ;08
]!

event_script_0E84DE [
  ev_setc_6 < #00, [
    ex_var0d_p3 < #96 >   ;00
    ex_shl_v0 < #9F >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0E850C >   ;01
]!

event_script_0E84EA [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0E84DE >   ;02
  ev_goto < &event_script_0E855D >   ;03
]!

event_script_0E84F7 [
  ev_jsr < &event_script_0ED035 >
]!

event_script_0E84FA [
  ev_jsr < &event_script_0EC618 >
]!

event_script_0E84FD [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E83EF >   ;02
  ev_goto < &event_script_0E887E >   ;03
]!

event_script_0E850C [
  ev_set < #74, [
    ex_var0c_imm < #07 >   ;00
    ex_sub_v0 < #9F >   ;01
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E180 >   ;05
  ] >   ;01
  ev_setc_3 < #B4, [
    ex_var0d_p3 < #96 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;02
  ev_goto < &event_script_0E84EA >   ;03
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;04
  ev_setc < #B3, [
    ex_var0e_v0 < #AD >
  ] >   ;05
  ev_goto < &event_script_0E84EA >   ;06
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E180 >   ;05
    ex_add_imm < #07 >   ;06
  ] >   ;07
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;08
  ev_goto < &event_script_0E864C >   ;09
]!

event_script_0E8554 [
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$007D >
  ] >   ;00
  ev_goto < &event_script_0E8563 >   ;01
]!

event_script_0E855D [
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$007E >
  ] >
]!

event_script_0E8563 [
  ev_jsr < &event_script_0ED713 >
]!

event_script_0E8566 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1355 >   ;02
  ] >   ;00
  ev_setc_6 < #FF, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_goto < &event_script_0E857B >   ;02
  ev_goto < &event_script_0E858A >   ;03
]!

event_script_0E857B [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_v0 < #67 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E8566 >   ;02
  ev_goto < &event_script_0E84F7 >   ;03
]!

event_script_0E858A [
  ev_jsr < &event_script_0ED713 >   ;00
  ev_set < #B3, [
    ex_var0c_rnd < #FF >   ;00
    ex_subz_v0 < #AD >   ;01
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #67 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_imm16 < #$F470 >   ;02
  ] >   ;02
]!

event_script_0E859E [
  ev_setc_3 < #96, [
    ex_var10_v0 < #B3 >
  ] >   ;00
  ev_goto < &event_script_0E85B4 >   ;01
]!

event_script_0E85A6 [
  ev_inc_1 < #96 >   ;00
  ev_inc < #9F >   ;01
  ev_setc < #9F, [
    ex_var0d_v0 < #67 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E859E >   ;03
]!

event_script_0E85B4 [
  ev_set < #76, [
    ex_var0c_v0 < #9F >   ;00
    ex_add_imm < #07 >   ;01
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1355 >   ;02
  ] >   ;01
  ev_set_1 < #73, [
    ex_var0c_p4 < #96 >
  ] >   ;02
  ev_setc < #73, [
    ex_var0c_imm < #FF >
  ] >   ;03
  ev_goto < &event_script_0E85A6 >   ;04
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$F140 >   ;02
  ] >   ;05
  ev_set_1 < #B4, [
    ex_var0c_p4 < #96 >
  ] >   ;06
  ev_setc < #B4, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0E8633 >   ;08
  ev_set < #B6, [
    ex_randvar_v0 < #74 >
  ] >   ;09
  ev_set < #74, [
    ex_var0c_imm < #00 >
  ] >   ;0A
]!

event_script_0E85F3 [
  ev_set < #B7, [
    ex_var0c_v0 < #74 >   ;00
    ex_mul_imm < #04 >   ;01
  ] >   ;00
  ev_setc < #B6, [
    ex_var0d_v1 < #B4 >   ;00
    ex_shr_v0 < #B7 >   ;01
    ex_and_imm16 < #$000F >   ;02
  ] >   ;01
  ev_goto < &event_script_0E8611 >   ;02
  ev_inc < #74 >   ;03
  ev_setc < #74, [
    ex_var0f_imm < #04 >
  ] >   ;04
  ev_goto < &event_script_0E85F3 >   ;05
]!

event_script_0E8611 [
  ev_setc < #74, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0E8633 >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_sub_imm < #01 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E540 >   ;05
    ex_add_imm < #07 >   ;06
  ] >   ;02
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;03
  ev_goto < &event_script_0E8649 >   ;04
]!

event_script_0E8633 [
  ev_set < #74, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
    ex_add_imm < #07 >   ;03
  ] >   ;01
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;02
]!

event_script_0E8649 [
  ev_goto < &event_script_0E864C >
]!

event_script_0E864C [
  ev_set < #75, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #30 >   ;01
    ex_shr_imm < #04 >   ;02
  ] >   ;01
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6601 >
  ] >   ;02
  ev_jsr < &event_script_0ED629 >   ;03
  ev_setc < #F1, [
    ex_var0c_imm < #01 >
  ] >   ;04
  ev_goto < &event_script_0E84F7 >   ;05
  ev_setc < #F1, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0E86F7 >   ;07
  ev_setc < #B6, [
    ex_var0d_imm < #03 >
  ] >   ;08
  ev_goto < &event_script_0E86A8 >   ;09
  ev_set < #9E, [
    ex_var0c_imm < #00 >
  ] >   ;0A
  ev_set < #C3, [
    ex_var0c_imm < #00 >
  ] >   ;0B
]!

event_script_0E8685 [
  ev_jsr < &event_script_0EC78E >   ;00
  ev_setc < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0E869B >   ;02
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #9E >
  ] >   ;03
  ev_inc_1 < #B4 >   ;04
  ev_inc_1 < #B4 >   ;05
  ev_inc < #C3 >   ;06
]!

event_script_0E869B [
  ev_inc < #9E >   ;00
  ev_setc < #9E, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E8685 >   ;02
  ev_goto < &event_script_0E8772 >   ;03
]!

event_script_0E86A8 [
  ev_set < #9E, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set < #C3, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EC919 >   ;02
]!

event_script_0E86B5 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;00
  ev_jsr < &event_script_0ECCEF >   ;01
  ev_set < #7F, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc < #B6, [
    ex_var10_v0 < #7F >   ;00
    ex_add_v0 < #72 >   ;01
    ex_and_imm < #0F >   ;02
    ex_add_imm < #01 >   ;03
  ] >   ;03
  ev_goto < &event_script_0E86DE >   ;04
]!

event_script_0E86D1 [
  ev_inc < #9E >   ;00
  ev_setc < #9E, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E86B5 >   ;02
  ev_goto < &event_script_0E8772 >   ;03
]!

event_script_0E86DE [
  ev_jsr < &event_script_0EC78E >   ;00
  ev_setc < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0E86D1 >   ;02
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #9E >
  ] >   ;03
  ev_inc_1 < #B4 >   ;04
  ev_inc_1 < #B4 >   ;05
  ev_inc < #C3 >   ;06
  ev_goto < &event_script_0E86D1 >   ;07
]!

event_script_0E86F7 [
  ev_setc < #B6, [
    ex_var0d_imm < #03 >
  ] >   ;00
  ev_goto < &event_script_0E8723 >   ;01
  ev_set < #9E, [
    ex_var0c_imm < #10 >
  ] >   ;02
  ev_set < #C3, [
    ex_var0c_imm < #00 >
  ] >   ;03
]!

event_script_0E8709 [
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #9E >
  ] >   ;00
  ev_inc_1 < #B4 >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C3 >   ;03
  ev_inc < #9E >   ;04
  ev_setc < #9E, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8709 >   ;06
  ev_goto < &event_script_0E8772 >   ;07
]!

event_script_0E8723 [
  ev_set < #9E, [
    ex_var0c_imm < #10 >
  ] >   ;00
  ev_set < #C3, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EC919 >   ;02
]!

event_script_0E8730 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;00
  ev_jsr < &event_script_0ECCEF >   ;01
  ev_set < #7F, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc < #7F, [
    ex_var0e_v0 < #72 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E8755 >   ;04
  ev_setc < #7F, [
    ex_var0d_v0 < #72 >   ;00
    ex_sub_v0 < #B6 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8755 >   ;06
  ev_goto < &event_script_0E8764 >   ;07
]!

event_script_0E8755 [
  ev_inc < #9E >   ;00
  ev_setc < #9E, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E8730 >   ;02
  ev_goto < &event_script_0E8772 >   ;03
]!

event_script_0E8764 [
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #9E >
  ] >   ;00
  ev_inc_1 < #B4 >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C3 >   ;03
  ev_goto < &event_script_0E8755 >   ;04
]!

event_script_0E8772 [
  ev_setc < #C3, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0E8875 >   ;01
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;02
  ev_goto < &event_script_0E8795 >   ;03
  ev_setc < #74, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0E87A9 >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_add_imm16 < #$F4B0 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E87B9 >   ;07
]!

event_script_0E8795 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_imm16 < #$0180 >   ;03
    ex_add_imm16 < #$F4B0 >   ;04
    ex_add_v0 < #74 >   ;05
  ] >   ;00
  ev_goto < &event_script_0E87B9 >   ;01
]!

event_script_0E87A9 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_sub_imm < #01 >   ;03
    ex_add_imm < #80 >   ;04
    ex_add_imm16 < #$F4B0 >   ;05
  ] >
]!

event_script_0E87B9 [
  ev_setc_6 < #00, [
    ex_var0c_p3 < #96 >
  ] >   ;00
  ev_goto < &event_script_0E87C9 >   ;01
  ev_setc_6 < #01, [
    ex_var0c_p3 < #96 >
  ] >   ;02
  ev_goto < &event_script_0E87E9 >   ;03
]!

event_script_0E87C9 [
  ev_set < #B3, [
    ex_var0c_v0 < #C3 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;00
  ev_set < #B3, [
    ex_randvar_v0 < #B3 >   ;00
    ex_mul_imm < #02 >   ;01
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6601 >   ;00
    ex_add_v0 < #B3 >   ;01
  ] >   ;02
  ev_set < #75, [
    ex_var7f_p3 < #96 >   ;00
    ex_or_v0 < #75 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E84F7 >   ;04
]!

event_script_0E87E9 [
  ev_set < #9E, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6600 >
  ] >   ;01
]!

event_script_0E87F4 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #9E >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6601 >   ;02
  ] >   ;00
  ev_set_1 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$600E >   ;02
  ] >   ;01
  ev_set < #B6, [
    ex_var7f_p4 < #98 >   ;00
    ex_div_imm < #05 >   ;01
  ] >   ;02
  ev_copy_3 < #B4, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;03
  ev_inc_1 < #B4 >   ;04
  ev_inc_1 < #B4 >   ;05
  ev_inc < #9E >   ;06
  ev_setc < #9E, [
    ex_var0d_v0 < #C3 >
  ] >   ;07
  ev_goto < &event_script_0E87F4 >   ;08
  ev_set < #BC, [
    ex_var0c_imm < #01 >
  ] >   ;09
  ev_set_1 < #BD, [
    ex_var0c_imm16 < #$6600 >
  ] >   ;0A
]!

event_script_0E8830 [
  ev_set_1 < #BF, [
    ex_var0c_v0 < #BC >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6600 >   ;02
  ] >   ;00
  ev_set < #B7, [
    ex_var7f_p3 < #BD >
  ] >   ;01
  ev_set < #B8, [
    ex_var7f_p3 < #BF >
  ] >   ;02
  ev_setc < #B7, [
    ex_var0e_v0 < #B8 >
  ] >   ;03
  ev_goto < &event_script_0E885B >   ;04
  ev_set_1 < #C1, [
    ex_var7f_p4 < #BD >
  ] >   ;05
  ev_copy_4 < #BD, [
    ex_var7f_p4 < #BF >
  ] >   ;06
  ev_copy_4 < #BF, [
    ex_var0c_v1 < #C1 >
  ] >   ;07
]!

event_script_0E885B [
  ev_inc < #BC >   ;00
  ev_setc < #BC, [
    ex_var0d_v0 < #C3 >
  ] >   ;01
  ev_goto < &event_script_0E8830 >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6601 >
  ] >   ;03
  ev_set < #75, [
    ex_var7f_p3 < #96 >   ;00
    ex_or_v0 < #75 >   ;01
  ] >   ;04
  ev_goto < &event_script_0E84F7 >   ;05
]!

event_script_0E8875 [
  ev_set_1 < #73, [
    ex_var0c_imm16 < #$007E >
  ] >   ;00
  ev_goto < &event_script_0E84FA >   ;01
]!

event_script_0E887E [
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6620 >
  ] >   ;01
]!

event_script_0E8889 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6021 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #23, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_copy_3 < #B4, [
    ex_var0c_rnd < #14 >   ;00
    ex_add_v0 < #23 >   ;01
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6640 >
  ] >   ;04
  ev_setc_7 < #$0001, [
    ex_var7f_p4 < #96 >   ;00
    ex_shr_v0 < #00 >   ;01
    ex_and_imm16 < #$0001 >   ;02
  ] >   ;05
  ev_copy_3 < #B4, [
    ex_var0c_imm < #FF >
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6644 >
  ] >   ;07
  ev_setc_7 < #$0001, [
    ex_var7f_p4 < #96 >   ;00
    ex_shr_v0 < #00 >   ;01
    ex_and_imm16 < #$0001 >   ;02
  ] >   ;08
  ev_copy_3 < #B4, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_inc_1 < #B4 >   ;0A
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #00 >
  ] >   ;0B
  ev_inc_1 < #B4 >   ;0C
  ev_inc < #00 >   ;0D
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;0E
  ev_goto < &event_script_0E8889 >   ;0F
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;10
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6600 >
  ] >   ;11
]!

event_script_0E88E8 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6021 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #23, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_copy_3 < #B4, [
    ex_randvar_v0 < #23 >   ;00
    ex_add_v0 < #23 >   ;01
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6642 >
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #00 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;05
  ev_setc_7 < #$0001, [
    ex_var7f_p4 < #96 >   ;00
    ex_shr_v0 < #B6 >   ;01
    ex_and_imm16 < #$0001 >   ;02
  ] >   ;06
  ev_copy_3 < #B4, [
    ex_var0c_imm < #FF >
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6646 >
  ] >   ;08
  ev_setc_7 < #$0001, [
    ex_var7f_p4 < #96 >   ;00
    ex_shr_v0 < #B6 >   ;01
    ex_and_imm16 < #$0001 >   ;02
  ] >   ;09
  ev_copy_3 < #B4, [
    ex_var0c_imm < #00 >
  ] >   ;0A
  ev_inc_1 < #B4 >   ;0B
  ev_copy_3 < #B4, [
    ex_var0c_v0 < #00 >
  ] >   ;0C
  ev_inc_1 < #B4 >   ;0D
  ev_inc < #00 >   ;0E
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;0F
  ev_goto < &event_script_0E88E8 >   ;10
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6620 >
  ] >   ;11
  ev_set < #B6, [
    ex_var0c_v0 < #01 >
  ] >   ;12
  ev_jsr < &event_script_0ECE70 >   ;13
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6600 >
  ] >   ;14
  ev_set < #B6, [
    ex_var0c_v0 < #AE >
  ] >   ;15
  ev_jsr < &event_script_0ECE70 >   ;16
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;17
  ev_set < #9E, [
    ex_var0c_imm < #00 >
  ] >   ;18
  ev_set < #C5, [
    ex_var0c_imm < #00 >
  ] >   ;19
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6650 >
  ] >   ;1A
]!

event_script_0E8976 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6620 >   ;02
  ] >   ;00
  ev_set < #23, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_v0 < #9E >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6600 >   ;02
  ] >   ;02
  ev_set < #81, [
    ex_var7f_p3 < #98 >
  ] >   ;03
  ev_setc < #23, [
    ex_var10_v0 < #81 >
  ] >   ;04
  ev_goto < &event_script_0E899F >   ;05
  ev_goto < &event_script_0E89C6 >   ;06
]!

event_script_0E899F [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6621 >   ;02
  ] >   ;00
  ev_copy_3 < #B4, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C5 >   ;03
  ev_inc < #00 >   ;04
  ev_setc < #00, [
    ex_var10_v0 < #01 >
  ] >   ;05
  ev_goto < &event_script_0E89ED >   ;06
  ev_copy_3 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_add_imm < #05 >   ;01
  ] >   ;07
  ev_goto < &event_script_0E8976 >   ;08
]!

event_script_0E89C6 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #9E >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6601 >   ;02
  ] >   ;00
  ev_copy_3 < #B4, [
    ex_var7f_p3 < #98 >
  ] >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C5 >   ;03
  ev_inc < #9E >   ;04
  ev_setc < #9E, [
    ex_var10_v0 < #AE >
  ] >   ;05
  ev_goto < &event_script_0E8A0D >   ;06
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #05 >   ;01
  ] >   ;07
  ev_goto < &event_script_0E8976 >   ;08
]!

event_script_0E89ED [
  ev_set_1 < #98, [
    ex_var0c_v0 < #9E >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6601 >   ;02
  ] >   ;00
  ev_copy_3 < #B4, [
    ex_var7f_p3 < #98 >
  ] >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C5 >   ;03
  ev_inc < #9E >   ;04
  ev_setc < #9E, [
    ex_var0d_v0 < #AE >
  ] >   ;05
  ev_goto < &event_script_0E89ED >   ;06
  ev_goto < &event_script_0E8A2A >   ;07
]!

event_script_0E8A0D [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6621 >   ;02
  ] >   ;00
  ev_copy_3 < #B4, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_inc < #C5 >   ;03
  ev_inc < #00 >   ;04
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;05
  ev_goto < &event_script_0E8A0D >   ;06
]!

event_script_0E8A2A [
  ev_set < #F1, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #ED, [
    ex_var0c_imm16 < #$8000 >
  ] >   ;01
  ev_set_1 < #EF, [
    ex_var0c_imm16 < #$801F >
  ] >   ;02
  ev_jsr < &event_script_0ED2C1 >   ;03
  ev_setc_1 < #C6, [
    ex_var10_imm16 < #$6650 >   ;00
    ex_add_v0 < #C5 >   ;01
  ] >   ;04
  ev_goto < &event_script_0E8CF5 >   ;05
  ev_set < #00, [
    ex_var7f_p3 < #C6 >
  ] >   ;06
  ev_inc_1 < #C6 >   ;07
  ev_jsr < &event_script_0EC9EA >   ;08
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E8A2A >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;0B
  ev_jsr < &event_script_0ECD07 >   ;0C
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;0D
  ev_jsr < &event_script_0ED725 >   ;0E
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$607A >
  ] >   ;0F
  ev_set < #B6, [
    ex_var0c_imm < #02 >
  ] >   ;10
  ev_jsr < &event_script_0ECD12 >   ;11
  ev_jsr < &event_script_0ECD39 >   ;12
  ev_setc_6 < #00, [
    ex_var0d_v0 < #75 >   ;00
    ex_and_imm < #C0 >   ;01
  ] >   ;13
  ev_goto < &event_script_0E8B18 >   ;14
  ev_setc < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;15
  ev_goto < &event_script_0E8B18 >   ;16
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #16 >   ;01
  ] >   ;17
  ev_goto < &event_script_0E8AA5 >   ;18
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_xor_imm < #10 >   ;01
  ] >   ;19
  ev_goto < &event_script_0E8ADD >   ;1A
]!

event_script_0E8AA5 [
  ev_set < #9E, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;00
  ev_jsr < &event_script_0EC5B4 >   ;01
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0E8ADD >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #30 >   ;01
    ex_shr_imm < #04 >   ;02
  ] >   ;04
  ev_setc < #B6, [
    ex_var0c_imm < #03 >
  ] >   ;05
  ev_goto < &event_script_0E8B18 >   ;06
  ev_jsr < &event_script_0EC928 >   ;07
  ev_setc < #B6, [
    ex_var10_v0 < #72 >   ;00
    ex_xor_v0 < #7F >   ;01
    ex_shr_imm < #04 >   ;02
    ex_add_v0 < #72 >   ;03
    ex_add_v0 < #7F >   ;04
    ex_and_imm < #0F >   ;05
  ] >   ;08
  ev_goto < &event_script_0E8B18 >   ;09
]!

event_script_0E8ADD [
  ev_set < #9E, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >
]!

event_script_0E8AE4 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;00
  ev_jsr < &event_script_0ECCEF >   ;01
  ev_set < #7F, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #7F >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;03
  ev_goto < &event_script_0E8B13 >   ;04
  ev_jsr < &event_script_0EC5B4 >   ;05
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0E8B13 >   ;07
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_or_v0 < #9E >   ;02
  ] >   ;08
  ev_goto < &event_script_0E8B18 >   ;09
]!

event_script_0E8B13 [
  ev_inc < #9E >   ;00
  ev_goto < &event_script_0E8AE4 >   ;01
]!

event_script_0E8B18 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1348 >   ;02
  ] >   ;00
  ev_set < #D5, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0E >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E8B3A >   ;03
  ev_jsr < &event_script_0ED263 >   ;04
  ev_jsr < &event_script_0ED2D1 >   ;05
  ev_jsr < &event_script_0ED2EE >   ;06
]!

event_script_0E8B3A [
  ev_set_1 < #9C, [
    ex_var0c_v0 < #D2 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$97F5 >   ;02
  ] >   ;00
  ev_set_1 < #9C, [
    ex_var0c_p4 < #9C >
  ] >   ;01
  ev_jtable < #9C >   ;02
  ev_jsr < &event_script_0ECE2A >   ;03
  ev_setc < #00, [
    ex_var0c_imm < #FF >
  ] >   ;04
  ev_goto < &event_script_0E8A2A >   ;05
  ev_setc < #73, [
    ex_var0d_imm < #80 >
  ] >   ;06
  ev_goto < &event_script_0E8B92 >   ;07
  ev_jsr < &event_script_0ED837 >   ;08
  ev_setc < #00, [
    ex_var10_imm < #10 >
  ] >   ;09
  ev_goto < &event_script_0E8C4F >   ;0A
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;0B
  ev_goto < &event_script_0E8C4F >   ;0C
  ev_set_1 < #96, [
    ex_var0c_imm < #28 >   ;00
    ex_mul_v0 < #00 >   ;01
  ] >   ;0D
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$6700 >   ;02
    ex_add_imm < #09 >   ;03
    ex_add_v1 < #96 >   ;04
  ] >   ;0E
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;0F
  ev_goto < &event_script_0E8C19 >   ;10
]!

event_script_0E8B92 [
  ev_setc < #00, [
    ex_var10_imm < #10 >
  ] >   ;00
  ev_goto < &event_script_0E8C4F >   ;01
  ev_setc < #73, [
    ex_var10_imm < #7F >
  ] >   ;02
  ev_goto < &event_script_0E8C19 >   ;03
  ev_setc < #74, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0E8BD6 >   ;05
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E8C4F >   ;07
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #28 >   ;01
    ex_add_v0 < #76 >   ;02
    ex_add_imm16 < #$6700 >   ;03
    ex_add_imm < #14 >   ;04
  ] >   ;08
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;09
  ev_setc_6 < #40, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;0A
  ev_goto < &event_script_0E8BF0 >   ;0B
  ev_goto < &event_script_0E8C19 >   ;0C
]!

event_script_0E8BD6 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6064 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;02
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E8C19 >   ;04
]!

event_script_0E8BF0 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6046 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;02
  ev_set < #B6, [
    ex_var7f_p3 < #96 >
  ] >   ;03
  ev_setc < #B6, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0E8C19 >   ;05
  ev_dec_1 < #96 >   ;06
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;07
]!

event_script_0E8C19 [
  ev_setc < #CE, [
    ex_var0c_imm < #FF >
  ] >   ;00
  ev_goto < &event_script_0E8C4F >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #28 >   ;01
    ex_add_v0 < #CE >   ;02
    ex_add_imm16 < #$6700 >   ;03
  ] >   ;02
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;03
  ev_setc < #CF, [
    ex_var0c_imm < #FF >
  ] >   ;04
  ev_goto < &event_script_0E8C4F >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #28 >   ;01
    ex_add_v0 < #CF >   ;02
    ex_add_imm16 < #$6700 >   ;03
  ] >   ;06
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;07
]!

event_script_0E8C4F [
  ev_setc < #AF, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0E8C62 >   ;01
  ev_setc < #B0, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0E8C99 >   ;03
  ev_goto < &event_script_0E8A2A >   ;04
]!

event_script_0E8C62 [
  ev_setc_6 < #02, [
    ex_varabs_v0 < #$10B5 >
  ] >   ;00
  ev_goto < &event_script_0E8FA8 >   ;01
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #04 >
  ] >   ;02
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BB >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E8FA8 >   ;04
]!
---------------------------------------------

event_script_2nd_0E [
  ev_set_5 < #$1701, [
    ex_var0c_imm < #12 >
  ] >   ;00
  ev_jsr < &event_script_0ED390 >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0102 >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_set_5 < #$1700, [
    ex_var0c_imm < #F0 >
  ] >   ;04
  ev_call < #$8100, #00 >   ;05
]!

event_script_0E8C99 [
  ev_set_5 < #$1700, [
    ex_var0c_imm < #F0 >
  ] >   ;00
  ev_call < #$8004, #04 >   ;01
  ev_set_5 < #$1701, [
    ex_var0c_imm < #1D >
  ] >   ;02
  ev_jsr < &event_script_0ED390 >   ;03
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #01 >
  ] >   ;04
  ev_set_5 < #$15F2, [
    ex_var0c_imm < #01 >
  ] >   ;05
  ev_setc_6 < #03, [
    ex_varabs_v0 < #$10BC >
  ] >   ;06
  ev_set_5 < #$15F2, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_setc < #F7, [
    ex_var0d_imm < #FE >
  ] >   ;08
  ev_goto < &event_script_0E8FA8 >   ;09
  ev_jsr < &event_script_0EC5AE >   ;0A
]!

event_script_0E8CCF [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$600C >   ;02
  ] >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_copy_4 < #96, [
    ex_var0c_imm < #01 >
  ] >   ;04
  ev_inc < #BB >   ;05
  ev_setc < #BB, [
    ex_var0d_v0 < #01 >
  ] >   ;06
  ev_goto < &event_script_0E8CCF >   ;07
  ev_goto < &event_script_0E8FA8 >   ;08
]!

event_script_0E8CF5 [
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0E8CFA [
  ev_jsr < &event_script_0EC9EA >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E8D48 >   ;02
  ev_jsr < &event_script_0EC9D1 >   ;03
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #04 >   ;01
  ] >   ;04
  ev_goto < &event_script_0E8D48 >   ;05
  ev_set < #B3, [
    ex_var0c_rnd < #64 >
  ] >   ;06
  ev_setc < #B3, [
    ex_var0f_imm < #28 >
  ] >   ;07
  ev_goto < &event_script_0E8D48 >   ;08
  ev_jsr < &event_script_0EC55A >   ;09
  ev_set_1 < #D7, [
    ex_var0c_v1 < #12 >   ;00
    ex_div_imm < #08 >   ;01
  ] >   ;0A
  ev_jsr < &event_script_0EC569 >   ;0B
  ev_set_1 < #10, [
    ex_var0c_v1 < #10 >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;0C
  ev_copy_4 < #96, [
    ex_var0c_v1 < #10 >
  ] >   ;0D
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;0E
  ev_jsr < &event_script_0ECE18 >   ;0F
  ev_setc_1 < #10, [
    ex_var0c_imm < #00 >
  ] >   ;10
  ev_jsr < &event_script_0EC6F4 >   ;11
]!

event_script_0E8D48 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E8CFA >   ;02
  ev_setc < #00, [
    ex_var0d_imm < #10 >
  ] >   ;03
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;04
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8CFA >   ;06
  ev_call < #$9821, #00 >   ;07
  ev_jsr < &event_script_0ED030 >   ;08
  ev_setc < #AF, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E8C62 >   ;0A
  ev_setc < #B0, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_goto < &event_script_0E8C99 >   ;0C
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;0D
]!

event_script_0E8D82 [
  ev_jsr < &event_script_0EC9EA >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E8DDB >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$607A >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_set_1 < #7C, [
    ex_var7f_p4 < #96 >
  ] >   ;05
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7C >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E8DDB >   ;07
  ev_set < #B3, [
    ex_var0c_rnd < #64 >
  ] >   ;08
  ev_setc < #B3, [
    ex_var0f_imm < #14 >
  ] >   ;09
  ev_goto < &event_script_0E8DDB >   ;0A
  ev_jsr < &event_script_0EC55A >   ;0B
  ev_set_1 < #D7, [
    ex_var0c_v1 < #12 >   ;00
    ex_div_imm < #08 >   ;01
  ] >   ;0C
  ev_jsr < &event_script_0EC569 >   ;0D
  ev_set_1 < #10, [
    ex_var0c_v1 < #10 >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;0E
  ev_copy_4 < #96, [
    ex_var0c_v1 < #10 >
  ] >   ;0F
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;10
  ev_jsr < &event_script_0ECE18 >   ;11
  ev_setc_1 < #10, [
    ex_var0c_imm < #00 >
  ] >   ;12
  ev_jsr < &event_script_0EC6F4 >   ;13
]!

event_script_0E8DDB [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E8D82 >   ;02
  ev_setc < #00, [
    ex_var0d_imm < #10 >
  ] >   ;03
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;04
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8D82 >   ;06
  ev_call < #$9821, #00 >   ;07
  ev_jsr < &event_script_0ED030 >   ;08
  ev_setc < #AF, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E8C62 >   ;0A
  ev_setc < #B0, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_goto < &event_script_0E8C99 >   ;0C
  ev_setc < #DA, [
    ex_var0c_imm < #00 >
  ] >   ;0D
  ev_goto < &event_script_0E8ED6 >   ;0E
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;0F
]!

event_script_0E8E1D [
  ev_jsr < &event_script_0EC9EA >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E8EA1 >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606A >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_set < #6C, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #6C >   ;00
    ex_and_v0 < #DA >   ;01
  ] >   ;07
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;08
  ev_setc_6 < #00, [
    ex_var0d_v0 < #6C >   ;00
    ex_and_imm < #AA >   ;01
  ] >   ;09
  ev_goto < &event_script_0E8E62 >   ;0A
  ev_setc_6 < #00, [
    ex_var0d_v0 < #6C >   ;00
    ex_shl_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;0B
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_goto < &event_script_0E8E70 >   ;0D
]!

event_script_0E8E62 [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #6C >   ;00
    ex_shr_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;01
]!

event_script_0E8E70 [
  ev_setc < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0E8EA1 >   ;01
  ev_jsr < &event_script_0EC55A >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v1 < #12 >   ;00
    ex_div_imm < #10 >   ;01
  ] >   ;03
  ev_jsr < &event_script_0EC569 >   ;04
  ev_set_1 < #10, [
    ex_var0c_v1 < #10 >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;05
  ev_copy_4 < #96, [
    ex_var0c_v1 < #10 >
  ] >   ;06
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;07
  ev_jsr < &event_script_0ECE18 >   ;08
  ev_setc_1 < #10, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_jsr < &event_script_0EC6F4 >   ;0A
]!

event_script_0E8EA1 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E8E1D >   ;02
  ev_setc < #00, [
    ex_var0d_imm < #10 >
  ] >   ;03
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;04
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8E1D >   ;06
  ev_call < #$9821, #00 >   ;07
  ev_jsr < &event_script_0ED030 >   ;08
  ev_setc < #AF, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E8C62 >   ;0A
  ev_setc < #B0, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_goto < &event_script_0E8C99 >   ;0C
]!

event_script_0E8ED6 [
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0E8EDB [
  ev_jsr < &event_script_0EC9EA >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E8F34 >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6069 >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_set < #6B, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_setc_6 < #00, [
    ex_var0c_v0 < #6B >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E8F34 >   ;07
  ev_jsr < &event_script_0EC55A >   ;08
  ev_set_1 < #D7, [
    ex_var0c_v1 < #12 >   ;00
    ex_div_imm < #10 >   ;01
  ] >   ;09
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;0A
  ev_jsr < &event_script_0ECD07 >   ;0B
  ev_setc_6 < #00, [
    ex_var7f_p3 < #96 >
  ] >   ;0C
  ev_goto < &event_script_0E8F31 >   ;0D
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6075 >
  ] >   ;0E
  ev_jsr < &event_script_0ECD07 >   ;0F
  ev_set < #77, [
    ex_var7f_p3 < #96 >
  ] >   ;10
  ev_setc_6 < #03, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;11
  ev_goto < &event_script_0E8F59 >   ;12
]!

event_script_0E8F31 [
  ev_jsr < &event_script_0E8F69 >
]!

event_script_0E8F34 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0E8EDB >   ;02
  ev_setc < #00, [
    ex_var0d_imm < #10 >
  ] >   ;03
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;04
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E8EDB >   ;06
  ev_call < #$9821, #00 >   ;07
  ev_goto < &event_script_0E8224 >   ;08
]!

event_script_0E8F59 [
  ev_set_1 < #D7, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #05 >   ;03
    ex_add_v1 < #D7 >   ;04
  ] >   ;00
  ev_goto < &event_script_0E8F31 >   ;01
]!

event_script_0E8F69 [
  ev_jsr < &event_script_0EC569 >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #10 >
  ] >   ;01
  ev_setc_1 < #12, [
    ex_var0f_v1 < #10 >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E8FA0 >   ;03
  ev_set_1 < #10, [
    ex_var0c_v1 < #10 >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;04
]!

event_script_0E8F82 [
  ev_set_1 < #D7, [
    ex_var0c_v1 < #10 >   ;00
    ex_subz_v1 < #B4 >   ;01
    ex_or_imm16 < #$8000 >   ;02
  ] >   ;00
  ev_copy_4 < #96, [
    ex_var0c_v1 < #10 >
  ] >   ;01
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_return <  >   ;03
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;04
  ev_jsr < &event_script_0ECE18 >   ;05
  ev_return <  >   ;06
]!

event_script_0E8FA0 [
  ev_set_1 < #10, [
    ex_var0c_v1 < #12 >
  ] >   ;00
  ev_goto < &event_script_0E8F82 >   ;01
]!

event_script_0E8FA8 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$8000 >
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_imm < #3A >
  ] >   ;01
  ev_call < #$8034, #02 >   ;02
  ev_copy_3 < #96, [
    ex_var0c_imm < #40 >
  ] >   ;03
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600A >
  ] >   ;05
  ev_set < #B6, [
    ex_var7f_p3 < #96 >
  ] >   ;06
  ev_set < #D6, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_setc < #B6, [
    ex_var10_imm < #40 >
  ] >   ;08
  ev_set < #D6, [
    ex_var0c_imm < #01 >
  ] >   ;09
]!

event_script_0E8FDB [
  ev_call < #$8034, #02 >   ;00
  ev_setc < #00, [
    ex_var0c_imm < #06 >
  ] >   ;01
  ev_goto < &event_script_0E94BD >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_setc_6 < #08, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;05
  ev_goto < &event_script_0E9507 >   ;06
]!

event_script_0E8FFA [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6044 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600D >
  ] >   ;03
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6074 >
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_imm < #0F >
  ] >   ;05
  ev_jsr < &event_script_0ECD12 >   ;06
  ev_setc < #D6, [
    ex_var0c_imm < #01 >
  ] >   ;07
  ev_goto < &event_script_0E9368 >   ;08
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0F >   ;00
    ex_and_imm < #E0 >   ;01
  ] >   ;09
  ev_goto < &event_script_0E9368 >   ;0A
  ev_setc < #72, [
    ex_var10_imm < #03 >
  ] >   ;0B
  ev_set < #72, [
    ex_var0c_imm < #02 >
  ] >   ;0C
  ev_set_5 < #$1293, [
    ex_var0c_v0 < #72 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm < #09 >   ;02
  ] >   ;0D
  ev_set_5 < #$1294, [
    ex_var0c_v0 < #00 >   ;00
    ex_add_imm < #09 >   ;01
    ex_div_imm < #02 >   ;02
    ex_add_v0 < #00 >   ;03
  ] >   ;0E
]!

event_script_0E9050 [
  ev_set < #BB, [
    ex_var0c_imm < #03 >
  ] >   ;00
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E912D >   ;02
  ev_jsr < &event_script_0EC5AE >   ;03
  ev_jsr < &event_script_0ECA28 >   ;04
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F730 >
  ] >   ;05
  ev_set < #B6, [
    ex_var0c_v0 < #21 >   ;00
    ex_div_p3 < #96 >   ;01
    ex_subz_v0 < #B1 >   ;02
  ] >   ;06
  ev_jsr < &event_script_0ECA44 >   ;07
  ev_set < #B7, [
    ex_var0c_v0 < #B1 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_mul_v0 < #B8 >   ;03
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F731 >
  ] >   ;09
  ev_set < #B8, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v1 < #12 >   ;01
    ex_div_p3 < #96 >   ;02
  ] >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F680 >
  ] >   ;0B
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;0C
  ev_setc < #B3, [
    ex_var0e_p3 < #96 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_subz_v0 < #B8 >   ;02
  ] >   ;0D
  ev_goto < &event_script_0E910D >   ;0E
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F732 >
  ] >   ;0F
  ev_set_1 < #B7, [
    ex_var0c_p4 < #96 >
  ] >   ;10
  ev_set < #B6, [
    ex_randvar_v0 < #B8 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;11
  ev_set_1 < #12, [
    ex_var0c_v1 < #12 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;12
  ev_setc_1 < #12, [
    ex_var0f_imm16 < #$03E7 >
  ] >   ;13
  ev_goto < &event_script_0E90E2 >   ;14
  ev_set < #B6, [
    ex_var0c_imm16 < #$03E7 >   ;00
    ex_subz_v1 < #12 >   ;01
  ] >   ;15
  ev_set_1 < #12, [
    ex_var0c_imm16 < #$03E7 >
  ] >   ;16
  ev_setc < #B6, [
    ex_var0c_imm < #00 >
  ] >   ;17
  ev_goto < &event_script_0E910D >   ;18
]!

event_script_0E90E2 [
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0010 >   ;02
  ] >   ;00
  ev_set_4 < #96, [
    ex_var0c_v1 < #12 >
  ] >   ;01
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;02
  ev_goto < &event_script_0E910D >   ;03
  ev_set_1 < #DD, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$FF00 >   ;02
  ] >   ;04
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0114 >
  ] >   ;05
  ev_jsr < &event_script_0ED6AA >   ;06
]!

event_script_0E910D [
  ev_set < #B6, [
    ex_var0c_v0 < #15 >   ;00
    ex_add_v0 < #16 >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0E9438 >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #15 >
  ] >   ;02
  ev_jsr < &event_script_0E9438 >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #17 >   ;00
    ex_add_v0 < #16 >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;04
  ev_jsr < &event_script_0E9438 >   ;05
]!

event_script_0E912D [
  ev_set < #B6, [
    ex_var0c_v0 < #16 >
  ] >   ;00
  ev_jsr < &event_script_0E9438 >   ;01
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E9368 >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #17 >
  ] >   ;04
  ev_jsr < &event_script_0E9438 >   ;05
  ev_set < #B6, [
    ex_var0c_v0 < #17 >   ;00
    ex_add_v0 < #15 >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;06
  ev_jsr < &event_script_0E9438 >   ;07
  ev_set < #B8, [
    ex_var0c_v0 < #15 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;08
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
  ] >   ;09
  ev_set < #B8, [
    ex_var0c_v0 < #16 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;0A
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;0B
  ev_set < #B8, [
    ex_var0c_v0 < #17 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;0C
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;0D
  ev_set < #B6, [
    ex_var0c_imm < #36 >   ;00
    ex_sub_v0 < #B6 >   ;01
    ex_div_imm < #06 >   ;02
  ] >   ;0E
  ev_jsr < &event_script_0E9438 >   ;0F
  ev_set < #B8, [
    ex_var0c_v0 < #15 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;10
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
  ] >   ;11
  ev_set < #B8, [
    ex_var0c_v0 < #16 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;12
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;13
  ev_set < #B8, [
    ex_var0c_v0 < #17 >   ;00
    ex_sub_imm < #03 >   ;01
  ] >   ;14
  ev_set < #B6, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_v0 < #B8 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;15
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_imm < #06 >   ;01
  ] >   ;16
  ev_jsr < &event_script_0E9438 >   ;17
  ev_set < #BB, [
    ex_var0c_imm < #09 >
  ] >   ;18
]!

event_script_0E91CA [
  ev_jsr < &event_script_0ECA28 >   ;00
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E9256 >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0027 >   ;02
    ex_add_v0 < #BB >   ;03
  ] >   ;03
  ev_setc_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0E9256 >   ;05
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F735 >
  ] >   ;06
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;07
  ev_set < #B6, [
    ex_var0c_v0 < #1D >   ;00
    ex_div_v0 < #B6 >   ;01
    ex_subz_v0 < #B1 >   ;02
  ] >   ;08
  ev_jsr < &event_script_0ECA44 >   ;09
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v0 < #B1 >   ;02
    ex_add_v0 < #B6 >   ;03
    ex_mul_v0 < #B8 >   ;04
  ] >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F736 >
  ] >   ;0B
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;0C
  ev_set < #B8, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_p3 < #98 >   ;01
    ex_div_v0 < #B6 >   ;02
  ] >   ;0D
  ev_jsr < &event_script_0ECA52 >   ;0E
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;0F
  ev_setc < #B3, [
    ex_var0e_p3 < #96 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_subz_v0 < #B8 >   ;02
  ] >   ;10
  ev_goto < &event_script_0E9256 >   ;11
  ev_jsr < &event_script_0ED7C8 >   ;12
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;13
  ev_goto < &event_script_0E9256 >   ;14
  ev_set_1 < #D7, [
    ex_var0c_v0 < #BB >   ;00
    ex_sub_imm < #09 >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm < #3F >   ;03
  ] >   ;15
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0112 >
  ] >   ;16
  ev_jsr < &event_script_0ED6AA >   ;17
]!

event_script_0E9256 [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #13 >
  ] >   ;01
  ev_goto < &event_script_0E91CA >   ;02
  ev_goto < &event_script_0E9263 >   ;03
]!

event_script_0E9263 [
  ev_set < #BB, [
    ex_var0c_imm < #14 >
  ] >
]!

event_script_0E9268 [
  ev_jsr < &event_script_0ECA28 >   ;00
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E935E >   ;02
  ev_set_1 < #9A, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$131F >   ;02
  ] >   ;03
  ev_set_1 < #B4, [
    ex_var0c_p4 < #9A >
  ] >   ;04
  ev_setc < #B4, [
    ex_var10_imm < #40 >
  ] >   ;05
  ev_goto < &event_script_0E935E >   ;06
  ev_set < #B6, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_set < #B8, [
    ex_var0c_v0 < #B4 >   ;00
    ex_div_imm < #04 >   ;01
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$1355 >
  ] >   ;09
]!

event_script_0E929C [
  ev_setc < #B8, [
    ex_var0c_p3 < #96 >   ;00
    ex_div_imm < #04 >   ;01
  ] >   ;00
  ev_goto < &event_script_0E9429 >   ;01
  ev_inc < #96 >   ;02
]!

event_script_0E92A8 [
  ev_inc < #96 >   ;00
  ev_setc < #96, [
    ex_var0f_imm < #64 >
  ] >   ;01
  ev_goto < &event_script_0E929C >   ;02
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_subz_v0 < #B5 >   ;01
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F6F0 >   ;00
    ex_add_v0 < #B4 >   ;01
  ] >   ;04
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_div_imm < #02 >   ;01
    ex_add_v0 < #B1 >   ;02
    ex_add_v0 < #B6 >   ;03
    ex_mul_p3 < #96 >   ;04
  ] >   ;05
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$F737 >
  ] >   ;06
  ev_set < #B8, [
    ex_var0c_p3 < #98 >
  ] >   ;07
  ev_set < #B8, [
    ex_var0c_v0 < #B5 >   ;00
    ex_mul_p3 < #96 >   ;01
    ex_mul_imm < #0A >   ;02
    ex_div_v0 < #B8 >   ;03
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F6B0 >   ;00
    ex_add_v0 < #B4 >   ;01
  ] >   ;09
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;0A
  ev_setc < #46, [
    ex_var10_imm < #64 >
  ] >   ;0B
  ev_set < #B3, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_setc < #B3, [
    ex_var0e_p3 < #96 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_subz_v0 < #B8 >   ;02
  ] >   ;0D
  ev_goto < &event_script_0E935E >   ;0E
  ev_set < #B7, [
    ex_var0c_v0 < #B5 >
  ] >   ;0F
  ev_inc < #B7 >   ;10
  ev_setc < #B7, [
    ex_var0e_imm < #0F >
  ] >   ;11
  ev_set < #B7, [
    ex_var0c_imm < #0F >
  ] >   ;12
  ev_setc < #B7, [
    ex_var0c_v0 < #B5 >
  ] >   ;13
  ev_goto < &event_script_0E935E >   ;14
  ev_inc_1 < #9A >   ;15
  ev_set_3 < #9A, [
    ex_var0c_v0 < #B7 >
  ] >   ;16
  ev_set < #46, [
    ex_var0c_imm < #00 >
  ] >   ;17
  ev_set_1 < #98, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0063 >   ;02
  ] >   ;18
  ev_set_3 < #98, [
    ex_var0c_v0 < #B7 >   ;00
    ex_div_imm < #02 >   ;01
    ex_add_p3 < #98 >   ;02
  ] >   ;19
  ev_jsr < &event_script_0ED7C8 >   ;1A
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;1B
  ev_goto < &event_script_0E935E >   ;1C
  ev_set_1 < #DD, [
    ex_var0c_v0 < #B4 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;1D
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0113 >
  ] >   ;1E
  ev_jsr < &event_script_0ED6AA >   ;1F
]!

event_script_0E935E [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #22 >
  ] >   ;01
  ev_goto < &event_script_0E9268 >   ;02
]!

event_script_0E9368 [
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0044 >   ;02
  ] >   ;00
  ev_set_3 < #96, [
    ex_var0c_v0 < #46 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$1347 >
  ] >   ;03
]!

event_script_0E937F [
  ev_setc_6 < #76, [
    ex_var0f_p3 < #96 >   ;00
    ex_and_imm < #7F >   ;01
  ] >   ;00
  ev_goto < &event_script_0E938E >   ;01
  ev_set_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;02
]!

event_script_0E938E [
  ev_setc_1 < #98, [
    ex_var0c_imm16 < #$1363 >
  ] >   ;00
  ev_goto < &event_script_0E93A2 >   ;01
  ev_inc_1 < #96 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #98 >   ;04
  ev_inc_1 < #98 >   ;05
  ev_goto < &event_script_0E937F >   ;06
]!

event_script_0E93A2 [
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;00
  ev_goto < &event_script_0E941C >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$000D >   ;02
  ] >   ;02
  ev_set_3 < #96, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #C0 >   ;01
  ] >   ;03
  ev_inc_1 < #96 >   ;04
  ev_setc_1 < #10, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_set_1 < #10, [
    ex_var0c_imm < #01 >
  ] >   ;06
  ev_set_4 < #96, [
    ex_var0c_v1 < #10 >
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0026 >   ;02
  ] >   ;08
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$1328 >
  ] >   ;09
]!

event_script_0E93DC [
  ev_set_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;00
  ev_setc_1 < #98, [
    ex_var0c_imm16 < #$1330 >
  ] >   ;01
  ev_goto < &event_script_0E93F5 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #96 >   ;04
  ev_inc_1 < #98 >   ;05
  ev_inc_1 < #98 >   ;06
  ev_goto < &event_script_0E93DC >   ;07
]!

event_script_0E93F5 [
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0064 >   ;02
  ] >   ;00
  ev_set_3 < #96, [
    ex_var0c_v0 < #66 >
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0071 >   ;02
  ] >   ;02
  ev_set_4 < #96, [
    ex_var0c_v1 < #73 >
  ] >   ;03
  ev_inc_1 < #96 >   ;04
  ev_inc_1 < #96 >   ;05
  ev_set_4 < #96, [
    ex_var0c_v1 < #75 >
  ] >   ;06
]!

event_script_0E941C [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0f_imm < #06 >
  ] >   ;01
  ev_goto < &event_script_0E8FDB >   ;02
  ev_goto < &event_script_0E9523 >   ;03
]!

event_script_0E9429 [
  ev_inc_1 < #96 >   ;00
  ev_setc_3 < #96, [
    ex_var0e_v0 < #B6 >
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;02
  ev_goto < &event_script_0E92A8 >   ;03
]!

event_script_0E9438 [
  ev_inc < #BB >   ;00
  ev_jsr < &event_script_0ECA28 >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$1317 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ECA44 >   ;03
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v0 < #B1 >   ;02
    ex_add_v0 < #B6 >   ;03
    ex_subz_imm < #03 >   ;04
    ex_mul_v0 < #B8 >   ;05
  ] >   ;04
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F734 >
  ] >   ;05
  ev_set < #B8, [
    ex_var0c_v0 < #B8 >   ;00
    ex_mul_p3 < #98 >   ;01
    ex_mul_imm < #0A >   ;02
    ex_div_p3 < #96 >   ;03
  ] >   ;06
  ev_jsr < &event_script_0ECA52 >   ;07
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;08
  ev_setc < #B3, [
    ex_var0e_p3 < #96 >   ;00
    ex_add_v0 < #B7 >   ;01
    ex_subz_v0 < #B8 >   ;02
  ] >   ;09
  ev_goto < &event_script_0EC78D >   ;0A
  ev_set_1 < #98, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_v0 < #BB >   ;02
    ex_add_imm16 < #$0015 >   ;03
  ] >   ;0B
  ev_set_1 < #96, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #08 >   ;01
  ] >   ;0C
  ev_set < #B6, [
    ex_var0c_p3 < #96 >   ;00
    ex_sub_p3 < #98 >   ;01
  ] >   ;0D
  ev_jsr < &event_script_0ED7C8 >   ;0E
  ev_set_3 < #96, [
    ex_var0c_p3 < #98 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;0F
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;10
  ev_goto < &event_script_0EC78D >   ;11
  ev_set_1 < #DD, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$FF00 >   ;02
  ] >   ;12
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0114 >
  ] >   ;13
  ev_jsr < &event_script_0ED6AA >   ;14
  ev_return <  >   ;15
]!

event_script_0E94BD [
  ev_set_1 < #B4, [
    ex_varabs_v1 < #$1123 >   ;00
    ex_div_imm < #16 >   ;01
    ex_mul_imm < #16 >   ;02
  ] >   ;00
  ev_set < #00, [
    ex_varabs_v1 < #$1123 >   ;00
    ex_sub_v1 < #B4 >   ;01
    ex_add_imm < #06 >   ;02
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0044 >   ;02
  ] >   ;02
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$000D >   ;02
  ] >   ;04
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$130F >
  ] >   ;05
]!

event_script_0E94F2 [
  ev_set_3 < #C1, [
    ex_var0c_p3 < #96 >
  ] >   ;00
  ev_inc_1 < #C1 >   ;01
  ev_inc_1 < #96 >   ;02
  ev_setc_1 < #C1, [
    ex_var0f_imm16 < #$1376 >
  ] >   ;03
  ev_goto < &event_script_0E94F2 >   ;04
  ev_goto < &event_script_0E9050 >   ;05
]!

event_script_0E9507 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6000 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_mirror_down_4 < #96 >   ;02
  ev_set_1 < #96, [
    ex_add_imm16 < #$600D >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_copy_3 < #96, [
    ex_var0c_imm < #20 >
  ] >   ;05
  ev_goto < &event_script_0E8FFA >   ;06
]!

event_script_0E9523 [
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$10B5 >   ;00
    ex_and_imm < #06 >   ;01
  ] >   ;00
  ev_goto < &event_script_0E9531 >   ;01
  ev_goto < &event_script_0E95AA >   ;02
]!

event_script_0E9531 [
  ev_setc < #F7, [
    ex_var0d_imm < #FE >
  ] >   ;00
  ev_goto < &event_script_0E9560 >   ;01
  ev_set_5 < #$1700, [
    ex_var0c_imm < #81 >
  ] >   ;02
  ev_set_5 < #$1701, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_call < #$8004, #04 >   ;04
  ev_set_5 < #$1880, [
    ex_varabs_v0 < #$1880 >   ;00
    ex_or_imm < #20 >   ;01
  ] >   ;05
  ev_call < #$8004, #02 >   ;06
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0091 >
  ] >   ;07
  ev_jsr < &event_script_0ED720 >   ;08
]!

event_script_0E9560 [
  ev_set < #00, [
    ex_var0c_imm < #10 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_imm < #00 >
  ] >   ;01
]!

event_script_0E956A [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600A >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set_1 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm16 < #$F740 >   ;01
  ] >   ;02
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;03
  ev_set_1 < #B4, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_add_v1 < #B4 >   ;02
  ] >   ;04
  ev_inc < #00 >   ;05
  ev_setc < #00, [
    ex_var0d_v0 < #AE >   ;00
    ex_add_imm < #10 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E956A >   ;07
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0104 >
  ] >   ;08
  ev_jsr < &event_script_0ED720 >   ;09
  ev_set_1 < #D7, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_v1 < #B4 >   ;01
  ] >   ;0A
  ev_jsr < &event_script_0ED6BE >   ;0B
]!

event_script_0E95AA [
  ev_set_5 < #$1701, [
    ex_varabs_v0 < #$1121 >
  ] >   ;00
  ev_set_5 < #$1880, [
    ex_varabs_v0 < #$1880 >   ;00
    ex_or_imm < #20 >   ;01
  ] >   ;01
  ev_call < #$8004, #02 >   ;02
  ev_set_5 < #$10BB, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0E95C5 [
  ev_setc_6 < #10, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;00
  ev_goto < &event_script_0E96A4 >   ;01
  ev_setc_6 < #01, [
    ex_var0c_v0 < #0F >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;02
  ev_goto < &event_script_0E96F0 >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$601E >
  ] >   ;04
  ev_jsr < &event_script_0ECD07 >   ;05
  ev_set < #20, [
    ex_var7f_p3 < #96 >
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6022 >
  ] >   ;07
  ev_jsr < &event_script_0ECD07 >   ;08
  ev_set < #24, [
    ex_var7f_p3 < #96 >
  ] >   ;09
  ev_setc < #20, [
    ex_var0e_v0 < #24 >
  ] >   ;0A
  ev_goto < &event_script_0E96A4 >   ;0B
  ev_set < #73, [
    ex_var0c_rnd < #09 >
  ] >   ;0C
]!

event_script_0E9602 [
  ev_inc < #73 >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6026 >   ;00
    ex_add_v0 < #73 >   ;01
  ] >   ;01
  ev_setc_1 < #96, [
    ex_var0e_imm16 < #$602F >
  ] >   ;02
  ev_goto < &event_script_0E9698 >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_setc_6 < #00, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_goto < &event_script_0E9602 >   ;06
  ev_set < #B6, [
    ex_var7f_p3 < #96 >
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #14 >   ;01
  ] >   ;08
  ev_set < #B7, [
    ex_var7f_p3 < #96 >
  ] >   ;09
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;0A
  ev_goto < &event_script_0E9698 >   ;0B
  ev_set < #B7, [
    ex_randvar_v0 < #B7 >
  ] >   ;0C
  ev_set < #9F, [
    ex_var0c_imm < #07 >
  ] >   ;0D
]!

event_script_0E9643 [
  ev_setc_6 < #01, [
    ex_var0c_v0 < #B7 >   ;00
    ex_shr_v0 < #9F >   ;01
    ex_and_imm < #01 >   ;02
  ] >   ;00
  ev_goto < &event_script_0E965C >   ;01
]!

event_script_0E964F [
  ev_dec < #9F >   ;00
  ev_setc < #9F, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E9643 >   ;02
  ev_goto < &event_script_0E9698 >   ;03
]!

event_script_0E965C [
  ev_set < #74, [
    ex_var0c_v0 < #9F >
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_mul_imm < #0C >   ;03
    ex_add_imm16 < #$E180 >   ;04
  ] >   ;01
  ev_setc < #B6, [
    ex_var0d_p3 < #96 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;02
  ev_goto < &event_script_0E964F >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_mul_imm < #0C >   ;03
    ex_add_imm16 < #$E180 >   ;04
    ex_add_imm < #07 >   ;05
  ] >   ;04
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;05
  ev_set < #73, [
    ex_var0c_v0 < #73 >   ;00
    ex_add_imm < #80 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E97D8 >   ;07
]!

event_script_0E9698 [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007E >
  ] >   ;01
  ev_goto < &event_script_0E836F >   ;02
]!

event_script_0E96A4 [
  ev_set < #BB, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0E96A9 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6053 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_setc_6 < #FF, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_goto < &event_script_0E96E3 >   ;03
  ev_set < #73, [
    ex_var7f_p3 < #96 >
  ] >   ;04
  ev_set < #74, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_set < #76, [
    ex_var0c_v0 < #BB >   ;00
    ex_add_imm < #07 >   ;01
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
    ex_add_imm < #07 >   ;03
  ] >   ;07
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;08
  ev_goto < &event_script_0E97D8 >   ;09
]!

event_script_0E96E3 [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0E96A9 >   ;02
  ev_goto < &event_script_0E9698 >   ;03
]!

event_script_0E96F0 [
  ev_set < #B3, [
    ex_var0c_rnd < #17 >
  ] >   ;00
  ev_setc < #B3, [
    ex_var0f_imm < #09 >
  ] >   ;01
  ev_goto < &event_script_0E974D >   ;02
  ev_setc < #B3, [
    ex_var0c_imm < #0A >
  ] >   ;03
  ev_goto < &event_script_0E9698 >   ;04
  ev_set < #76, [
    ex_var0c_v0 < #B3 >   ;00
    ex_sub_imm < #0B >   ;01
  ] >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1347 >   ;02
  ] >   ;06
  ev_set < #73, [
    ex_var0c_p3 < #96 >
  ] >   ;07
  ev_set < #74, [
    ex_var0c_imm < #00 >
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
  ] >   ;09
  ev_set < #C9, [
    ex_var0c_p3 < #96 >
  ] >   ;0A
  ev_setc_6 < #00, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;0B
  ev_goto < &event_script_0E97CC >   ;0C
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
    ex_add_imm < #07 >   ;03
  ] >   ;0D
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;0E
  ev_goto < &event_script_0E97D8 >   ;0F
]!

event_script_0E974D [
  ev_set < #73, [
    ex_var0c_v0 < #B3 >
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$7326 >   ;00
    ex_add_v0 < #73 >   ;01
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0c_p3 < #96 >
  ] >   ;02
  ev_goto < &event_script_0E97CC >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$733A >   ;00
    ex_add_v0 < #73 >   ;01
  ] >   ;04
  ev_setc_6 < #00, [
    ex_var0c_p3 < #96 >
  ] >   ;05
  ev_goto < &event_script_0E97CC >   ;06
  ev_jsr < &event_script_0ED713 >   ;07
]!

event_script_0E9775 [
  ev_setc_6 < #00, [
    ex_var0d_p3 < #96 >   ;00
    ex_shl_v0 < #9F >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0E978E >   ;01
]!

event_script_0E9781 [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0E9775 >   ;02
  ev_goto < &event_script_0E97CC >   ;03
]!

event_script_0E978E [
  ev_set < #74, [
    ex_var0c_imm < #07 >   ;00
    ex_sub_v0 < #9F >   ;01
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_mul_imm < #0C >   ;03
    ex_add_imm16 < #$E180 >   ;04
  ] >   ;01
  ev_setc < #B6, [
    ex_var0d_p3 < #96 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;02
  ev_goto < &event_script_0E9781 >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_mul_imm < #0C >   ;03
    ex_add_imm16 < #$E180 >   ;04
    ex_add_imm < #07 >   ;05
  ] >   ;04
  ev_set < #D0, [
    ex_var0c_p3 < #96 >
  ] >   ;05
  ev_set < #73, [
    ex_var0c_v0 < #73 >   ;00
    ex_add_imm < #80 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E97D8 >   ;07
]!

event_script_0E97CC [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007F >
  ] >   ;01
  ev_goto < &event_script_0E836F >   ;02
]!

event_script_0E97D8 [
  ev_jsr < &event_script_0ED629 >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_copy_4 < #96, [
    ex_var0c_v1 < #73 >
  ] >   ;03
  ev_inc_1 < #96 >   ;04
  ev_inc_1 < #96 >   ;05
  ev_copy_4 < #96, [
    ex_var0c_v1 < #75 >
  ] >   ;06
  ev_goto < &event_script_0E836F >   ;07
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_jump_table [
  &event_script_0EAE43   ;00
  &event_script_0EAE5C   ;01
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

binary_0E97F9 [
  &event_script_0EAE76   ;00
  &event_script_0EAE9F   ;01
  &event_script_0EAEA0   ;02
  &event_script_0EAEA1   ;03
  &event_script_0E9E50   ;04
  &event_script_0E98A1   ;05
  &event_script_0E9972   ;06
  &event_script_0E999E   ;07
  &event_script_0E99FE   ;08
  &event_script_0E9A21   ;09
  &event_script_0E9ACD   ;0A
  &event_script_0E9ACE   ;0B
  &event_script_0E9AD4   ;0C
  &event_script_0E9B23   ;0D
  &event_script_0E9B29   ;0E
  &event_script_0E9B4B   ;0F
  &event_script_0E9B69   ;10
  &event_script_0E9B87   ;11
  &event_script_0E9C2C   ;12
  &event_script_0E9DC7   ;13
  &event_script_0E9DDC   ;14
  &event_script_0E9DEF   ;15
  &event_script_0E9EC2   ;16
  &event_script_0E9EF9   ;17
  &event_script_0E9F2A   ;18
  &event_script_0E9F35   ;19
  &event_script_0E9F4B   ;1A
  &event_script_0E9F73   ;1B
  &event_script_0E9F97   ;1C
  &event_script_0E9FA9   ;1D
  &event_script_0EA072   ;1E
  &event_script_0EA081   ;1F
  &event_script_0EA09C   ;20
  &event_script_0EA0E4   ;21
  &event_script_0EA13C   ;22
  &event_script_0EA176   ;23
  &event_script_0EA1C0   ;24
  &event_script_0EA21C   ;25
  &event_script_0EA289   ;26
  &event_script_0EA29C   ;27
  &event_script_0EA2B8   ;28
  &event_script_0EA2E7   ;29
  &event_script_0EA321   ;2A
  &event_script_0EA378   ;2B
  &event_script_0EA587   ;2C
  &event_script_0EA5FF   ;2D
  &event_script_0EA658   ;2E
  &event_script_0EA6B6   ;2F
  &event_script_0EA712   ;30
  &event_script_0EA77E   ;31
  &event_script_0EA7E6   ;32
  &event_script_0EA816   ;33
  &event_script_0EA87C   ;34
  &event_script_0EA8EC   ;35
  &event_script_0EA93A   ;36
  &event_script_0EA9AA   ;37
  &event_script_0EAA22   ;38
  &event_script_0EAAA6   ;39
  &event_script_0EAB6A   ;3A
  &event_script_0EAB9A   ;3B
  &event_script_0EABB5   ;3C
  &event_script_0EABE4   ;3D
  &event_script_0EAC1E   ;3E
  &event_script_0EAC4D   ;3F
  &event_script_0EACDA   ;40
  &event_script_0EAD27   ;41
  &event_script_0EAD79   ;42
  &event_script_0EAF2A   ;43
  &event_script_0EAF57   ;44
  &event_script_0EAF86   ;45
  &event_script_0EAFB5   ;46
  &event_script_0EAFBD   ;47
  &event_script_0EAFDF   ;48
  &event_script_0EB029   ;49
  &event_script_0EB035   ;4A
  &event_script_0EB04A   ;4B
  &event_script_0EB31C   ;4C
  &event_script_0EB33B   ;4D
  &event_script_0EB35C   ;4E
  &event_script_0EB3AC   ;4F
  &event_script_0EB3E3   ;50
  &event_script_0EB44B   ;51
  &event_script_0EB466   ;52
  &binary_0EBCCD   ;53
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Content dump and the script command map".

event_script_0E98A1 [
  ev_jsr < &event_script_0ED7E6 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0EB1D5 >   ;02
  ev_jsr < &event_script_0EC629 >   ;03
  ev_jsr < &event_script_0ED15D >   ;04
]!

event_script_0E98B2 [
  ev_jsr < &event_script_0EC655 >   ;00
  ev_jsr < &event_script_0ECD98 >   ;01
  ev_jsr < &event_script_0EC668 >   ;02
  ev_jsr < &event_script_0EC7E2 >   ;03
  ev_jsr < &event_script_0ED198 >   ;04
  ev_setc < #B3, [
    ex_var0f_v0 < #D6 >
  ] >   ;05
  ev_goto < &event_script_0E98E0 >   ;06
]!

event_script_0E98C9 [
  ev_call < #$8030, #02 >   ;00
  ev_jsr < &event_script_0ECCA4 >   ;01
  ev_set_5 < #$1701, [
    ex_var0c_imm < #B0 >
  ] >   ;02
  ev_jsr < &event_script_0ED36E >   ;03
  ev_call < #$9824, #00 >   ;04
  ev_goto < &event_script_0EB07D >   ;05
]!

event_script_0E98E0 [
  ev_jsr < &event_script_0ED6D1 >
]!

event_script_0E98E3 [
  ev_jsr < &event_script_0ECBF6 >   ;00
  ev_jsr < &event_script_0ED425 >   ;01
  ev_jsr < &event_script_0ECE18 >   ;02
  ev_jsr < &event_script_0ED32C >   ;03
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EB07D >   ;05
  ev_jsr < &event_script_0EC6DA >   ;06
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0E990F >   ;08
  ev_jsr < &event_script_0ED364 >   ;09
  ev_call < #$9821, #00 >   ;0A
]!

event_script_0E9909 [
  ev_jsr < &event_script_0EC6F4 >   ;00
  ev_goto < &event_script_0ED030 >   ;01
]!

event_script_0E990F [
  ev_jsr < &event_script_0EC8E3 >   ;00
  ev_setc < #D1, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E9959 >   ;02
  ev_setc < #CC, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_goto < &event_script_0E9959 >   ;04
  ev_jsr < &event_script_0EC969 >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CB >   ;01
  ] >   ;06
  ev_goto < &event_script_0E9959 >   ;07
  ev_jsr < &event_script_0EC743 >   ;08
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CB >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;09
  ev_goto < &event_script_0E9953 >   ;0A
  ev_jsr < &event_script_0EC725 >   ;0B
  ev_jsr < &event_script_0ED208 >   ;0C
  ev_jsr < &event_script_0ED6F8 >   ;0D
  ev_jsr < &event_script_0EC7E2 >   ;0E
  ev_jsr < &event_script_0ED198 >   ;0F
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;10
  ev_goto < &event_script_0E9959 >   ;11
]!

event_script_0E9953 [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_jsr < &event_script_0ECB87 >   ;01
]!

event_script_0E9959 [
  ev_jsr < &event_script_0ED364 >   ;00
  ev_call < #$9821, #00 >   ;01
  ev_jsr < &event_script_0EC937 >   ;02
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_goto < &event_script_0E9909 >   ;04
  ev_call < #$9824, #00 >   ;05
  ev_goto < &event_script_0EB07D >   ;06
]!

event_script_0E9972 [
  ev_jsr < &event_script_0ED7E6 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0EB1D5 >   ;02
  ev_set < #B6, [
    ex_var0c_v0 < #CA >   ;00
    ex_subz_imm < #05 >   ;01
    ex_mul_imm < #06 >   ;02
  ] >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #22 >   ;00
    ex_subz_v0 < #B6 >   ;01
    ex_mul_imm < #03 >   ;02
  ] >   ;04
  ev_jsr < &event_script_0EC6A6 >   ;05
  ev_set_1 < #B4, [
    ex_var0c_v0 < #8C >   ;00
    ex_mul_imm < #05 >   ;01
    ex_subz_v0 < #B6 >   ;02
  ] >   ;06
  ev_goto < &event_script_0E98E3 >   ;07
]!

event_script_0E999E [
  ev_jsr < &event_script_0ED7E6 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0EB1D5 >   ;02
  ev_jsr < &event_script_0EC629 >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #CA >   ;00
    ex_subz_imm < #07 >   ;01
    ex_mul_imm < #05 >   ;02
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #20 >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;05
  ev_setc < #B6, [
    ex_var0e_imm < #0A >
  ] >   ;06
  ev_set < #B6, [
    ex_var0c_imm < #0A >
  ] >   ;07
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;08
  ev_set < #D6, [
    ex_var0c_imm < #32 >   ;00
    ex_add_v0 < #22 >   ;01
  ] >   ;09
  ev_setc_6 < #80, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;0A
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;0B
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_add_v0 < #D6 >   ;03
  ] >   ;0C
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;0D
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #81 >   ;01
  ] >   ;0E
  ev_goto < &event_script_0E98B2 >   ;0F
]!

event_script_0E99FE [
  ev_jsr < &event_script_0ED7E6 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0EB1D5 >   ;02
  ev_jsr < &event_script_0ED8DE >   ;03
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;04
  ev_goto < &event_script_0E98C9 >   ;05
  ev_jsr < &event_script_0EC6A6 >   ;06
  ev_set_1 < #B4, [
    ex_var0c_v0 < #8C >   ;00
    ex_mul_imm < #03 >   ;01
  ] >   ;07
  ev_goto < &event_script_0E98E3 >   ;08
]!

event_script_0E9A21 [
  ev_jsr < &event_script_0ED7E6 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_goto < &event_script_0EB22C >   ;02
  ev_jsr < &event_script_0EC629 >   ;03
  ev_set < #D6, [
    ex_var0c_imm < #43 >   ;00
    ex_add_v0 < #22 >   ;01
  ] >   ;04
  ev_setc_6 < #80, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;05
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_div_imm < #03 >   ;01
  ] >   ;06
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_subz_v0 < #CA >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_v0 < #D6 >   ;04
  ] >   ;07
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;08
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #81 >   ;01
  ] >   ;09
  ev_jsr < &event_script_0EC655 >   ;0A
  ev_jsr < &event_script_0ECD98 >   ;0B
  ev_jsr < &event_script_0EC668 >   ;0C
  ev_jsr < &event_script_0EC7E2 >   ;0D
  ev_jsr < &event_script_0ED198 >   ;0E
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0F
  ev_goto < &event_script_0E98C9 >   ;10
  ev_jsr < &event_script_0ED6D1 >   ;11
  ev_set < #B6, [
    ex_var0c_imm < #10 >   ;00
    ex_sub_v0 < #D5 >   ;01
  ] >   ;12
  ev_set < #B6, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #D5 >   ;01
    ex_add_imm < #20 >   ;02
  ] >   ;13
  ev_set < #B6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_v0 < #D5 >   ;01
    ex_div_imm < #05 >   ;02
    ex_add_v0 < #D5 >   ;03
    ex_add_v0 < #D5 >   ;04
    ex_add_imm < #04 >   ;05
    ex_mul_v0 < #B6 >   ;06
    ex_div_imm < #20 >   ;07
  ] >   ;14
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_add_v0 < #20 >   ;02
  ] >   ;15
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_subz_v1 < #B4 >   ;01
  ] >   ;16
  ev_jsr < &event_script_0ED425 >   ;17
  ev_jsr < &event_script_0ECE18 >   ;18
  ev_jsr < &event_script_0ED32C >   ;19
  ev_jsr < &event_script_0EC6DA >   ;1A
  ev_jsr < &event_script_0EC8E3 >   ;1B
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;1C
  ev_goto < &event_script_0E990F >   ;1D
  ev_jsr < &event_script_0ED364 >   ;1E
  ev_call < #$9821, #00 >   ;1F
  ev_goto < &event_script_0E9909 >   ;20
]!

event_script_0E9ACD [
  ev_return <  >
]!

event_script_0E9ACE [
  ev_jsr < &event_script_0EB2A6 >   ;00
  ev_goto < &event_script_0E9B41 >   ;01
]!

event_script_0E9AD4 [
  ev_jsr < &event_script_0EC655 >   ;00
  ev_jsr < &event_script_0ECD98 >   ;01
  ev_jsr < &event_script_0EC969 >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;03
  ev_return <  >   ;04
  ev_jsr < &event_script_0EC743 >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E9B0D >   ;07
  ev_jsr < &event_script_0EC716 >   ;08
  ev_jsr < &event_script_0ECCAD >   ;09
  ev_jsr < &event_script_0ED1D9 >   ;0A
  ev_jsr < &event_script_0ED6DC >   ;0B
  ev_jsr < &event_script_0EC7E2 >   ;0C
  ev_jsr < &event_script_0ED198 >   ;0D
  ev_setc < #B3, [
    ex_var0f_v0 < #D6 >
  ] >   ;0E
  ev_goto < &event_script_0E9B0D >   ;0F
  ev_return <  >   ;10
]!

event_script_0E9B0D [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
  ev_jsr < &event_script_0ED364 >   ;02
  ev_jsr < &event_script_0ECB3B >   ;03
  ev_call < #$9824, #00 >   ;04
  ev_jsr < &event_script_0ECF8A >   ;05
  ev_goto < &event_script_0ED030 >   ;06
]!

event_script_0E9B23 [
  ev_jsr < &event_script_0EB26D >   ;00
  ev_goto < &event_script_0EA234 >   ;01
]!

event_script_0E9B29 [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0E9B2C [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EB2A6 >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0E9B2C >   ;05
]!

event_script_0E9B41 [
  ev_jsr < &event_script_0ED364 >   ;00
  ev_call < #$9821, #00 >   ;01
  ev_goto < &event_script_0ED030 >   ;02
]!

event_script_0E9B4B [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
]!

event_script_0E9B51 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EB2A6 >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0E9B51 >   ;05
  ev_goto < &event_script_0E9B41 >   ;06
]!

event_script_0E9B69 [
  ev_jsr < &event_script_0ECC61 >   ;00
  ev_jsr < &event_script_0ED119 >   ;01
]!

event_script_0E9B6F [
  ev_jsr < &event_script_0ED08B >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EB2A6 >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0E9B6F >   ;05
  ev_goto < &event_script_0E9B41 >   ;06
]!

event_script_0E9B87 [
  ev_jsr < &event_script_0EC655 >   ;00
  ev_jsr < &event_script_0ECD98 >   ;01
  ev_jsr < &event_script_0EC76A >   ;02
  ev_setc < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_goto < &event_script_0E9BA0 >   ;04
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_imm < #90 >   ;01
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0E9BA0 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;03
  ev_return <  >   ;04
  ev_jsr < &event_script_0EC743 >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #87 >   ;01
  ] >   ;06
  ev_goto < &event_script_0E9B0D >   ;07
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;08
  ev_goto < &event_script_0E9B0D >   ;09
  ev_jsr < &event_script_0EC716 >   ;0A
  ev_jsr < &event_script_0ECCB6 >   ;0B
  ev_jsr < &event_script_0ED1D9 >   ;0C
  ev_jsr < &event_script_0ED6DC >   ;0D
  ev_jsr < &event_script_0EC7E2 >   ;0E
  ev_jsr < &event_script_0ED198 >   ;0F
  ev_setc < #B3, [
    ex_var0f_v0 < #D6 >
  ] >   ;10
  ev_goto < &event_script_0E9B0D >   ;11
  ev_goto < &event_script_0E9BE7 >   ;12
]!

event_script_0E9BE7 [
  ev_set_1 < #EB, [
    ex_var0c_v0 < #82 >   ;00
    ex_mul_imm < #03 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0EC8B7 >   ;01
  ev_jsr < &event_script_0ECC61 >   ;02
  ev_set < #B6, [
    ex_randvar_v0 < #24 >
  ] >   ;03
  ev_set_1 < #D7, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_subz_v1 < #EB >   ;02
  ] >   ;04
  ev_setc_6 < #10, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;05
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;06
  ev_jsr < &event_script_0ECE18 >   ;07
  ev_jsr < &event_script_0ED32C >   ;08
  ev_jsr < &event_script_0ED364 >   ;09
  ev_call < #$9821, #00 >   ;0A
  ev_jsr < &event_script_0EC6DA >   ;0B
  ev_jsr < &event_script_0EC8E3 >   ;0C
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;0D
  ev_goto < &event_script_0E9909 >   ;0E
  ev_return <  >   ;0F
]!

event_script_0E9C2C [
  ev_jsr < &event_script_0ED837 >   ;00
  ev_jsr < &event_script_0ED725 >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_mirror_up_4 < #96 >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$09E2 >   ;00
    ex_add_imm16 < #$E340 >   ;01
  ] >   ;04
  ev_bank < #1C >   ;05
]!

event_script_0E9C42 [
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;00
  ev_jsr < &event_script_0ED8F3 >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #98 >   ;03
  ev_setc_1 < #96, [
    ex_var0f_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6009 >   ;02
  ] >   ;04
  ev_goto < &event_script_0E9C42 >   ;05
  ev_bank < #1D >   ;06
  ev_jsr < &event_script_0ECCAD >   ;07
  ev_set < #B6, [
    ex_var0c_p3 < #9A >
  ] >   ;08
  ev_set_1 < #8F, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_mul_imm < #05 >   ;02
  ] >   ;09
  ev_set_1 < #8D, [
    ex_var0c_v1 < #8F >
  ] >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600E >
  ] >   ;0B
  ev_jsr < &event_script_0ECD07 >   ;0C
  ev_copy_4 < #96, [
    ex_var0c_v1 < #8D >
  ] >   ;0D
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6010 >
  ] >   ;0E
  ev_jsr < &event_script_0ECD07 >   ;0F
  ev_copy_4 < #96, [
    ex_var0c_v1 < #8F >
  ] >   ;10
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6022 >
  ] >   ;11
  ev_jsr < &event_script_0ECD07 >   ;12
  ev_set < #B6, [
    ex_var7f_p3 < #96 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #0A >   ;02
  ] >   ;13
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6023 >
  ] >   ;14
  ev_jsr < &event_script_0ECD07 >   ;15
  ev_set < #B6, [
    ex_var7f_p3 < #96 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #0A >   ;02
  ] >   ;16
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6026 >
  ] >   ;17
  ev_jsr < &event_script_0ECD07 >   ;18
]!

event_script_0E9CBD [
  ev_copy_3 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_inc_1 < #96 >   ;01
  ev_setc_1 < #96, [
    ex_var0f_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6043 >   ;02
  ] >   ;02
  ev_goto < &event_script_0E9CBD >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #24 >   ;00
    ex_mul_p3 < #9A >   ;01
    ex_div_imm < #80 >   ;02
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #24 >   ;00
    ex_add_p3 < #9A >   ;01
    ex_subz_v0 < #B6 >   ;02
  ] >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$6026 >   ;02
  ] >   ;06
  ev_set < #97, [
    ex_var0c_v0 < #97 >   ;00
    ex_add_v0 < #00 >   ;01
  ] >   ;07
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B6 >
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$6030 >   ;02
  ] >   ;09
  ev_set < #97, [
    ex_var0c_v0 < #97 >   ;00
    ex_add_v0 < #00 >   ;01
  ] >   ;0A
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B6 >
  ] >   ;0B
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #0F >   ;01
    ex_add_imm16 < #$603A >   ;02
  ] >   ;0C
  ev_set < #97, [
    ex_var0c_v0 < #97 >   ;00
    ex_add_v0 < #00 >   ;01
  ] >   ;0D
  ev_copy_3 < #96, [
    ex_randvar_v0 < #B6 >   ;00
    ex_or_imm < #01 >   ;01
    ex_and_v0 < #CC >   ;02
  ] >   ;0E
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6053 >
  ] >   ;0F
  ev_jsr < &event_script_0ECD07 >   ;10
]!

event_script_0E9D33 [
  ev_copy_3 < #96, [
    ex_var0c_imm < #FF >
  ] >   ;00
  ev_inc_1 < #96 >   ;01
  ev_setc_1 < #96, [
    ex_var0f_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6062 >   ;02
  ] >   ;02
  ev_goto < &event_script_0E9D33 >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6053 >
  ] >   ;04
  ev_jsr < &event_script_0ECD07 >   ;05
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0076 >
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6066 >
  ] >   ;07
  ev_jsr < &event_script_0ECD07 >   ;08
  ev_copy_3 < #96, [
    ex_var0c_v0 < #25 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #0A >   ;02
  ] >   ;09
  ev_set_1 < #98, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #10 >   ;01
    ex_mul_imm < #05 >   ;02
    ex_add_imm16 < #$DF01 >   ;03
  ] >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6068 >
  ] >   ;0B
  ev_jsr < &event_script_0ECD07 >   ;0C
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;0D
  ev_jsr < &event_script_0ED8F3 >   ;0E
  ev_inc_1 < #98 >   ;0F
  ev_inc_1 < #98 >   ;10
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606A >
  ] >   ;11
  ev_jsr < &event_script_0ECD07 >   ;12
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;13
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;14
  ev_jsr < &event_script_0ECD07 >   ;15
  ev_copy_3 < #96, [
    ex_var0c_imm < #08 >
  ] >   ;16
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6075 >
  ] >   ;17
  ev_jsr < &event_script_0ECD07 >   ;18
]!

event_script_0E9DAF [
  ev_copy_3 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_inc_1 < #96 >   ;01
  ev_setc_1 < #96, [
    ex_var0f_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6079 >   ;02
  ] >   ;02
  ev_goto < &event_script_0E9DAF >   ;03
  ev_goto < &event_script_0EC913 >   ;04
]!

event_script_0E9DC7 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6077 >   ;03
  ] >   ;00
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CB >
  ] >   ;01
  ev_goto < &event_script_0EC913 >   ;02
]!

event_script_0E9DDC [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6078 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_or_imm < #80 >   ;01
  ] >   ;02
  ev_goto < &event_script_0EC913 >   ;03
]!

event_script_0E9DEF [
  ev_jsr < &event_script_0EC54B >   ;00
  ev_jsr < &event_script_0ECCB6 >   ;01
  ev_set < #BB, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CA >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;02
  ev_set_1 < #B4, [
    ex_var0c_v1 < #7D >   ;00
    ex_and_imm16 < #$0FFF >   ;01
  ] >   ;03
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;04
]!

event_script_0E9E0B [
  ev_setc_7 < #$0001, [
    ex_var0c_v1 < #B4 >   ;00
    ex_shr_v0 < #BC >   ;01
    ex_and_imm16 < #$0001 >   ;02
  ] >   ;00
  ev_goto < &event_script_0E9E34 >   ;01
]!

event_script_0E9E19 [
  ev_inc < #BC >   ;00
  ev_setc < #BC, [
    ex_var0f_imm < #0B >
  ] >   ;01
  ev_goto < &event_script_0E9E0B >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_copy_4 < #98, [
    ex_var0c_v1 < #7D >
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0E9E34 [
  ev_set_1 < #7D, [
    ex_var0c_imm16 < #$0001 >   ;00
    ex_shl_v0 < #BC >   ;01
    ex_xor_v1 < #7D >   ;02
  ] >   ;00
  ev_setc < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0ECA75 >   ;02
  ev_dec < #BB >   ;03
  ev_setc < #BB, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0E9E19 >   ;05
]!

event_script_0E9E50 [
  ev_jsr < &event_script_0EC54B >   ;00
  ev_setc_6 < #08, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_setc_6 < #00, [
    ex_var0c_v1 < #7D >   ;00
    ex_and_imm16 < #$0500 >   ;01
  ] >   ;03
  ev_goto < &event_script_0E9E71 >   ;04
  ev_copy_4 < #98, [
    ex_var7f_p4 < #98 >   ;00
    ex_and_imm16 < #$F5FF >   ;01
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0E9E71 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601F >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #EB, [
    ex_var7f_p4 < #98 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ECC61 >   ;03
  ev_set < #B6, [
    ex_randvar_v0 < #24 >
  ] >   ;04
  ev_set_1 < #D7, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_add_v1 < #EB >   ;02
  ] >   ;05
  ev_jsr < &event_script_0EC578 >   ;06
]!

event_script_0E9E95 [
  ev_jsr < &event_script_0EC587 >   ;00
  ev_jsr < &event_script_0EC596 >   ;01
  ev_set_1 < #D7, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v1 < #8D >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;03
  ev_copy_4 < #98, [
    ex_var0c_v1 < #8D >
  ] >   ;04
  ev_setc_1 < #D7, [
    ex_var0e_imm < #00 >
  ] >   ;05
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_or_imm16 < #$8000 >   ;01
  ] >   ;06
  ev_jsr < &event_script_0ECE18 >   ;07
  ev_jsr < &event_script_0ED32C >   ;08
  ev_goto < &event_script_0E9B41 >   ;09
]!

event_script_0E9EC2 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_set < #B7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CC >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;01
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_shl_imm < #04 >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ED72C >   ;03
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CA >   ;00
    ex_or_v0 < #B7 >   ;01
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CB >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;05
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;06
  ev_jsr < &event_script_0ECCFA >   ;07
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B6 >
  ] >   ;08
  ev_goto < &event_script_0EC913 >   ;09
]!

event_script_0E9EF9 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
]!

event_script_0E9EFF [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0E9F1D >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;04
  ev_goto < &event_script_0E9F1D >   ;05
  ev_jsr < &event_script_0EA1D4 >   ;06
  ev_jsr < &event_script_0ED32C >   ;07
]!

event_script_0E9F1D [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0E9EFF >   ;02
  ev_goto < &event_script_0ED364 >   ;03
]!

event_script_0E9F2A [
  ev_jsr < &event_script_0E9B29 >   ;00
  ev_set < #DA, [
    ex_var0c_v0 < #DA >   ;00
    ex_or_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0E9F35 [
  ev_jsr < &event_script_0E9EC2 >   ;00
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #05 >   ;03
  ] >   ;01
  ev_jsr < &event_script_0E8F69 >   ;02
  ev_call < #$9821, #00 >   ;03
  ev_return <  >   ;04
]!

event_script_0E9F4B [
  ev_jsr < &event_script_0ECCAD >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CA >   ;01
    ex_add_imm < #01 >   ;02
    ex_shl_imm < #04 >   ;03
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6078 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_copy_3 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #0F >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0E9F73 [
  ev_jsr < &event_script_0ECCAD >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CA >   ;01
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6078 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_copy_3 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_add_v0 < #B6 >   ;02
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0E9F97 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_set < #D5, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_imm < #07 >   ;01
  ] >   ;01
  ev_set < #20, [
    ex_var0c_v0 < #24 >
  ] >   ;02
  ev_goto < &event_script_0E9A21 >   ;03
]!

event_script_0E9FA9 [
  ev_jsr < &event_script_0EC54B >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #7D >   ;00
    ex_and_imm < #09 >   ;01
  ] >   ;01
  ev_goto < &event_script_0E9FC4 >   ;02
  ev_jsr < &event_script_0ED837 >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6000 >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_mirror_up_4 < #98 >   ;06
]!

event_script_0E9FC4 [
  ev_jsr < &event_script_0EC578 >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600E >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_copy_4 < #98, [
    ex_var0c_v1 < #8F >
  ] >   ;03
  ev_jsr < &event_script_0EC5AE >   ;04
]!

event_script_0E9FD8 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6030 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #B6, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6026 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B6 >
  ] >   ;05
  ev_inc < #BB >   ;06
  ev_setc < #BB, [
    ex_var0f_imm < #09 >
  ] >   ;07
  ev_goto < &event_script_0E9FD8 >   ;08
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6026 >
  ] >   ;09
  ev_jsr < &event_script_0ECCFA >   ;0A
  ev_copy_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$603A >
  ] >   ;0C
  ev_jsr < &event_script_0ECCFA >   ;0D
  ev_copy_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;0E
  ev_set_1 < #9A, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
  ] >   ;0F
  ev_jsr < &event_script_0ED883 >   ;10
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6068 >
  ] >   ;11
  ev_jsr < &event_script_0ECCFA >   ;12
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CC >
  ] >   ;13
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606A >
  ] >   ;14
  ev_jsr < &event_script_0ECCFA >   ;15
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CB >
  ] >   ;16
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;17
  ev_jsr < &event_script_0ECCFA >   ;18
  ev_copy_3 < #98, [
    ex_var0c_imm < #08 >
  ] >   ;19
  ev_jsr < &event_script_0ED72C >   ;1A
]!

event_script_0EA058 [
  ev_copy_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_inc_1 < #98 >   ;01
  ev_setc_1 < #98, [
    ex_var0f_v1 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6079 >   ;03
  ] >   ;02
  ev_goto < &event_script_0EA058 >   ;03
  ev_goto < &event_script_0EC913 >   ;04
]!

event_script_0EA072 [
  ev_set < #75, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set < #DA, [
    ex_var0c_v0 < #DA >   ;00
    ex_or_v0 < #CB >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC913 >   ;02
]!

event_script_0EA081 [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EA084 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EB26D >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0EA084 >   ;05
  ev_goto < &event_script_0EA234 >   ;06
]!

event_script_0EA09C [
  ev_jsr < &event_script_0ED713 >
]!

event_script_0EA09F [
  ev_set_1 < #9A, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1355 >   ;02
  ] >   ;00
  ev_setc_3 < #9A, [
    ex_var0c_imm < #FF >
  ] >   ;01
  ev_goto < &event_script_0EA0C1 >   ;02
  ev_inc < #9F >   ;03
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;04
  ev_goto < &event_script_0EA09F >   ;05
  ev_set < #C9, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_return <  >   ;07
]!

event_script_0EA0C1 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6053 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var0c_v0 < #CA >
  ] >   ;02
  ev_inc_1 < #96 >   ;03
  ev_jsr < &event_script_0ECCAD >   ;04
  ev_copy_3 < #96, [
    ex_var0c_p3 < #9A >   ;00
    ex_div_v0 < #CB >   ;01
    ex_add_v0 < #CC >   ;02
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0EA0E4 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_div_v0 < #CA >   ;01
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$601E >   ;00
    ex_add_v0 < #CB >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ECD07 >   ;03
  ev_set < #B7, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;04
  ev_setc < #B7, [
    ex_var0e_imm < #80 >
  ] >   ;05
  ev_set < #B7, [
    ex_var0c_imm < #80 >
  ] >   ;06
  ev_set_1 < #D7, [
    ex_var7f_p3 < #96 >
  ] >   ;07
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B7 >
  ] >   ;08
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$FF39 >   ;00
    ex_add_v0 < #CB >   ;01
  ] >   ;09
  ev_jsr < &event_script_0ECE44 >   ;0A
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_subz_v0 < #D7 >   ;01
    ex_or_imm16 < #$8000 >   ;02
  ] >   ;0B
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;0C
  ev_jsr < &event_script_0ECE18 >   ;0D
  ev_call < #$9824, #00 >   ;0E
  ev_call < #$9821, #00 >   ;0F
  ev_goto < &event_script_0EC913 >   ;10
]!

event_script_0EA13C [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EA13F [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA162 >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600B >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_set < #86, [
    ex_var7f_p3 < #98 >
  ] >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v0 < #86 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;06
  ev_jsr < &event_script_0EB2A6 >   ;07
]!

event_script_0EA162 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA13F >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EA176 [
  ev_set < #75, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0EA17B [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600D >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #7E, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #7E >   ;00
    ex_and_imm < #D0 >   ;01
  ] >   ;03
  ev_goto < &event_script_0EA19D >   ;04
  ev_setc_6 < #20, [
    ex_var0c_v0 < #7E >   ;00
    ex_and_imm < #20 >   ;01
  ] >   ;05
  ev_goto < &event_script_0EA1A8 >   ;06
]!

event_script_0EA19D [
  ev_inc < #9E >   ;00
  ev_setc < #9E, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0EA17B >   ;02
  ev_return <  >   ;03
]!

event_script_0EA1A8 [
  ev_copy_3 < #98, [
    ex_var0c_v0 < #7E >   ;00
    ex_or_imm < #10 >   ;01
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6079 >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_copy_3 < #98, [
    ex_var0c_v0 < #00 >
  ] >   ;03
  ev_goto < &event_script_0EC913 >   ;04
]!

event_script_0EA1C0 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_jsr < &event_script_0EA1C9 >   ;01
  ev_goto < &event_script_0EC913 >   ;02
]!

event_script_0EA1C9 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EA1D4 [
  ev_jsr < &event_script_0ED713 >
]!

event_script_0EA1D7 [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #CC >   ;00
    ex_shl_v0 < #9F >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0EA1E6 >   ;01
  ev_goto < &event_script_0EA211 >   ;02
]!

event_script_0EA1E6 [
  ev_set < #D7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_imm < #05 >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6016 >   ;00
    ex_add_v0 < #9F >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_set < #B6, [
    ex_var7f_p3 < #98 >
  ] >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601E >   ;00
    ex_add_v0 < #9F >   ;01
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_subz_v0 < #D7 >   ;01
  ] >   ;06
]!

event_script_0EA211 [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0EA1D7 >   ;02
  ev_return <  >   ;03
]!

event_script_0EA21C [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EA21F [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EA23C >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0EA21F >   ;05
]!

event_script_0EA234 [
  ev_jsr < &event_script_0ED364 >   ;00
  ev_call < #$9824, #00 >   ;01
  ev_return <  >   ;02
]!

event_script_0EA23C [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA283 >   ;05
  ev_jsr < &event_script_0EC716 >   ;06
  ev_jsr < &event_script_0ECCAD >   ;07
  ev_set < #B6, [
    ex_var0c_imm < #00 >
  ] >   ;08
  ev_setc_6 < #10, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;09
  ev_set < #B6, [
    ex_var0c_v0 < #A3 >
  ] >   ;0A
  ev_set < #D6, [
    ex_var0c_p3 < #9A >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #CC >   ;02
    ex_add_v0 < #24 >   ;03
    ex_subz_v0 < #82 >   ;04
    ex_subz_v0 < #B6 >   ;05
  ] >   ;0B
  ev_jsr < &event_script_0ED198 >   ;0C
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0D
  ev_return <  >   ;0E
]!

event_script_0EA283 [
  ev_jsr < &event_script_0EC978 >   ;00
  ev_goto < &event_script_0ED32C >   ;01
]!

event_script_0EA289 [
  ev_jsr < &event_script_0EB2A6 >   ;00
  ev_jsr < &event_script_0E8F69 >   ;01
  ev_jsr < &event_script_0ED32C >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EA29C [
  ev_jsr < &event_script_0EB2A6 >   ;00
  ev_set < #9E, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;01
  ev_jsr < &event_script_0EA23C >   ;02
  ev_jsr < &event_script_0ED32C >   ;03
  ev_jsr < &event_script_0ED364 >   ;04
  ev_call < #$9821, #00 >   ;05
  ev_call < #$9824, #00 >   ;06
  ev_return <  >   ;07
]!

event_script_0EA2B8 [
  ev_jsr < &event_script_0EC587 >   ;00
  ev_jsr < &event_script_0EC578 >   ;01
  ev_setc_1 < #8D, [
    ex_var0c_v1 < #8F >
  ] >   ;02
  ev_return <  >   ;03
  ev_jsr < &event_script_0ECCB6 >   ;04
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_v1 < #8D >   ;01
    ex_div_imm < #80 >   ;02
  ] >   ;05
  ev_jsr < &event_script_0ECE18 >   ;06
  ev_jsr < &event_script_0EC6DA >   ;07
  ev_jsr < &event_script_0EC8E3 >   ;08
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_jsr < &event_script_0EC6F4 >   ;0A
  ev_jsr < &event_script_0ED32C >   ;0B
  ev_goto < &event_script_0E9B41 >   ;0C
]!

event_script_0EA2E7 [
  ev_jsr < &event_script_0ED837 >   ;00
  ev_jsr < &event_script_0ED725 >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_mirror_up_4 < #96 >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6069 >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CC >
  ] >   ;06
  ev_set_1 < #9A, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
  ] >   ;07
  ev_jsr < &event_script_0ED883 >   ;08
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;09
  ev_jsr < &event_script_0ECCFA >   ;0A
  ev_copy_3 < #98, [
    ex_var0c_imm < #09 >
  ] >   ;0B
  ev_set < #DB, [
    ex_var0c_v0 < #01 >
  ] >   ;0C
  ev_goto < &event_script_0EC913 >   ;0D
]!

event_script_0EA321 [
  ev_jsr < &event_script_0ED140 >   ;00
  ev_jsr < &event_script_0ED364 >   ;01
]!

event_script_0EA327 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_setc_6 < #01, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;02
  ev_goto < &event_script_0EA347 >   ;03
]!

event_script_0EA33A [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA327 >   ;02
  ev_goto < &event_script_0ED030 >   ;03
]!

event_script_0EA347 [
  ev_jsr < &event_script_0ED32C >   ;00
  ev_setc < #75, [
    ex_var10_imm < #10 >
  ] >   ;01
  ev_goto < &event_script_0EA365 >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6000 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_mirror_down_4 < #98 >   ;05
  ev_set < #01, [
    ex_var0c_v0 < #DB >
  ] >   ;06
  ev_goto < &event_script_0EA33A >   ;07
]!

event_script_0EA365 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600D >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_copy_3 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_or_imm < #20 >   ;01
  ] >   ;02
  ev_goto < &event_script_0EA33A >   ;03
]!

event_script_0EA378 [
  ev_jsr < &event_script_0ED837 >   ;00
  ev_jsr < &event_script_0ECCB6 >   ;01
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;02
]!

event_script_0EA383 [
  ev_jsr < &event_script_0EC9D1 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #0E >   ;00
    ex_and_imm < #09 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EA3A1 >   ;02
  ev_jsr < &event_script_0ED725 >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_mirror_up_4 < #96 >   ;05
  ev_jsr < &event_script_0EC9D1 >   ;06
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$0000 >
  ] >   ;07
]!

event_script_0EA3A1 [
  ev_inc < #00 >   ;00
  ev_setc < #00, [
    ex_var0d_v0 < #01 >
  ] >   ;01
  ev_goto < &event_script_0EA383 >   ;02
  ev_set_1 < #ED, [
    ex_var0c_imm16 < #$6000 >
  ] >   ;03
  ev_set_1 < #EF, [
    ex_var0c_imm16 < #$607A >
  ] >   ;04
  ev_set < #F1, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_jsr < &event_script_0ED2C1 >   ;06
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_v0 < #CC >   ;01
    ex_add_v0 < #CA >   ;02
  ] >   ;07
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$E340 >   ;02
  ] >   ;08
  ev_jsr < &event_script_0ED725 >   ;09
  ev_bank < #1C >   ;0A
]!

event_script_0EA3D7 [
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;00
  ev_jsr < &event_script_0ED8F3 >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #98 >   ;03
  ev_setc_1 < #96, [
    ex_var0f_imm16 < #$6009 >
  ] >   ;04
  ev_goto < &event_script_0EA3D7 >   ;05
  ev_bank < #1E >   ;06
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B6 >
  ] >   ;07
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A0B >   ;02
  ] >   ;08
  ev_inc_1 < #96 >   ;09
  ev_copy_3 < #96, [
    ex_var0c_p3 < #98 >
  ] >   ;0A
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A08 >   ;02
  ] >   ;0B
  ev_jsr < &event_script_0ED8F3 >   ;0C
  ev_inc_1 < #96 >   ;0D
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;0E
  ev_jsr < &event_script_0ED8F3 >   ;0F
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;10
  ev_jsr < &event_script_0EC5AE >   ;11
]!

event_script_0EA423 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6016 >   ;02
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #BB >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_imm16 < #$8A0C >   ;04
  ] >   ;01
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;02
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #08 >   ;01
  ] >   ;03
  ev_copy_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;04
  ev_inc < #BB >   ;05
  ev_setc < #BB, [
    ex_var0f_imm < #03 >
  ] >   ;06
  ev_goto < &event_script_0EA423 >   ;07
  ev_set_1 < #ED, [
    ex_var0c_imm16 < #$6045 >
  ] >   ;08
  ev_set_1 < #EF, [
    ex_var0c_imm16 < #$6062 >
  ] >   ;09
  ev_set < #F1, [
    ex_var0c_imm < #FF >
  ] >   ;0A
  ev_jsr < &event_script_0ED2C1 >   ;0B
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A14 >   ;02
  ] >   ;0C
  ev_set_1 < #B4, [
    ex_var0c_p4 < #98 >
  ] >   ;0D
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A17 >   ;02
  ] >   ;0E
  ev_jsr < &event_script_0EC5AE >   ;0F
]!

event_script_0EA486 [
  ev_setc < #BB, [
    ex_var10_p3 < #98 >   ;00
    ex_shr_imm < #05 >   ;01
  ] >   ;00
  ev_goto < &event_script_0EA4A8 >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6053 >   ;02
  ] >   ;02
  ev_copy_4 < #96, [
    ex_var0c_p4 < #B4 >
  ] >   ;03
  ev_inc < #BB >   ;04
  ev_inc_1 < #B4 >   ;05
  ev_inc_1 < #B4 >   ;06
  ev_goto < &event_script_0EA486 >   ;07
]!

event_script_0EA4A8 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A17 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0EC5AE >   ;01
]!

event_script_0EA4B5 [
  ev_setc_6 < #00, [
    ex_var0d_p3 < #98 >   ;00
    ex_shl_imm < #03 >   ;01
    ex_shl_v0 < #BB >   ;02
    ex_and_imm < #80 >   ;03
  ] >   ;00
  ev_goto < &event_script_0EA52E >   ;01
]!

event_script_0EA4C3 [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #04 >
  ] >   ;01
  ev_goto < &event_script_0EA4B5 >   ;02
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #10 >   ;01
    ex_add_imm16 < #$8A0A >   ;02
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6066 >
  ] >   ;04
  ev_copy_3 < #96, [
    ex_var0c_p3 < #98 >
  ] >   ;05
  ev_bank < #1D >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;07
  ev_copy_3 < #96, [
    ex_var0c_v0 < #CB >
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6079 >
  ] >   ;09
  ev_copy_3 < #96, [
    ex_var0c_imm < #FF >
  ] >   ;0A
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;0B
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007E >
  ] >   ;0C
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #0A >   ;01
  ] >   ;0D
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007E >
  ] >   ;0E
  ev_set < #DB, [
    ex_var0c_v0 < #01 >
  ] >   ;0F
  ev_set < #01, [
    ex_var0c_imm < #01 >
  ] >   ;10
  ev_jsr < &event_script_0ED364 >   ;11
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;12
  ev_jsr < &event_script_0ECED3 >   ;13
  ev_set < #00, [
    ex_var0c_imm < #FF >
  ] >   ;14
  ev_return <  >   ;15
]!

event_script_0EA52E [
  ev_set < #B7, [
    ex_var0c_p3 < #B4 >
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_setc_6 < #80, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;02
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6026 >   ;02
    ex_add_v0 < #B8 >   ;03
  ] >   ;04
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #7F >   ;01
  ] >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6030 >   ;02
    ex_add_v0 < #B8 >   ;03
  ] >   ;06
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #7F >   ;01
  ] >   ;07
  ev_inc_1 < #B4 >   ;08
  ev_set < #B7, [
    ex_var0c_p3 < #B4 >
  ] >   ;09
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$603A >   ;02
    ex_add_v0 < #B8 >   ;03
  ] >   ;0A
  ev_copy_3 < #96, [
    ex_var0c_v0 < #B7 >
  ] >   ;0B
  ev_inc_1 < #B4 >   ;0C
  ev_goto < &event_script_0EA4C3 >   ;0D
]!

event_script_0EA587 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_div_v0 < #CA >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ED140 >   ;02
]!

event_script_0EA594 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA5EA >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6016 >   ;00
    ex_add_v0 < #CB >   ;01
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_set < #B7, [
    ex_var7f_p3 < #98 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;05
  ev_setc < #B7, [
    ex_var0e_imm < #80 >
  ] >   ;06
  ev_set < #B7, [
    ex_var0c_imm < #80 >
  ] >   ;07
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601E >   ;00
    ex_add_v0 < #CB >   ;01
  ] >   ;08
  ev_jsr < &event_script_0ECCFA >   ;09
  ev_set_1 < #D7, [
    ex_var7f_p3 < #98 >
  ] >   ;0A
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B7 >
  ] >   ;0B
  ev_set_1 < #B4, [
    ex_var0c_v0 < #CB >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm16 < #$FF39 >   ;02
  ] >   ;0C
  ev_jsr < &event_script_0ECE44 >   ;0D
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_subz_v0 < #D7 >   ;01
    ex_or_imm16 < #$8000 >   ;02
  ] >   ;0E
  ev_jsr < &event_script_0ECE18 >   ;0F
]!

event_script_0EA5EA [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA594 >   ;02
  ev_call < #$9824, #00 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0EC913 >   ;05
]!

event_script_0EA5FF [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
]!

event_script_0EA605 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA644 >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #85 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA644 >   ;05
  ev_jsr < &event_script_0EC743 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #87 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA641 >   ;08
  ev_jsr < &event_script_0EC725 >   ;09
  ev_jsr < &event_script_0ED208 >   ;0A
  ev_jsr < &event_script_0ED6F8 >   ;0B
  ev_jsr < &event_script_0EC7E2 >   ;0C
  ev_jsr < &event_script_0ED198 >   ;0D
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0E
  ev_goto < &event_script_0EA644 >   ;0F
]!

event_script_0EA641 [
  ev_jsr < &event_script_0EB29D >
]!

event_script_0EA644 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA605 >   ;02
]!

event_script_0EA64E [
  ev_jsr < &event_script_0ED364 >   ;00
  ev_call < #$9824, #00 >   ;01
  ev_goto < &event_script_0ED030 >   ;02
]!

event_script_0EA658 [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
]!

event_script_0EA65E [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA6A9 >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA6A9 >   ;05
  ev_jsr < &event_script_0EC743 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #87 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA6A3 >   ;08
  ev_jsr < &event_script_0EC716 >   ;09
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #CC >   ;02
    ex_add_v0 < #20 >   ;03
    ex_subz_v0 < #82 >   ;04
    ex_subz_v0 < #B6 >   ;05
  ] >   ;0A
  ev_jsr < &event_script_0EC7E2 >   ;0B
  ev_jsr < &event_script_0ED198 >   ;0C
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0D
  ev_goto < &event_script_0EA6A9 >   ;0E
]!

event_script_0EA6A3 [
  ev_jsr < &event_script_0EC978 >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
]!

event_script_0EA6A9 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA65E >   ;02
  ev_goto < &event_script_0EA234 >   ;03
]!

event_script_0EA6B6 [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EA6B9 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA705 >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA705 >   ;05
  ev_jsr < &event_script_0EC743 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA6FC >   ;08
  ev_jsr < &event_script_0EC716 >   ;09
  ev_jsr < &event_script_0ED1D9 >   ;0A
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #D6 >   ;02
    ex_add_v0 < #27 >   ;03
    ex_subz_v0 < #82 >   ;04
  ] >   ;0B
  ev_jsr < &event_script_0ED198 >   ;0C
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0D
  ev_goto < &event_script_0EA705 >   ;0E
]!

event_script_0EA6FC [
  ev_jsr < &event_script_0ECB3B >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
  ev_jsr < &event_script_0ECF8A >   ;02
]!

event_script_0EA705 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA6B9 >   ;02
  ev_goto < &event_script_0EA64E >   ;03
]!

event_script_0EA712 [
  ev_jsr < &event_script_0ED140 >   ;00
  ev_jsr < &event_script_0ECC01 >   ;01
]!

event_script_0EA718 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA771 >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA771 >   ;05
  ev_jsr < &event_script_0EC743 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA76B >   ;08
  ev_jsr < &event_script_0EA7B1 >   ;09
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;0A
  ev_goto < &event_script_0EA74E >   ;0B
  ev_jsr < &event_script_0EC6F4 >   ;0C
  ev_goto < &event_script_0EA771 >   ;0D
]!

event_script_0EA74E [
  ev_jsr < &event_script_0EC716 >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #CA >   ;02
    ex_add_v0 < #25 >   ;03
    ex_subz_v0 < #82 >   ;04
    ex_subz_v0 < #B6 >   ;05
  ] >   ;01
  ev_jsr < &event_script_0ED198 >   ;02
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;03
  ev_goto < &event_script_0EA771 >   ;04
]!

event_script_0EA76B [
  ev_jsr < &event_script_0EC978 >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
]!

event_script_0EA771 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA718 >   ;02
  ev_goto < &event_script_0EA9E4 >   ;03
]!

event_script_0EA77E [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
  ev_jsr < &event_script_0ECC01 >   ;02
]!

event_script_0EA787 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA79D >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_jsr < &event_script_0EC6F4 >   ;05
]!

event_script_0EA79D [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA787 >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EA7B1 [
  ev_jsr < &event_script_0ED6D1 >   ;00
  ev_set < #B6, [
    ex_randvar_v0 < #20 >
  ] >   ;01
  ev_set_1 < #ED, [
    ex_var0c_v1 < #D7 >
  ] >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_subz_v1 < #B4 >   ;02
  ] >   ;03
  ev_jsr < &event_script_0ECD98 >   ;04
  ev_jsr < &event_script_0ED425 >   ;05
  ev_setc < #CA, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_set_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_jsr < &event_script_0ECE18 >   ;08
  ev_jsr < &event_script_0ED32C >   ;09
  ev_jsr < &event_script_0EC6DA >   ;0A
  ev_set_1 < #D7, [
    ex_var0c_v1 < #ED >
  ] >   ;0B
  ev_return <  >   ;0C
]!

event_script_0EA7E6 [
  ev_jsr < &event_script_0ECC01 >   ;00
  ev_jsr < &event_script_0ED119 >   ;01
]!

event_script_0EA7EC [
  ev_jsr < &event_script_0ED08B >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA802 >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_jsr < &event_script_0EC6F4 >   ;05
]!

event_script_0EA802 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA7EC >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EA816 [
  ev_jsr < &event_script_0EC743 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #87 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EA855 >   ;02
  ev_jsr < &event_script_0ED8DE >   ;03
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;04
  ev_goto < &event_script_0E98C9 >   ;05
  ev_jsr < &event_script_0EC969 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA858 >   ;08
  ev_jsr < &event_script_0EC725 >   ;09
  ev_jsr < &event_script_0ED1D9 >   ;0A
  ev_jsr < &event_script_0ED6F8 >   ;0B
  ev_jsr < &event_script_0EC7E2 >   ;0C
  ev_jsr < &event_script_0ED32C >   ;0D
  ev_jsr < &event_script_0ED198 >   ;0E
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0F
  ev_goto < &event_script_0EA858 >   ;10
]!

event_script_0EA855 [
  ev_goto < &event_script_0EB1ED >
]!

event_script_0EA858 [
  ev_jsr < &event_script_0ED6D1 >   ;00
  ev_jsr < &event_script_0ECBF6 >   ;01
  ev_jsr < &event_script_0ED425 >   ;02
  ev_jsr < &event_script_0ECE18 >   ;03
  ev_jsr < &event_script_0ED364 >   ;04
  ev_call < #$9821, #00 >   ;05
  ev_jsr < &event_script_0EC6DA >   ;06
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0E9909 >   ;08
]!

event_script_0EA876 [
  ev_jsr < &event_script_0EC8E3 >   ;00
  ev_goto < &event_script_0EB07D >   ;01
]!

event_script_0EA87C [
  ev_jsr < &event_script_0EC743 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CB >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EA8B8 >   ;02
  ev_jsr < &event_script_0ED8DE >   ;03
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;04
  ev_goto < &event_script_0E98C9 >   ;05
  ev_jsr < &event_script_0EC969 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CB >   ;01
  ] >   ;07
  ev_goto < &event_script_0EA8CB >   ;08
  ev_jsr < &event_script_0EC725 >   ;09
  ev_jsr < &event_script_0ED1D9 >   ;0A
  ev_jsr < &event_script_0ED6F8 >   ;0B
  ev_jsr < &event_script_0EC7E2 >   ;0C
  ev_jsr < &event_script_0ED198 >   ;0D
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0E
  ev_goto < &event_script_0EA8CB >   ;0F
]!

event_script_0EA8B8 [
  ev_jsr < &event_script_0ECB3B >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
  ev_jsr < &event_script_0ED364 >   ;02
  ev_call < #$9824, #00 >   ;03
  ev_jsr < &event_script_0ECF8A >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EA8CB [
  ev_jsr < &event_script_0ED6D1 >   ;00
  ev_jsr < &event_script_0ECBF6 >   ;01
  ev_jsr < &event_script_0ED425 >   ;02
  ev_jsr < &event_script_0ECE18 >   ;03
  ev_jsr < &event_script_0ED364 >   ;04
  ev_call < #$9821, #00 >   ;05
  ev_jsr < &event_script_0EC6DA >   ;06
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0EA876 >   ;08
  ev_goto < &event_script_0E9909 >   ;09
]!

event_script_0EA8EC [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
]!

event_script_0EA8F2 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EA90A >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0EA8F2 >   ;05
  ev_goto < &event_script_0EA64E >   ;06
]!

event_script_0EA90A [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #87 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EB1F3 >   ;05
  ev_jsr < &event_script_0EC725 >   ;06
  ev_jsr < &event_script_0ED1D9 >   ;07
  ev_jsr < &event_script_0ED6F8 >   ;08
  ev_jsr < &event_script_0EC7E2 >   ;09
  ev_jsr < &event_script_0ED198 >   ;0A
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0B
  ev_return <  >   ;0C
  ev_goto < &event_script_0EB1F3 >   ;0D
]!

event_script_0EA93A [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
  ev_jsr < &event_script_0ECC01 >   ;02
]!

event_script_0EA943 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA96A >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EA96A >   ;05
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EA967 >   ;07
  ev_jsr < &event_script_0EC6F4 >   ;08
  ev_goto < &event_script_0EA96A >   ;09
]!

event_script_0EA967 [
  ev_jsr < &event_script_0EA977 >
]!

event_script_0EA96A [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA943 >   ;02
  ev_goto < &event_script_0EA64E >   ;03
]!

event_script_0EA977 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EA9A4 >   ;05
  ev_jsr < &event_script_0EC725 >   ;06
  ev_jsr < &event_script_0ED208 >   ;07
  ev_jsr < &event_script_0ED6F8 >   ;08
  ev_jsr < &event_script_0EC7E2 >   ;09
  ev_jsr < &event_script_0ED198 >   ;0A
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0B
  ev_return <  >   ;0C
]!

event_script_0EA9A4 [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_goto < &event_script_0ECB87 >   ;01
]!

event_script_0EA9AA [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
  ev_jsr < &event_script_0ECC01 >   ;02
]!

event_script_0EA9B3 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EA9DA >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EA9DA >   ;05
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EA9D7 >   ;07
  ev_jsr < &event_script_0EC6F4 >   ;08
  ev_goto < &event_script_0EA9DA >   ;09
]!

event_script_0EA9D7 [
  ev_jsr < &event_script_0EA9F2 >
]!

event_script_0EA9DA [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EA9B3 >   ;02
]!

event_script_0EA9E4 [
  ev_jsr < &event_script_0ED364 >   ;00
  ev_call < #$9821, #00 >   ;01
  ev_call < #$9824, #00 >   ;02
  ev_goto < &event_script_0ED030 >   ;03
]!

event_script_0EA9F2 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0ECB3B >   ;05
  ev_jsr < &event_script_0EC725 >   ;06
  ev_jsr < &event_script_0ED1D9 >   ;07
  ev_jsr < &event_script_0ED6F8 >   ;08
  ev_jsr < &event_script_0EC7E2 >   ;09
  ev_jsr < &event_script_0ED198 >   ;0A
  ev_setc < #B3, [
    ex_var0f_v0 < #D6 >
  ] >   ;0B
  ev_goto < &event_script_0ECB3B >   ;0C
  ev_return <  >   ;0D
]!

event_script_0EAA22 [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
  ev_jsr < &event_script_0ECC01 >   ;02
]!

event_script_0EAA2B [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EAA52 >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EAA52 >   ;05
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EAA4F >   ;07
  ev_jsr < &event_script_0EC6F4 >   ;08
  ev_goto < &event_script_0EAA52 >   ;09
]!

event_script_0EAA4F [
  ev_jsr < &event_script_0EAA66 >
]!

event_script_0EAA52 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EAA2B >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EAA66 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EAA90 >   ;05
  ev_jsr < &event_script_0EC725 >   ;06
  ev_jsr < &event_script_0ED1D9 >   ;07
  ev_jsr < &event_script_0ED6F8 >   ;08
  ev_jsr < &event_script_0ED198 >   ;09
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0A
  ev_return <  >   ;0B
]!

event_script_0EAA90 [
  ev_set < #94, [
    ex_var0c_v0 < #94 >   ;00
    ex_or_v0 < #CC >   ;01
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$607A >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_copy_3 < #98, [
    ex_var0c_v0 < #94 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EAAA6 [
  ev_jsr < &event_script_0ED8DE >   ;00
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;01
  ev_goto < &event_script_0E98C9 >   ;02
  ev_jsr < &event_script_0EC6A6 >   ;03
  ev_set_1 < #B4, [
    ex_var0c_v0 < #8C >   ;00
    ex_mul_imm < #03 >   ;01
  ] >   ;04
  ev_jsr < &event_script_0ECBF6 >   ;05
  ev_jsr < &event_script_0ED425 >   ;06
  ev_jsr < &event_script_0ECE18 >   ;07
  ev_jsr < &event_script_0ED32C >   ;08
  ev_jsr < &event_script_0ED364 >   ;09
  ev_call < #$9821, #00 >   ;0A
  ev_jsr < &event_script_0EC6DA >   ;0B
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_goto < &event_script_0E9909 >   ;0D
  ev_jsr < &event_script_0EC8E3 >   ;0E
  ev_jsr < &event_script_0EC969 >   ;0F
  ev_setc_6 < #00, [
    ex_var0d_v0 < #84 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;10
  ev_goto < &event_script_0EAB14 >   ;11
  ev_jsr < &event_script_0EC743 >   ;12
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #86 >   ;01
  ] >   ;13
  ev_goto < &event_script_0EAB11 >   ;14
  ev_jsr < &event_script_0EC716 >   ;15
  ev_jsr < &event_script_0ED237 >   ;16
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_add_v0 < #25 >   ;03
    ex_subz_v0 < #82 >   ;04
  ] >   ;17
  ev_jsr < &event_script_0ED198 >   ;18
  ev_setc < #B3, [
    ex_var0f_v0 < #D6 >
  ] >   ;19
]!

event_script_0EAB11 [
  ev_jsr < &event_script_0EAB22 >
]!

event_script_0EAB14 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EB07D >   ;02
  ev_goto < &event_script_0E9909 >   ;03
]!

event_script_0EAB22 [
  ev_jsr < &event_script_0ED713 >
]!

event_script_0EAB25 [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #CC >   ;00
    ex_shl_v0 < #9F >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0EAB34 >   ;01
  ev_goto < &event_script_0EAB5F >   ;02
]!

event_script_0EAB34 [
  ev_set < #D7, [
    ex_var0c_v0 < #65 >   ;00
    ex_div_v0 < #CA >   ;01
    ex_add_imm < #01 >   ;02
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6016 >   ;00
    ex_add_v0 < #9F >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_set < #B6, [
    ex_var7f_p3 < #98 >
  ] >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601E >   ;00
    ex_add_v0 < #9F >   ;01
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_subz_v0 < #D7 >   ;01
  ] >   ;06
]!

event_script_0EAB5F [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0EAB25 >   ;02
  ev_return <  >   ;03
]!

event_script_0EAB6A [
  ev_jsr < &event_script_0ED140 >   ;00
  ev_jsr < &event_script_0ECC01 >   ;01
]!

event_script_0EAB70 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EAB86 >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_jsr < &event_script_0EC6F4 >   ;05
]!

event_script_0EAB86 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EAB70 >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_goto < &event_script_0ED030 >   ;05
]!

event_script_0EAB9A [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EAB9D [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0EA90A >   ;02
  ev_inc < #75 >   ;03
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;04
  ev_goto < &event_script_0EAB9D >   ;05
  ev_goto < &event_script_0EA64E >   ;06
]!

event_script_0EABB5 [
  ev_jsr < &event_script_0ECC01 >   ;00
  ev_jsr < &event_script_0ED119 >   ;01
]!

event_script_0EABBB [
  ev_jsr < &event_script_0ED08B >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EABD7 >   ;02
  ev_jsr < &event_script_0EA90A >   ;03
  ev_jsr < &event_script_0ED32C >   ;04
  ev_jsr < &event_script_0EC937 >   ;05
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_jsr < &event_script_0EA7B1 >   ;07
]!

event_script_0EABD7 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EABBB >   ;02
  ev_goto < &event_script_0EA9E4 >   ;03
]!

event_script_0EABE4 [
  ev_jsr < &event_script_0ECC01 >   ;00
  ev_jsr < &event_script_0ED119 >   ;01
]!

event_script_0EABEA [
  ev_jsr < &event_script_0ED08B >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EAC11 >   ;02
  ev_jsr < &event_script_0EA7B1 >   ;03
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EAC11 >   ;05
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EAC0E >   ;07
  ev_jsr < &event_script_0EC6F4 >   ;08
  ev_goto < &event_script_0EAC11 >   ;09
]!

event_script_0EAC0E [
  ev_jsr < &event_script_0EA9F2 >
]!

event_script_0EAC11 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EABEA >   ;02
  ev_goto < &event_script_0EA9E4 >   ;03
]!

event_script_0EAC1E [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_jsr < &event_script_0ED140 >   ;01
  ev_jsr < &event_script_0ECC01 >   ;02
]!

event_script_0EAC27 [
  ev_jsr < &event_script_0ED0C2 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EAC40 >   ;02
  ev_jsr < &event_script_0EA90A >   ;03
  ev_jsr < &event_script_0EC937 >   ;04
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;05
  ev_jsr < &event_script_0EA7B1 >   ;06
]!

event_script_0EAC40 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EAC27 >   ;02
  ev_goto < &event_script_0EA9E4 >   ;03
]!

event_script_0EAC4D [
  ev_jsr < &event_script_0ED8DE >   ;00
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;01
  ev_goto < &event_script_0E98C9 >   ;02
  ev_jsr < &event_script_0ED6D1 >   ;03
  ev_jsr < &event_script_0ECBF6 >   ;04
  ev_jsr < &event_script_0ED425 >   ;05
  ev_jsr < &event_script_0ECE18 >   ;06
  ev_jsr < &event_script_0ED32C >   ;07
  ev_jsr < &event_script_0ED364 >   ;08
  ev_call < #$9821, #00 >   ;09
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;0A
  ev_goto < &event_script_0EB07D >   ;0B
  ev_jsr < &event_script_0EC6DA >   ;0C
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;0D
  ev_goto < &event_script_0EAC84 >   ;0E
  ev_goto < &event_script_0E9909 >   ;0F
]!

event_script_0EAC84 [
  ev_jsr < &event_script_0EC8E3 >   ;00
  ev_jsr < &event_script_0EC969 >   ;01
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;02
  ev_goto < &event_script_0EB07D >   ;03
  ev_jsr < &event_script_0EC743 >   ;04
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #87 >   ;01
  ] >   ;05
  ev_goto < &event_script_0EACBB >   ;06
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #CA >   ;02
    ex_add_v0 < #20 >   ;03
    ex_add_v0 < #8C >   ;04
    ex_subz_imm < #64 >   ;05
  ] >   ;07
  ev_jsr < &event_script_0ED198 >   ;08
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;09
  ev_goto < &event_script_0EB07D >   ;0A
]!

event_script_0EACBB [
  ev_set < #B6, [
    ex_var0c_v0 < #8C >   ;00
    ex_mul_v0 < #D5 >   ;01
    ex_div_imm < #64 >   ;02
  ] >   ;00
  ev_set < #8C, [
    ex_var0c_v0 < #8C >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6066 >
  ] >   ;02
  ev_jsr < &event_script_0ECCFA >   ;03
  ev_copy_3 < #98, [
    ex_var0c_v0 < #8C >
  ] >   ;04
  ev_return <  >   ;05
]!

event_script_0EACDA [
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #DA >   ;01
  ] >   ;01
  ev_set < #B8, [
    ex_var0c_imm < #02 >
  ] >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_imm < #AA >   ;01
  ] >   ;03
  ev_goto < &event_script_0EAD03 >   ;04
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_shl_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;05
  ev_dec < #B8 >   ;06
  ev_goto < &event_script_0EAD0E >   ;07
]!

event_script_0EAD03 [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_shr_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;00
  ev_dec < #B8 >   ;01
]!

event_script_0EAD0E [
  ev_set < #B8, [
    ex_var0c_v0 < #B8 >   ;00
    ex_add_imm < #02 >   ;01
  ] >   ;00
  ev_set_1 < #D7, [
    ex_var0c_v1 < #12 >   ;00
    ex_div_imm < #04 >   ;01
    ex_mul_v0 < #B8 >   ;02
  ] >   ;01
  ev_jsr < &event_script_0E8F69 >   ;02
  ev_jsr < &event_script_0ED32C >   ;03
  ev_goto < &event_script_0E9B41 >   ;04
]!

event_script_0EAD27 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600B >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #B6, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #B6 >   ;01
  ] >   ;03
  ev_goto < &event_script_0EAD4D >   ;04
  ev_jsr < &event_script_0ED8DE >   ;05
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;06
  ev_goto < &event_script_0E98C9 >   ;07
  ev_jsr < &event_script_0ED6D1 >   ;08
]!

event_script_0EAD4D [
  ev_jsr < &event_script_0ECBF6 >   ;00
  ev_jsr < &event_script_0ED425 >   ;01
  ev_jsr < &event_script_0ECE18 >   ;02
  ev_jsr < &event_script_0ED32C >   ;03
  ev_jsr < &event_script_0ED364 >   ;04
  ev_call < #$9821, #00 >   ;05
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0E9959 >   ;07
  ev_jsr < &event_script_0EC6DA >   ;08
  ev_setc_1 < #8D, [
    ex_var0f_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E9909 >   ;0A
  ev_jsr < &event_script_0EC8E3 >   ;0B
  ev_goto < &event_script_0E9959 >   ;0C
]!

event_script_0EAD79 [
  ev_set < #DC, [
    ex_var0c_v0 < #CA >
  ] >   ;00
  ev_set < #C4, [
    ex_var0c_imm < #00 >
  ] >   ;01
]!

event_script_0EAD83 [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #C4 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1357 >   ;02
  ] >   ;00
  ev_set < #73, [
    ex_var0c_p3 < #B4 >
  ] >   ;01
  ev_set < #74, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_set < #76, [
    ex_var0c_v0 < #C4 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;03
  ev_jsr < &event_script_0ECD39 >   ;04
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1356 >   ;02
  ] >   ;05
  ev_set < #D5, [
    ex_var0c_p3 < #96 >
  ] >   ;06
  ev_jsr < &event_script_0ED2D1 >   ;07
  ev_jsr < &event_script_0ED2EE >   ;08
  ev_jsr < &event_script_0ED140 >   ;09
  ev_set < #B8, [
    ex_var0c_v0 < #F5 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;0A
  ev_set < #B8, [
    ex_randvar_v0 < #B8 >
  ] >   ;0B
  ev_set < #B8, [
    ex_var0c_v0 < #F5 >   ;00
    ex_and_imm < #10 >   ;01
    ex_or_v0 < #B8 >   ;02
  ] >   ;0C
  ev_set < #75, [
    ex_var0c_v0 < #B8 >
  ] >   ;0D
  ev_set < #B6, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #30 >   ;01
    ex_shr_imm < #04 >   ;02
  ] >   ;0E
]!

event_script_0EADDC [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EAE04 >   ;02
  ev_setc < #B6, [
    ex_var0c_imm < #03 >
  ] >   ;03
  ev_goto < &event_script_0EAE1B >   ;04
  ev_jsr < &event_script_0EC928 >   ;05
  ev_setc < #B6, [
    ex_var10_v0 < #7F >   ;00
    ex_xor_v0 < #72 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_add_v0 < #7F >   ;03
    ex_add_v0 < #72 >   ;04
    ex_and_imm < #0F >   ;05
  ] >   ;06
  ev_goto < &event_script_0EAE1B >   ;07
]!

event_script_0EAE04 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0c_v0 < #B8 >
  ] >   ;01
  ev_goto < &event_script_0EAE2C >   ;02
  ev_setc < #75, [
    ex_var0e_v0 < #F5 >
  ] >   ;03
  ev_set < #75, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EADDC >   ;05
]!

event_script_0EAE1B [
  ev_set_1 < #9C, [
    ex_var0c_v0 < #D2 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$97F5 >   ;02
  ] >   ;00
  ev_set_1 < #9C, [
    ex_var0c_p4 < #9C >
  ] >   ;01
  ev_jtable < #9C >   ;02
]!

event_script_0EAE2C [
  ev_setc < #B0, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
  ev_setc < #AF, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_return <  >   ;03
  ev_inc < #C4 >   ;04
  ev_setc < #C4, [
    ex_var0f_v0 < #DC >
  ] >   ;05
  ev_goto < &event_script_0EAD83 >   ;06
  ev_return <  >   ;07
]!

event_script_0EAE43 [
  ev_setc_6 < #08, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_jsr < &event_script_0EC578 >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v1 < #8F >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #64 >   ;02
    ex_add_v0 < #CB >   ;03
  ] >   ;03
  ev_goto < &event_script_0E9E95 >   ;04
]!

event_script_0EAE5C [
  ev_jsr < &event_script_0EC54B >   ;00
  ev_copy_4 < #98, [
    ex_var7f_p4 < #98 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;01
  ev_set_1 < #7D, [
    ex_var7f_p4 < #98 >   ;00
    ex_xor_v1 < #7D >   ;01
  ] >   ;02
  ev_setc_1 < #7D, [
    ex_var0e_imm < #00 >
  ] >   ;03
  ev_goto < &event_script_0EC913 >   ;04
  ev_return <  >   ;05
]!

event_script_0EAE76 [
  ev_jsr < &event_script_0ED8DE >   ;00
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;01
  ev_goto < &event_script_0E98C9 >   ;02
  ev_jsr < &event_script_0EB2A6 >   ;03
  ev_jsr < &event_script_0E8F69 >   ;04
  ev_jsr < &event_script_0ED32C >   ;05
  ev_jsr < &event_script_0ED364 >   ;06
  ev_call < #$9821, #00 >   ;07
  ev_jsr < &event_script_0EC937 >   ;08
  ev_setc < #B2, [
    ex_var0e_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0EB07D >   ;0A
  ev_goto < &event_script_0ED030 >   ;0B
]!

event_script_0EAE9F [
  ev_return <  >
]!

event_script_0EAEA0 [
  ev_return <  >
]!

event_script_0EAEA1 [
  ev_setc_6 < #02, [
    ex_varabs_v0 < #$10BB >   ;00
    ex_and_imm < #02 >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_setc < #00, [
    ex_var10_imm < #10 >
  ] >   ;02
  ev_goto < &event_script_0EAEB5 >   ;03
  ev_goto < &event_script_0EAEE9 >   ;04
]!

event_script_0EAEB5 [
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$FF6F >
  ] >   ;01
  ev_jsr < &event_script_0ECE44 >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600E >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_copy_4 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600D >
  ] >   ;06
  ev_jsr < &event_script_0ECD07 >   ;07
  ev_copy_3 < #96, [
    ex_var0c_imm < #80 >
  ] >   ;08
  ev_dec < #B0 >   ;09
  ev_jsr < &event_script_0ED030 >   ;0A
  ev_call < #$9824, #00 >   ;0B
  ev_return <  >   ;0C
]!

event_script_0EAEE9 [
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;00
  ev_goto < &event_script_0EAFB5 >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600D >
  ] >   ;02
  ev_jsr < &event_script_0ECD07 >   ;03
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_or_imm < #08 >   ;01
  ] >   ;04
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606C >
  ] >   ;05
  ev_jsr < &event_script_0ECD07 >   ;06
  ev_copy_3 < #96, [
    ex_var0c_imm < #24 >
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;08
  ev_jsr < &event_script_0ECD07 >   ;09
  ev_copy_3 < #96, [
    ex_var0c_imm < #04 >
  ] >   ;0A
  ev_dec < #AF >   ;0B
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #02 >
  ] >   ;0C
  ev_goto < &event_script_0ED364 >   ;0D
]!

event_script_0EAF2A [
  ev_setc < #72, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606C >
  ] >   ;02
  ev_jsr < &event_script_0ECD07 >   ;03
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_sub_imm < #04 >   ;01
  ] >   ;04
  ev_jsr < &event_script_0ED8F3 >   ;05
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_sub_imm < #04 >   ;01
  ] >   ;06
  ev_jsr < &event_script_0ED8F3 >   ;07
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;08
  ev_goto < &event_script_0ED364 >   ;09
]!

event_script_0EAF57 [
  ev_setc_6 < #08, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606C >
  ] >   ;02
  ev_jsr < &event_script_0ECD07 >   ;03
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #04 >   ;01
  ] >   ;04
  ev_jsr < &event_script_0ED8F3 >   ;05
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #04 >   ;01
  ] >   ;06
  ev_jsr < &event_script_0ED8F3 >   ;07
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;08
  ev_goto < &event_script_0ED364 >   ;09
]!

event_script_0EAF86 [
  ev_set < #B3, [
    ex_var0c_rnd < #FF >
  ] >   ;00
  ev_setc < #B3, [
    ex_var0e_v0 < #CA >
  ] >   ;01
  ev_return <  >   ;02
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;03
  ev_jsr < &event_script_0ECD07 >   ;04
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;05
  ev_jsr < &event_script_0EC9E0 >   ;06
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007E >
  ] >   ;07
  ev_jsr < &event_script_0ED8F3 >   ;08
  ev_copy_4 < #96, [
    ex_var0c_v0 < #00 >
  ] >   ;09
  ev_goto < &event_script_0EC913 >   ;0A
]!

event_script_0EAFB5 [
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;00
  ev_goto < &event_script_0ECB35 >   ;01
]!

event_script_0EAFBD [
  ev_set < #B7, [
    ex_var0c_v0 < #D5 >   ;00
    ex_shl_imm < #04 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ED72C >   ;01
  ev_copy_3 < #98, [
    ex_var0c_v0 < #CA >   ;00
    ex_or_v0 < #B7 >   ;01
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_copy_3 < #98, [
    ex_var0c_v0 < #D5 >
  ] >   ;05
  ev_goto < &event_script_0EC913 >   ;06
]!

event_script_0EAFDF [
  ev_jsr < &event_script_0ED8DE >   ;00
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;01
  ev_goto < &event_script_0E98C9 >   ;02
  ev_jsr < &event_script_0EC969 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #85 >   ;00
    ex_and_v0 < #CB >   ;01
  ] >   ;04
  ev_return <  >   ;05
  ev_jsr < &event_script_0EC743 >   ;06
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #87 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EB020 >   ;08
  ev_jsr < &event_script_0EC716 >   ;09
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #05 >   ;01
    ex_add_v0 < #CC >   ;02
    ex_add_v0 < #20 >   ;03
    ex_subz_v0 < #82 >   ;04
    ex_subz_v0 < #B6 >   ;05
  ] >   ;0A
  ev_jsr < &event_script_0EC7E2 >   ;0B
  ev_jsr < &event_script_0ED198 >   ;0C
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0D
  ev_return <  >   ;0E
]!

event_script_0EB020 [
  ev_jsr < &event_script_0EC978 >   ;00
  ev_jsr < &event_script_0ED32C >   ;01
  ev_goto < &event_script_0EA234 >   ;02
]!

event_script_0EB029 [
  ev_jsr < &event_script_0E9A21 >   ;00
  ev_jsr < &event_script_0EC9D1 >   ;01
  ev_copy_3 < #96, [
    ex_var0c_imm < #02 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EB035 [
  ev_setc_6 < #40, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;00
  ev_set < #CA, [
    ex_var0c_v0 < #CA >   ;00
    ex_div_imm < #0C >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_v0 < #CA >   ;03
  ] >   ;01
  ev_goto < &event_script_0E98A1 >   ;02
]!

event_script_0EB04A [
  ev_jsr < &event_script_0ED140 >
]!

event_script_0EB04D [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EB070 >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6063 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_set < #B6, [
    ex_var7f_p3 < #98 >
  ] >   ;05
  ev_inc_1 < #98 >   ;06
  ev_copy_3 < #98, [
    ex_var0c_v0 < #B6 >
  ] >   ;07
  ev_jsr < &event_script_0ED32C >   ;08
]!

event_script_0EB070 [
  ev_inc < #75 >   ;00
  ev_setc < #75, [
    ex_var0f_v0 < #F5 >
  ] >   ;01
  ev_goto < &event_script_0EB04D >   ;02
  ev_goto < &event_script_0E9B41 >   ;03
]!

event_script_0EB07D [
  ev_jsr < &event_script_0EC928 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v0 < #72 >   ;00
    ex_add_v0 < #7F >   ;01
    ex_and_imm < #0F >   ;02
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC655 >   ;03
  ev_jsr < &event_script_0ECD98 >   ;04
  ev_setc_6 < #02, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #02 >   ;01
  ] >   ;05
  ev_goto < &event_script_0EB0C4 >   ;06
  ev_setc_6 < #04, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #04 >   ;01
  ] >   ;07
  ev_goto < &event_script_0EB108 >   ;08
  ev_setc_6 < #08, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;09
  ev_goto < &event_script_0EB130 >   ;0A
  ev_setc_6 < #40, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;0B
  ev_goto < &event_script_0EB15D >   ;0C
  ev_jsr < &event_script_0EC76A >   ;0D
  ev_setc < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;0E
  ev_goto < &event_script_0EB185 >   ;0F
  ev_return <  >   ;10
]!

event_script_0EB0C4 [
  ev_jsr < &event_script_0ED3A1 >   ;00
  ev_jsr < &event_script_0EC707 >   ;01
  ev_setc_1 < #D7, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v0 < #80 >
  ] >   ;03
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_mul_v0 < #A3 >   ;01
    ex_div_imm < #0A >   ;02
    ex_add_v0 < #80 >   ;03
  ] >   ;04
]!

event_script_0EB0DF [
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;00
  ev_set < #D3, [
    ex_var0c_v0 < #AB >
  ] >   ;01
  ev_jsr < &event_script_0ECE18 >   ;02
  ev_jsr < &event_script_0ED3B3 >   ;03
  ev_jsr < &event_script_0ED32C >   ;04
  ev_jsr < &event_script_0ED364 >   ;05
  ev_call < #$9821, #00 >   ;06
  ev_jsr < &event_script_0ECA5B >   ;07
  ev_jsr < &event_script_0EC8E3 >   ;08
  ev_setc_1 < #10, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0E9909 >   ;0A
  ev_return <  >   ;0B
]!

event_script_0EB108 [
  ev_jsr < &event_script_0ED3A1 >   ;00
  ev_jsr < &event_script_0EC734 >   ;01
  ev_set < #D6, [
    ex_var0c_v0 < #A3 >   ;00
    ex_add_v0 < #83 >   ;01
    ex_subz_v0 < #25 >   ;02
  ] >   ;02
  ev_jsr < &event_script_0ED198 >   ;03
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;04
  ev_return <  >   ;05
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;06
  ev_set < #D3, [
    ex_var0c_v0 < #AB >
  ] >   ;07
  ev_jsr < &event_script_0ED3B3 >   ;08
  ev_goto < &event_script_0E9B0D >   ;09
]!

event_script_0EB130 [
  ev_jsr < &event_script_0ED3A1 >   ;00
  ev_jsr < &event_script_0EC707 >   ;01
  ev_set < #B6, [
    ex_var0c_imm < #10 >   ;00
    ex_sub_v0 < #A0 >   ;01
  ] >   ;02
  ev_set_1 < #D7, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #A0 >   ;01
    ex_add_imm < #20 >   ;02
    ex_mul_v0 < #A2 >   ;03
    ex_mul_v0 < #80 >   ;04
    ex_div_imm < #20 >   ;05
  ] >   ;03
  ev_set_1 < #B4, [
    ex_var0c_v0 < #68 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;04
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_subz_v1 < #B4 >   ;01
  ] >   ;05
  ev_goto < &event_script_0EB0DF >   ;06
]!

event_script_0EB15D [
  ev_jsr < &event_script_0ED3A1 >   ;00
  ev_jsr < &event_script_0EC716 >   ;01
  ev_set < #D6, [
    ex_var0c_v0 < #A3 >   ;00
    ex_add_v0 < #24 >   ;01
    ex_subz_v0 < #82 >   ;02
  ] >   ;02
  ev_jsr < &event_script_0ED198 >   ;03
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;04
  ev_return <  >   ;05
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;06
  ev_set < #D3, [
    ex_var0c_v0 < #AB >
  ] >   ;07
  ev_jsr < &event_script_0ED3B3 >   ;08
  ev_goto < &event_script_0EB29D >   ;09
]!

event_script_0EB185 [
  ev_jsr < &event_script_0ED3A1 >   ;00
  ev_jsr < &event_script_0EC734 >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6030 >
  ] >   ;02
  ev_jsr < &event_script_0ECCFA >   ;03
  ev_set < #95, [
    ex_var7f_p3 < #98 >
  ] >   ;04
  ev_set_1 < #B4, [
    ex_var0c_v0 < #83 >   ;00
    ex_mul_v0 < #95 >   ;01
    ex_div_imm < #80 >   ;02
  ] >   ;05
  ev_set_1 < #B4, [
    ex_var0c_v0 < #83 >   ;00
    ex_add_v0 < #95 >   ;01
    ex_subz_v1 < #B4 >   ;02
  ] >   ;06
  ev_jsr < &event_script_0ED72C >   ;07
  ev_set_1 < #B4, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_add_imm < #0A >   ;03
    ex_mul_v0 < #24 >   ;04
    ex_add_v1 < #B4 >   ;05
  ] >   ;08
  ev_set < #B6, [
    ex_randvar_v0 < #83 >
  ] >   ;09
  ev_set < #B7, [
    ex_var0c_v0 < #25 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;0A
  ev_set_1 < #D7, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_subz_v0 < #B7 >   ;02
  ] >   ;0B
  ev_goto < &event_script_0EB0DF >   ;0C
]!

event_script_0EB1D5 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #80, [
    ex_var0c_v0 < #85 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EB206 >   ;02
  ev_jsr < &event_script_0ED198 >   ;03
  ev_setc < #B3, [
    ex_var0e_imm < #1E >
  ] >   ;04
  ev_goto < &event_script_0EB206 >   ;05
]!

event_script_0EB1ED [
  ev_jsr < &event_script_0EB1F3 >   ;00
  ev_goto < &event_script_0EA64E >   ;01
]!

event_script_0EB1F3 [
  ev_set_1 < #D7, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_jsr < &event_script_0ECE18 >   ;01
  ev_set < #CC, [
    ex_var0c_imm < #20 >
  ] >   ;02
  ev_jsr < &event_script_0EC530 >   ;03
  ev_goto < &event_script_0ED1C7 >   ;04
]!

event_script_0EB206 [
  ev_set < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_jsr < &event_script_0ECBF6 >   ;01
  ev_jsr < &event_script_0ECE18 >   ;02
  ev_jsr < &event_script_0ED32C >   ;03
  ev_jsr < &event_script_0ED364 >   ;04
  ev_call < #$9821, #00 >   ;05
  ev_jsr < &event_script_0EC6DA >   ;06
  ev_jsr < &event_script_0EC8E3 >   ;07
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;08
  ev_goto < &event_script_0EB07D >   ;09
  ev_goto < &event_script_0E9909 >   ;0A
]!

event_script_0EB22C [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #80, [
    ex_var0c_v0 < #85 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EB244 >   ;02
  ev_jsr < &event_script_0ED198 >   ;03
  ev_setc < #B3, [
    ex_var0f_imm < #1E >
  ] >   ;04
  ev_goto < &event_script_0EB1ED >   ;05
]!

event_script_0EB244 [
  ev_set_1 < #D7, [
    ex_var0c_imm < #05 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_mul_v0 < #D5 >   ;02
    ex_add_v0 < #20 >   ;03
  ] >   ;00
  ev_jsr < &event_script_0ECE18 >   ;01
  ev_jsr < &event_script_0ED32C >   ;02
  ev_jsr < &event_script_0ED364 >   ;03
  ev_call < #$9821, #00 >   ;04
  ev_jsr < &event_script_0EC6DA >   ;05
  ev_jsr < &event_script_0EC8E3 >   ;06
  ev_setc_1 < #8D, [
    ex_var0e_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0EB07D >   ;08
  ev_goto < &event_script_0E9909 >   ;09
]!

event_script_0EB26D [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CA >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EB29D >   ;05
  ev_jsr < &event_script_0EC716 >   ;06
  ev_jsr < &event_script_0ECCAD >   ;07
  ev_jsr < &event_script_0ED208 >   ;08
  ev_jsr < &event_script_0ED6DC >   ;09
  ev_jsr < &event_script_0EC7E2 >   ;0A
  ev_jsr < &event_script_0ED198 >   ;0B
  ev_setc < #B3, [
    ex_var0e_v0 < #D6 >
  ] >   ;0C
  ev_return <  >   ;0D
]!

event_script_0EB29D [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_jsr < &event_script_0ECB87 >   ;01
  ev_goto < &event_script_0ED32C >   ;02
]!

event_script_0EB2A6 [
  ev_jsr < &event_script_0EC655 >   ;00
  ev_jsr < &event_script_0ECD98 >   ;01
  ev_set < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_jsr < &event_script_0EC76A >   ;03
  ev_setc < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EB2C4 >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_imm < #90 >   ;01
  ] >   ;06
  ev_return <  >   ;07
]!

event_script_0EB2C4 [
  ev_jsr < &event_script_0EC969 >   ;00
  ev_setc_6 < #00, [
    ex_var0d_v1 < #84 >   ;00
    ex_and_v1 < #CB >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v1 < #CB >   ;00
    ex_and_v1 < #86 >   ;01
  ] >   ;04
  ev_goto < &event_script_0EB2E6 >   ;05
  ev_jsr < &event_script_0EC716 >   ;06
  ev_set_1 < #EB, [
    ex_var0c_v0 < #82 >   ;00
    ex_mul_imm < #03 >   ;01
  ] >   ;07
]!

event_script_0EB2E6 [
  ev_jsr < &event_script_0ECC61 >   ;00
  ev_set < #B6, [
    ex_randvar_v0 < #24 >
  ] >   ;01
  ev_set_1 < #D7, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_subz_v1 < #EB >   ;02
  ] >   ;02
  ev_setc_6 < #10, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;03
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;04
  ev_inc_1 < #D7 >   ;05
  ev_jsr < &event_script_0ECE18 >   ;06
  ev_jsr < &event_script_0ED32C >   ;07
  ev_jsr < &event_script_0EC6DA >   ;08
  ev_jsr < &event_script_0EC8E3 >   ;09
  ev_setc_1 < #8D, [
    ex_var0c_imm < #00 >
  ] >   ;0A
  ev_goto < &event_script_0EC6F4 >   ;0B
  ev_return <  >   ;0C
]!

event_script_0EB31C [
  ev_jsr < &event_script_0ED818 >   ;00
  ev_setc_1 < #8D, [
    ex_var0c_v1 < #8F >
  ] >   ;01
  ev_goto < &event_script_0EB3DD >   ;02
  ev_set_1 < #D7, [
    ex_var0c_v1 < #8F >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #64 >   ;02
    ex_add_v0 < #CB >   ;03
  ] >   ;03
]!
---------------------------------------------

event_script_0EB332 [
  ev_jsr < &event_script_0EC596 >   ;00
  ev_set_4 < #98, [
    ex_var0c_v1 < #8D >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EB33B [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$000C >   ;03
  ] >   ;00
  ev_set_1 < #7D, [
    ex_var0c_p4 < #98 >
  ] >   ;01
  ev_set_4 < #98, [
    ex_var0c_p4 < #98 >   ;00
    ex_and_v1 < #CA >   ;01
  ] >   ;02
  ev_setc_1 < #7D, [
    ex_var0c_p4 < #98 >
  ] >   ;03
  ev_goto < &event_script_0EB3DD >   ;04
  ev_return <  >   ;05
]!

event_script_0EB35C [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0030 >   ;03
    ex_add_v0 < #CC >   ;04
  ] >   ;00
  ev_set < #95, [
    ex_var0c_p3 < #98 >
  ] >   ;01
  ev_set < #B7, [
    ex_var0c_v0 < #95 >   ;00
    ex_mul_v0 < #CA >   ;01
    ex_div_imm < #64 >   ;02
    ex_add_v0 < #CB >   ;03
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0026 >   ;03
    ex_add_v0 < #CC >   ;04
  ] >   ;03
  ev_set < #B6, [
    ex_var0c_p3 < #98 >
  ] >   ;04
  ev_setc < #B6, [
    ex_var0c_v0 < #95 >
  ] >   ;05
  ev_goto < &event_script_0EB3DD >   ;06
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_add_v0 < #B7 >   ;01
  ] >   ;07
  ev_setc < #B6, [
    ex_var0e_v0 < #95 >
  ] >   ;08
  ev_set < #B6, [
    ex_var0c_v0 < #95 >
  ] >   ;09
  ev_set_3 < #98, [
    ex_var0c_v0 < #B6 >
  ] >   ;0A
  ev_return <  >   ;0B
]!

event_script_0EB3AC [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0016 >   ;03
    ex_add_v0 < #CC >   ;04
  ] >   ;00
  ev_set < #80, [
    ex_var0c_p3 < #98 >
  ] >   ;01
  ev_setc < #80, [
    ex_var10_imm < #5F >
  ] >   ;02
  ev_goto < &event_script_0EB3DD >   ;03
  ev_set_3 < #98, [
    ex_var0c_p3 < #98 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;04
  ev_set_1 < #98, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #08 >   ;01
  ] >   ;05
  ev_set_3 < #98, [
    ex_var0c_p3 < #98 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;06
  ev_return <  >   ;07
]!

event_script_0EB3DD [
  ev_set < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0EB3E3 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$000C >   ;03
  ] >   ;00
  ev_set_1 < #7D, [
    ex_var0c_p4 < #98 >
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0d_v1 < #7D >   ;00
    ex_and_imm16 < #$C000 >   ;01
  ] >   ;02
  ev_goto < &event_script_0EB3DD >   ;03
  ev_jsr < &event_script_0ED818 >   ;04
  ev_set_4 < #98, [
    ex_var0c_v1 < #8F >
  ] >   ;05
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0030 >   ;03
  ] >   ;06
]!

event_script_0EB413 [
  ev_set_1 < #96, [
    ex_var0c_v1 < #98 >   ;00
    ex_sub_imm < #0A >   ;01
  ] >   ;00
  ev_set_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #98 >   ;03
  ev_setc_1 < #98, [
    ex_var0f_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0039 >   ;03
  ] >   ;04
  ev_goto < &event_script_0EB413 >   ;05
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #80 >   ;02
    ex_add_imm16 < #$0064 >   ;03
  ] >   ;06
  ev_set_1 < #96, [
    ex_var0c_v1 < #98 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;07
  ev_set_3 < #98, [
    ex_var0c_p3 < #96 >
  ] >   ;08
  ev_return <  >   ;09
]!

event_script_0EB44B [
  ev_set < #B6, [
    ex_varabs_v0 < #$119D >
  ] >   ;00
  ev_set < #75, [
    ex_var0c_imm < #00 >
  ] >   ;01
]!

event_script_0EB456 [
  ev_jsr < &event_script_0EB3E3 >   ;00
  ev_inc < #75 >   ;01
  ev_setc < #75, [
    ex_var0d_v0 < #B6 >
  ] >   ;02
  ev_goto < &event_script_0EB456 >   ;03
  ev_goto < &event_script_0ED8BD >   ;04
]!

event_script_0EB466 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_imm16 < #$001F >   ;02
  ] >   ;00
  ev_set < #B7, [
    ex_var7f_p4 < #98 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ED818 >   ;02
  ev_setc_1 < #8D, [
    ex_var0c_v1 < #8F >
  ] >   ;03
  ev_goto < &event_script_0EB3DD >   ;04
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_imm16 < #$0022 >   ;02
  ] >   ;05
  ev_set < #24, [
    ex_var0c_p3 < #96 >
  ] >   ;06
  ev_set_1 < #9A, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_v0 < #CD >   ;02
    ex_add_imm16 < #$0030 >   ;03
  ] >   ;07
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_mul_v0 < #24 >   ;01
    ex_div_imm < #80 >   ;02
  ] >   ;08
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_add_v0 < #24 >   ;01
    ex_subz_v0 < #B6 >   ;02
  ] >   ;09
  ev_set_1 < #B4, [
    ex_var0c_v0 < #CA >   ;00
    ex_mul_v0 < #B6 >   ;01
    ex_add_imm < #00 >   ;02
  ] >   ;0A
  ev_set < #B6, [
    ex_randvar_v0 < #24 >
  ] >   ;0B
  ev_set_1 < #D7, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_v0 < #B6 >   ;01
    ex_add_v0 < #B7 >   ;02
  ] >   ;0C
  ev_goto < &event_script_0EB332 >   ;0D
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Content dump and the script command map"; rs1-baserom RUNBOOK.md "The script table: entry bodies and names"; rs1-baserom RUNBOOK.md "5.31 Bank $1C text and name tables"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_dungeon_beast_overlay [
  ev_setc < #73, [
    ex_var0e_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_0EB4FC >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
  ] >   ;02
]!

event_script_0EB4DB [
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$13C9 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #0A >   ;01
  ] >   ;01
]!

event_script_0EB4E8 [
  ev_set_3 < #C1, [
    ex_var0c_p3 < #96 >
  ] >   ;00
  ev_inc_1 < #C1 >   ;01
  ev_inc_1 < #96 >   ;02
  ev_setc_1 < #96, [
    ex_var0f_v1 < #B4 >
  ] >   ;03
  ev_goto < &event_script_0EB4E8 >   ;04
  ev_goto < &event_script_0EB50F >   ;05
]!

event_script_0EB4FC [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E180 >   ;05
  ] >   ;00
  ev_goto < &event_script_0EB4DB >   ;01
]!

event_script_0EB50F [
  ev_setc_6 < #40, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;00
  ev_goto < &event_script_0EB522 >   ;01
]!

event_script_0EB519 [
  ev_set_5 < #$1701, [
    ex_var0c_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_unreferenced_11 >   ;01
]!

event_script_0EB522 [
  ev_jsr < &event_script_0ED8BD >   ;00
  ev_set_1 < #9C, [
    ex_var0c_v0 < #D2 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$9891 >   ;02
  ] >   ;01
  ev_set_1 < #9C, [
    ex_var0c_p4 < #9C >
  ] >   ;02
  ev_set < #F2, [
    ex_var0c_v0 < #00 >
  ] >   ;03
  ev_setc < #00, [
    ex_var0c_imm < #80 >
  ] >   ;04
  ev_set < #00, [
    ex_var0c_v0 < #75 >
  ] >   ;05
  ev_jtable < #9C >   ;06
  ev_setc < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;07
  ev_goto < &event_script_0EB519 >   ;08
  ev_jsr < &event_script_0ED384 >   ;09
  ev_setc < #73, [
    ex_var0d_imm < #80 >
  ] >   ;0A
  ev_goto < &event_script_0EB57C >   ;0B
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0026 >   ;02
  ] >   ;0C
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_v1 < #96 >   ;02
  ] >   ;0D
  ev_set < #B6, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;0E
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;0F
  ev_goto < &event_script_0EBA8C >   ;10
]!

event_script_0EB57C [
  ev_setc_6 < #00, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;00
  ev_goto < &event_script_0EBA8C >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #40 >   ;01
    ex_add_v0 < #76 >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_imm16 < #$0054 >   ;04
  ] >   ;02
  ev_setc < #F2, [
    ex_var0c_imm < #80 >
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$101E >   ;02
  ] >   ;04
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;05
  ev_setc_3 < #96, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EBA8C >   ;07
  ev_dec_1 < #96 >   ;08
  ev_set_4 < #96, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;09
  ev_end <  >   ;0A
]!
---------------------------------------------

event_script_unreferenced_9 [
  ev_jsr < &event_script_0ED1A9 >   ;00
  ev_jsr < &event_script_0ED1B0 >   ;01
  ev_setc_6 < #01, [
    ex_var0c_p3 < #9A >   ;00
    ex_shr_v0 < #B8 >   ;01
    ex_and_imm < #01 >   ;02
  ] >   ;02
  ev_goto < &event_script_0EB61A >   ;03
  ev_set_1 < #9A, [
    ex_var0c_imm16 < #$FAC0 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;04
  ev_set < #B7, [
    ex_var0c_p3 < #9A >
  ] >   ;05
  ev_jsr < &event_script_0ED735 >   ;06
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_goto < &event_script_0EB60F >   ;08
  ev_set_5 < #$1701, [
    ex_var0c_imm < #86 >
  ] >   ;09
  ev_jsr < &event_script_0ED390 >   ;0A
  ev_set_1 < #E5, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;0B
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0103 >
  ] >   ;0C
  ev_jsr < &event_script_0ED720 >   ;0D
  ev_jsr < &event_script_0ED1B0 >   ;0E
  ev_set_3 < #9A, [
    ex_var0c_imm < #01 >   ;00
    ex_shl_v0 < #B8 >   ;01
    ex_or_p3 < #9A >   ;02
  ] >   ;0F
  ev_end <  >   ;10
]!

event_script_0EB60F [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0105 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_end <  >   ;02
]!

event_script_0EB61A [
  ev_end <  >
]!
---------------------------------------------

event_script_unreferenced_10 [
  ev_jsr < &event_script_0ED1A9 >   ;00
  ev_jsr < &event_script_0ED1B0 >   ;01
  ev_setc_6 < #01, [
    ex_var0c_p3 < #9A >   ;00
    ex_shr_v0 < #B8 >   ;01
    ex_and_imm < #01 >   ;02
  ] >   ;02
  ev_goto < &event_script_0EB61A >   ;03
  ev_set_1 < #9A, [
    ex_var0c_imm16 < #$FAC0 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;04
  ev_set < #B7, [
    ex_var0c_p3 < #9A >
  ] >   ;05
  ev_setc_6 < #80, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;06
  ev_goto < &event_script_0EB692 >   ;07
  ev_set_1 < #B4, [
    ex_varabs_v1 < #$1006 >
  ] >   ;08
  ev_setc_7 < #$270F, [
    ex_var0d_v0 < #B7 >   ;00
    ex_mul_imm < #14 >   ;01
    ex_add_v1 < #B4 >   ;02
  ] >   ;09
  ev_goto < &event_script_0EB687 >   ;0A
  ev_set_1 < #B4, [
    ex_var0c_imm < #14 >   ;00
    ex_mul_v0 < #B7 >   ;01
  ] >   ;0B
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_v1 < #B4 >   ;01
  ] >   ;0C
  ev_set_5 < #$1701, [
    ex_var0c_imm < #86 >
  ] >   ;0D
  ev_jsr < &event_script_0ED390 >   ;0E
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0104 >
  ] >   ;0F
]!

event_script_0EB677 [
  ev_jsr < &event_script_0ED720 >   ;00
  ev_jsr < &event_script_0ED1B0 >   ;01
  ev_set_3 < #9A, [
    ex_var0c_imm < #01 >   ;00
    ex_shl_v0 < #B8 >   ;01
    ex_or_p3 < #9A >   ;02
  ] >   ;02
  ev_end <  >   ;03
]!

event_script_0EB687 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0107 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_end <  >   ;02
]!

event_script_0EB692 [
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #7F >   ;01
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$1008 >
  ] >   ;01
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #B7 >   ;01
  ] >   ;02
  ev_set_5 < #$1701, [
    ex_var0c_imm < #86 >
  ] >   ;03
  ev_jsr < &event_script_0ED390 >   ;04
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0108 >
  ] >   ;05
  ev_goto < &event_script_0EB677 >   ;06
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.18 The $10FA scenario byte is a saved mirror"; rs1-baserom RUNBOOK.md "The script table: entry bodies and names".

event_script_cave_overlay [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$000B >
  ] >   ;00
  ev_set < #0D, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$000A >
  ] >   ;02
  ev_set < #0C, [
    ex_var0c_p3 < #96 >
  ] >   ;03
  ev_set_5 < #$10FA, [
    ex_var0c_v0 < #0C >
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_imm < #40 >   ;00
    ex_add_v0 < #0C >   ;01
  ] >   ;05
  ev_set < #F1, [
    ex_var0c_imm < #0F >
  ] >   ;06
  ev_jsr < &event_script_0ED3F1 >   ;07
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$0012 >
  ] >   ;08
  ev_set < #14, [
    ex_var0c_p4 < #96 >
  ] >   ;09
  ev_set_1 < #96, [
    ex_var0c_v0 < #14 >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm16 < #$FBC0 >   ;03
  ] >   ;0A
  ev_set_1 < #15, [
    ex_var0c_p4 < #96 >
  ] >   ;0B
  ev_inc_1 < #96 >   ;0C
  ev_inc_1 < #96 >   ;0D
  ev_set < #17, [
    ex_var0c_p3 < #96 >
  ] >   ;0E
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;0F
  ev_goto < &event_script_0EB728 >   ;10
  ev_set < #15, [
    ex_var0c_v0 < #15 >   ;00
    ex_mul_imm < #02 >   ;01
  ] >   ;11
  ev_set < #16, [
    ex_var0c_v0 < #16 >   ;00
    ex_mul_imm < #02 >   ;01
  ] >   ;12
  ev_set < #17, [
    ex_var0c_v0 < #17 >   ;00
    ex_mul_imm < #02 >   ;01
  ] >   ;13
]!

event_script_0EB728 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #14 >   ;00
    ex_div_imm < #10 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm16 < #$FBD8 >   ;03
  ] >   ;00
  ev_set < #15, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #15 >   ;01
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;02
  ev_set < #15, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #15 >   ;01
  ] >   ;03
  ev_inc_1 < #96 >   ;04
  ev_set < #16, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #16 >   ;01
  ] >   ;05
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;06
  ev_set < #16, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #16 >   ;01
  ] >   ;07
  ev_inc_1 < #96 >   ;08
  ev_set < #17, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #17 >   ;01
  ] >   ;09
  ev_setc_6 < #00, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;0A
  ev_set < #17, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #17 >   ;01
  ] >   ;0B
  ev_set_6 < #$0013, [
    ex_var0c_v1 < #15 >
  ] >   ;0C
  ev_set_5 < #$0015, [
    ex_var0c_v0 < #17 >
  ] >   ;0D
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$FD25 >   ;00
    ex_add_v0 < #0C >   ;01
  ] >   ;0E
  ev_set < #B6, [
    ex_var0c_p3 < #96 >   ;00
    ex_sub_imm < #0D >   ;01
  ] >   ;0F
  ev_set < #20, [
    ex_var0c_v0 < #15 >   ;00
    ex_add_v0 < #16 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm < #14 >   ;03
    ex_mul_v0 < #B6 >   ;04
    ex_div_imm < #64 >   ;05
    ex_add_imm < #03 >   ;06
  ] >   ;10
  ev_set_5 < #$001E, [
    ex_var0c_v0 < #20 >
  ] >   ;11
  ev_set_5 < #$0016, [
    ex_var0c_v0 < #20 >
  ] >   ;12
  ev_set < #21, [
    ex_var0c_v0 < #15 >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm < #14 >   ;02
    ex_mul_v0 < #B6 >   ;03
    ex_div_imm < #64 >   ;04
    ex_add_imm < #03 >   ;05
  ] >   ;13
  ev_set_5 < #$001F, [
    ex_var0c_v0 < #21 >
  ] >   ;14
  ev_set_5 < #$0017, [
    ex_var0c_v0 < #21 >
  ] >   ;15
  ev_set < #22, [
    ex_var0c_v0 < #17 >   ;00
    ex_add_v0 < #16 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm < #14 >   ;03
    ex_mul_v0 < #B6 >   ;04
    ex_div_imm < #64 >   ;05
    ex_add_imm < #03 >   ;06
  ] >   ;16
  ev_set_5 < #$0020, [
    ex_var0c_v0 < #22 >
  ] >   ;17
  ev_set_5 < #$0018, [
    ex_var0c_v0 < #22 >
  ] >   ;18
  ev_set < #23, [
    ex_var0c_v0 < #16 >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm < #14 >   ;02
    ex_mul_v0 < #B6 >   ;03
    ex_div_imm < #64 >   ;04
    ex_add_imm < #03 >   ;05
  ] >   ;19
  ev_set_5 < #$0021, [
    ex_var0c_v0 < #23 >
  ] >   ;1A
  ev_set_5 < #$0019, [
    ex_var0c_v0 < #23 >
  ] >   ;1B
  ev_set < #24, [
    ex_var0c_v0 < #17 >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm < #14 >   ;02
    ex_mul_v0 < #B6 >   ;03
    ex_div_imm < #64 >   ;04
    ex_add_imm < #03 >   ;05
  ] >   ;1C
  ev_set_5 < #$0022, [
    ex_var0c_v0 < #24 >
  ] >   ;1D
  ev_set_5 < #$001A, [
    ex_var0c_v0 < #24 >
  ] >   ;1E
  ev_set < #25, [
    ex_var0c_v0 < #15 >   ;00
    ex_add_v0 < #17 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm < #14 >   ;03
    ex_mul_v0 < #B6 >   ;04
    ex_div_imm < #64 >   ;05
    ex_add_imm < #03 >   ;06
  ] >   ;1F
  ev_set_5 < #$0023, [
    ex_var0c_v0 < #25 >
  ] >   ;20
  ev_set_5 < #$001B, [
    ex_var0c_v0 < #25 >
  ] >   ;21
  ev_set < #B7, [
    ex_var0c_v0 < #15 >   ;00
    ex_mul_v0 < #15 >   ;01
  ] >   ;22
  ev_set < #B7, [
    ex_var0c_v0 < #16 >   ;00
    ex_mul_v0 < #16 >   ;01
    ex_add_v0 < #B7 >   ;02
  ] >   ;23
  ev_set < #B7, [
    ex_var0c_v0 < #17 >   ;00
    ex_mul_v0 < #17 >   ;01
    ex_add_v0 < #B7 >   ;02
  ] >   ;24
  ev_set < #B8, [
    ex_var0c_v0 < #15 >   ;00
    ex_add_v0 < #16 >   ;01
    ex_add_v0 < #17 >   ;02
    ex_mul_imm < #06 >   ;03
  ] >   ;25
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_sub_v0 < #B8 >   ;01
    ex_add_imm < #1B >   ;02
    ex_div_imm < #02 >   ;03
  ] >   ;26
  ev_set < #26, [
    ex_var0c_imm < #1B >   ;00
    ex_sub_v0 < #B7 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm < #28 >   ;03
    ex_mul_v0 < #B6 >   ;04
    ex_div_imm < #C8 >   ;05
    ex_add_imm < #03 >   ;06
  ] >   ;27
  ev_set_5 < #$0024, [
    ex_var0c_v0 < #26 >
  ] >   ;28
  ev_set_5 < #$001C, [
    ex_var0c_v0 < #26 >
  ] >   ;29
  ev_set < #27, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #03 >   ;01
    ex_add_imm < #28 >   ;02
    ex_mul_v0 < #B6 >   ;03
    ex_div_imm < #C8 >   ;04
    ex_add_imm < #03 >   ;05
  ] >   ;2A
  ev_set_5 < #$0025, [
    ex_var0c_v0 < #27 >
  ] >   ;2B
  ev_set_5 < #$001D, [
    ex_var0c_v0 < #27 >
  ] >   ;2C
  ev_set_6 < #$000E, [
    ex_var0c_v0 < #21 >   ;00
    ex_mul_imm < #0A >   ;01
  ] >   ;2D
  ev_set_6 < #$0010, [
    ex_var0c_v0 < #21 >   ;00
    ex_mul_imm < #0A >   ;01
  ] >   ;2E
  ev_set < #B6, [
    ex_var0c_v0 < #14 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;2F
  ev_set_1 < #96, [
    ex_var0c_v0 < #14 >   ;00
    ex_and_imm < #0F >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_add_imm16 < #$FBF0 >   ;03
  ] >   ;30
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;31
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #04 >   ;02
    ex_add_imm16 < #$FC38 >   ;03
  ] >   ;32
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$0053 >
  ] >   ;33
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;34
  ev_inc_1 < #98 >   ;35
  ev_inc_1 < #98 >   ;36
  ev_inc_1 < #96 >   ;37
  ev_inc_1 < #96 >   ;38
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;39
  ev_set < #F1, [
    ex_var0c_imm < #FF >
  ] >   ;3A
  ev_set_1 < #ED, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #02 >   ;01
  ] >   ;3B
  ev_set_1 < #EF, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #0D >   ;01
  ] >   ;3C
  ev_jsr < &event_script_0ED2B1 >   ;3D
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #0E >   ;02
    ex_add_imm16 < #$FC54 >   ;03
  ] >   ;3E
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$0045 >
  ] >   ;3F
]!

event_script_0EB917 [
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;00
  ev_inc_1 < #98 >   ;01
  ev_setc_1 < #98, [
    ex_var0c_imm16 < #$0052 >
  ] >   ;02
  ev_goto < &event_script_0EB930 >   ;03
  ev_inc_1 < #98 >   ;04
  ev_inc_1 < #96 >   ;05
  ev_inc_1 < #96 >   ;06
  ev_goto < &event_script_0EB917 >   ;07
]!

event_script_0EB930 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$FCB6 >   ;02
  ] >   ;00
  ev_set_5 < #$0066, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_setc < #B6, [
    ex_var0d_imm < #80 >
  ] >   ;02
  ev_goto < &event_script_0EB97B >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #0C >   ;00
    ex_add_imm16 < #$FC30 >   ;01
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_add_imm16 < #$0026 >   ;01
  ] >   ;06
  ev_set_3 < #96, [
    ex_var0c_v0 < #24 >
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #0A >   ;01
  ] >   ;08
  ev_set_3 < #96, [
    ex_var0c_v0 < #24 >
  ] >   ;09
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$003A >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;0A
  ev_set_3 < #96, [
    ex_var0c_imm < #01 >
  ] >   ;0B
]!

event_script_0EB97B [
  ev_set_1 < #96, [
    ex_var0c_v0 < #0C >   ;00
    ex_mul_imm < #03 >   ;01
    ex_add_imm16 < #$FCBD >   ;02
  ] >   ;00
  ev_set < #BB, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_set_1 < #96, [
    ex_var0c_p4 < #96 >
  ] >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$101D >
  ] >   ;04
]!

event_script_0EB997 [
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;00
  ev_dec < #BB >   ;01
  ev_setc < #BB, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0EB9B1 >   ;03
  ev_inc_1 < #98 >   ;04
  ev_inc_1 < #98 >   ;05
  ev_inc_1 < #96 >   ;06
  ev_inc_1 < #96 >   ;07
  ev_goto < &event_script_0EB997 >   ;08
]!

event_script_0EB9B1 [
  ev_set_1 < #ED, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #02 >   ;01
  ] >   ;00
  ev_set_1 < #EF, [
    ex_var0c_imm16 < #$109C >
  ] >   ;01
  ev_jsr < &event_script_0ED2B1 >   ;02
  ev_set_1 < #96, [
    ex_var0c_v0 < #0C >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$FD15 >   ;02
  ] >   ;03
  ev_set_6 < #$1006, [
    ex_var0c_p4 < #96 >
  ] >   ;04
  ev_set_5 < #$1008, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_set_5 < #$1122, [
    ex_var0c_imm < #08 >
  ] >   ;06
  ev_setc < #0C, [
    ex_var0c_imm < #00 >
  ] >   ;07
  ev_set_5 < #$0712, [
    ex_var0c_v0 < #14 >
  ] >   ;08
  ev_end <  >   ;09
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields".

event_script_cape_rock_overlay [
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0EB9EE [
  ev_jsr < &event_script_0ED52B >   ;00
  ev_inc < #00 >   ;01
  ev_setc < #00, [
    ex_var0f_imm < #1C >
  ] >   ;02
  ev_goto < &event_script_0EB9EE >   ;03
  ev_set_5 < #$1701, [
    ex_varabs_v0 < #$1121 >
  ] >   ;04
  ev_goto < &event_script_unreferenced_11 >   ;05
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

event_script_city_overlay [
  ev_set < #F6, [
    ex_var0c_imm < #02 >
  ] >   ;00
  ev_jsr < &event_script_0ED1A9 >   ;01
  ev_setc < #B6, [
    ex_var0c_imm < #F8 >
  ] >   ;02
  ev_goto < &event_script_0EBE9B >   ;03
  ev_setc < #B6, [
    ex_var0c_imm < #FD >
  ] >   ;04
  ev_goto < &event_script_0EBF2C >   ;05
  ev_setc < #B6, [
    ex_var0c_imm < #2C >
  ] >   ;06
  ev_goto < &event_script_0EC031 >   ;07
  ev_setc < #B6, [
    ex_var0c_imm < #F0 >
  ] >   ;08
  ev_goto < &event_script_0EC46D >   ;09
  ev_setc < #B6, [
    ex_var0c_imm < #F4 >
  ] >   ;0A
  ev_goto < &event_script_0EC4C0 >   ;0B
  ev_setc < #B6, [
    ex_var0d_imm < #40 >
  ] >   ;0C
  ev_goto < &event_script_0EBA8D >   ;0D
  ev_setc < #B6, [
    ex_var0d_imm < #60 >
  ] >   ;0E
  ev_goto < &event_script_0EC1C3 >   ;0F
  ev_setc < #B6, [
    ex_var10_imm < #80 >
  ] >   ;10
  ev_goto < &event_script_0EBD77 >   ;11
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_sub_imm < #60 >   ;01
    ex_mul_imm < #03 >   ;02
    ex_add_imm16 < #$BC00 >   ;03
  ] >   ;12
  ev_setc < #B6, [
    ex_var10_imm < #78 >
  ] >   ;13
  ev_goto < &event_script_0EBA6C >   ;14
  ev_set_6 < #$15F0, [
    ex_var0c_imm16 < #$0FF1 >
  ] >   ;15
  ev_call < #$8005, #01 >   ;16
]!

event_script_0EBA6C [
  ev_bank < #09 >   ;00
  ev_set_5 < #$1701, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_set_6 < #$15F0, [
    ex_var0c_p4 < #96 >
  ] >   ;03
  ev_bank < #1D >   ;04
  ev_set_5 < #$1121, [
    ex_varabs_v0 < #$1701 >
  ] >   ;05
  ev_jsr < &event_script_0ED390 >   ;06
  ev_call < #$8005, #01 >   ;07
]!

event_script_0EBA8C [
  ev_end <  >
]!

event_script_0EBA8D [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0101 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_set < #B8, [
    ex_var0c_imm < #20 >
  ] >   ;02
  ev_jsr < &event_script_0ED439 >   ;03
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EBAA8 >   ;05
  ev_end <  >   ;06
]!

event_script_0EBAA8 [
  ev_jsr < &event_script_0ED447 >   ;00
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EBAC6 >   ;02
  ev_setc < #B7, [
    ex_var0c_imm < #01 >
  ] >   ;03
  ev_goto < &event_script_0EBBE8 >   ;04
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$00FF >
  ] >   ;05
  ev_jsr < &event_script_0ED720 >   ;06
  ev_end <  >   ;07
]!

event_script_0EBAC6 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_imm16 < #$AF00 >   ;02
  ] >   ;00
  ev_bank < #09 >   ;01
  ev_set_1 < #55, [
    ex_var0c_p4 < #96 >
  ] >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #96 >   ;04
  ev_set_1 < #57, [
    ex_var0c_p4 < #96 >
  ] >   ;05
  ev_bank < #1D >   ;06
]!

event_script_0EBAE2 [
  ev_jsr < &event_script_0EC5AE >
]!

event_script_0EBAE5 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$1355 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$13DD >   ;02
  ] >   ;01
  ev_set_4 < #98, [
    ex_var0c_p3 < #96 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;02
  ev_set_1 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$F840 >   ;02
  ] >   ;03
  ev_set_1 < #98, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1300 >   ;02
  ] >   ;04
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;05
  ev_inc < #BB >   ;06
  ev_setc < #BB, [
    ex_var0f_imm < #03 >
  ] >   ;07
  ev_goto < &event_script_0EBAE5 >   ;08
]!

event_script_0EBB24 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0115 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_jsr < &event_script_0ED439 >   ;03
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EBA8D >   ;05
  ev_jsr < &event_script_0ED447 >   ;06
  ev_set_1 < #96, [
    ex_var0c_v0 < #B7 >   ;00
    ex_add_imm16 < #$1355 >   ;01
  ] >   ;07
  ev_set < #73, [
    ex_var0c_p3 < #96 >
  ] >   ;08
  ev_jsr < &event_script_0EC3B5 >   ;09
  ev_setc < #68, [
    ex_var0e_v0 < #F1 >
  ] >   ;0A
  ev_goto < &event_script_0EBB6F >   ;0B
  ev_setc < #68, [
    ex_var0d_v0 < #F1 >
  ] >   ;0C
  ev_goto < &event_script_0EBB69 >   ;0D
  ev_setc_1 < #D7, [
    ex_var10_v1 < #C1 >
  ] >   ;0E
  ev_goto < &event_script_0EBB6F >   ;0F
]!

event_script_0EBB69 [
  ev_jsr < &event_script_0EC3E3 >   ;00
  ev_goto < &event_script_0EBB24 >   ;01
]!

event_script_0EBB6F [
  ev_set_1 < #E5, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_add_imm16 < #$BE00 >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$1300 >
  ] >   ;02
  ev_bank < #09 >   ;03
  ev_set_1 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_mul_imm < #20 >   ;01
    ex_add_imm16 < #$F700 >   ;02
  ] >   ;04
  ev_bank < #1C >   ;05
]!

event_script_0EBB95 [
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;00
  ev_inc_1 < #98 >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #96 >   ;04
  ev_setc_1 < #98, [
    ex_var0d_imm16 < #$1320 >
  ] >   ;05
  ev_goto < &event_script_0EBB95 >   ;06
  ev_bank < #1D >   ;07
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0116 >
  ] >   ;08
  ev_jsr < &event_script_0ED720 >   ;09
  ev_set < #B8, [
    ex_var0c_imm < #20 >
  ] >   ;0A
  ev_jsr < &event_script_0ED439 >   ;0B
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;0C
  ev_goto < &event_script_0EBAE2 >   ;0D
  ev_jsr < &event_script_0ED447 >   ;0E
  ev_setc < #B7, [
    ex_var0c_imm < #01 >
  ] >   ;0F
  ev_goto < &event_script_0EBAE2 >   ;10
  ev_set < #B7, [
    ex_var0c_v0 < #73 >
  ] >   ;11
  ev_jsr < &event_script_0ED735 >   ;12
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;13
  ev_goto < &event_script_0EBD19 >   ;14
  ev_jsr < &event_script_0EC3EE >   ;15
  ev_goto < &event_script_0EBAE2 >   ;16
]!

event_script_0EBBE8 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0117 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_jsr < &event_script_0ED439 >   ;03
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EBA8D >   ;05
  ev_set_1 < #96, [
    ex_varabs_v1 < #$161C >
  ] >   ;06
  ev_set < #BB, [
    ex_var0c_v1 < #96 >   ;00
    ex_sub_imm16 < #$101D >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;07
  ev_set_1 < #73, [
    ex_var0c_p4 < #96 >
  ] >   ;08
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$F140 >   ;02
  ] >   ;09
  ev_set < #76, [
    ex_var0c_p3 < #96 >
  ] >   ;0A
  ev_inc_1 < #96 >   ;0B
  ev_setc < #76, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_goto < &event_script_0EBC38 >   ;0D
  ev_set < #76, [
    ex_var0c_imm < #01 >
  ] >   ;0E
  ev_goto < &event_script_0EBC3D >   ;0F
]!

event_script_0EBC38 [
  ev_set < #76, [
    ex_var0c_p3 < #96 >
  ] >
]!

event_script_0EBC3D [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$F840 >   ;02
  ] >   ;00
  ev_set_1 < #D7, [
    ex_var0c_p4 < #96 >   ;00
    ex_mul_v0 < #74 >   ;01
    ex_div_v0 < #76 >   ;02
    ex_div_imm < #02 >   ;03
  ] >   ;01
  ev_set_1 < #E5, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;02
  ev_set_1 < #00, [
    ex_var0c_v1 < #D7 >
  ] >   ;03
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0118 >
  ] >   ;04
  ev_jsr < &event_script_0ED720 >   ;05
  ev_set < #B8, [
    ex_var0c_imm < #20 >
  ] >   ;06
  ev_jsr < &event_script_0ED439 >   ;07
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;08
  ev_goto < &event_script_0EBBE8 >   ;09
  ev_jsr < &event_script_0ED447 >   ;0A
  ev_setc < #B7, [
    ex_var0c_imm < #01 >
  ] >   ;0B
  ev_goto < &event_script_0EBBE8 >   ;0C
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$101D >   ;02
  ] >   ;0D
  ev_set_4 < #96, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;0E
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;0F
  ev_set < #F1, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_div_imm16 < #$2710 >   ;01
  ] >   ;10
  ev_set_1 < #D7, [
    ex_var0c_v0 < #F1 >   ;00
    ex_mul_imm16 < #$2710 >   ;01
  ] >   ;11
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_sub_v1 < #D7 >   ;01
  ] >   ;12
  ev_set_5 < #$1008, [
    ex_varabs_v0 < #$1008 >   ;00
    ex_add_v0 < #F1 >   ;01
  ] >   ;13
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0185 >
  ] >   ;14
  ev_jsr < &event_script_0ED720 >   ;15
  ev_end <  >   ;16
]!
---------------------------------------------

binary_0EBCCD [
  ev_set < #B6, [
    ex_varabs_v0 < #$119D >
  ] >   ;00
  ev_set_1 < #00, [
    ex_varabs_v1 < #$1125 >   ;00
    ex_div_imm < #64 >   ;01
    ex_mul_imm < #32 >   ;02
    ex_add_imm < #0A >   ;03
    ex_mul_v0 < #B6 >   ;04
  ] >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0188 >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_jsr < &event_script_0EB44B >   ;04
  ev_return <  >   ;05
]!
---------------------------------------------

event_script_unreferenced_11 [
  ev_set < #C3, [
    ex_varabs_v0 < #$1701 >
  ] >   ;00
  ev_setc < #C3, [
    ex_var0d_imm < #80 >
  ] >   ;01
  ev_set_5 < #$1121, [
    ex_varabs_v0 < #$1701 >
  ] >   ;02
  ev_jsr < &event_script_0ED390 >   ;03
  ev_end <  >   ;04
]!
---------------------------------------------

event_script_2nd_01 [
  ev_call < #$8004, #04 >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The script table: entry bodies and names".

event_script_town_forwarder_a [
  ev_jsr < &event_script_0ED7A5 >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_unreferenced_4 [
  ev_jsr < &event_script_0ED735 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_goto < &event_script_0EBD24 >   ;02
]!

event_script_0EBD19 [
  ev_set_1 < #E5, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;00
  ev_end <  >   ;01
]!

event_script_0EBD24 [
  ev_end <  >
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The script table: entry bodies and names".

event_script_town_forwarder_b [
  ev_jsr < &event_script_0EB44B >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

event_script_plateau_town_overlay [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set < #00, [
    ex_var0c_imm < #00 >
  ] >   ;01
]!

event_script_0EBD31 [
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$0010 >   ;02
  ] >   ;00
  ev_set_1 < #12, [
    ex_var0c_p4 < #96 >
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$000E >   ;02
  ] >   ;02
  ev_setc_4 < #98, [
    ex_var0d_v1 < #12 >
  ] >   ;03
  ev_goto < &event_script_0EBD60 >   ;04
  ev_inc < #00 >   ;05
  ev_setc < #00, [
    ex_varabs_v0 < #$119D >
  ] >   ;06
  ev_goto < &event_script_0EBD66 >   ;07
  ev_goto < &event_script_0EBD31 >   ;08
]!

event_script_0EBD60 [
  ev_set_5 < #$10BC, [
    ex_var0c_imm < #01 >
  ] >
]!

event_script_0EBD66 [
  ev_end <  >
]!

event_script_0EBD67 [
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_setc_6 < #D0, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #F0 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EBF89 >   ;02
]!

event_script_0EBD77 [
  ev_set_5 < #$10B5, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_jsr < &event_script_0ED719 >   ;01
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;02
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #06 >   ;02
    ex_add_imm16 < #$AC00 >   ;03
  ] >   ;03
  ev_jsr < &event_script_0EBE19 >   ;04
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;05
  ev_goto < &event_script_0EBA8C >   ;06
  ev_set_1 < #F7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_add_imm16 < #$0E00 >   ;01
  ] >   ;07
  ev_setc_6 < #02, [
    ex_varabs_v0 < #$10BC >
  ] >   ;08
  ev_jsr < &event_script_0ED4FD >   ;09
  ev_jsr < &event_script_0E807C >   ;0A
  ev_set_5 < #$10BB, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_set_1 < #96, [
    ex_var0c_v0 < #F2 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #06 >   ;02
    ex_add_imm16 < #$AC02 >   ;03
  ] >   ;0C
  ev_jsr < &event_script_0ED719 >   ;0D
  ev_jsr < &event_script_0EBE19 >   ;0E
  ev_jsr < &event_script_0ED7DA >   ;0F
  ev_set < #B7, [
    ex_varabs_v0 < #$10BC >
  ] >   ;10
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;11
  ev_goto < &event_script_0EBDF0 >   ;12
  ev_setc < #B7, [
    ex_var0c_imm < #01 >
  ] >   ;13
  ev_goto < &event_script_0EBDEA >   ;14
  ev_setc < #B7, [
    ex_var0c_imm < #02 >
  ] >   ;15
  ev_goto < &event_script_0EBE0F >   ;16
]!

event_script_0EBDEA [
  ev_jsr < &event_script_0ED390 >   ;00
  ev_jsr < &event_script_0ED51F >   ;01
]!

event_script_0EBDF0 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #F2 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #06 >   ;02
    ex_add_imm16 < #$AC04 >   ;03
  ] >   ;00
  ev_jsr < &event_script_0ED719 >   ;01
  ev_jsr < &event_script_0EBE19 >   ;02
  ev_jsr < &event_script_0ED390 >   ;03
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;04
  ev_goto < &event_script_2nd_08 >   ;05
  ev_end <  >   ;06
]!

event_script_0EBE0F [
  ev_jsr < &event_script_0ED390 >   ;00
  ev_call < #$800B, #01 >   ;01
  ev_goto < &event_script_0EBDF0 >   ;02
]!

event_script_0EBE19 [
  ev_bank < #09 >   ;00
  ev_set_6 < #$1990, [
    ex_var0c_p4 < #96 >
  ] >   ;01
  ev_bank < #1D >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_return <  >   ;04
]!
---------------------------------------------

event_script_field_overlay_stub [
  ev_set_5 < #$2100, [
    ex_var0c_imm < #07 >
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Content dump and the script command map"; rs1-baserom RUNBOOK.md "The script table: entry bodies and names"; rs1-baserom RUNBOOK.md "5.31 Bank $1C text and name tables"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_unreferenced_8 [
  ev_set_1 < #B4, [
    ex_varabs_v1 < #$1125 >
  ] >   ;00
  ev_setc_1 < #B4, [
    ex_var0d_v1 < #00 >
  ] >   ;01
  ev_set_6 < #$1125, [
    ex_var0c_v1 < #00 >
  ] >   ;02
  ev_goto < &event_script_2nd_08 >   ;03
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_2nd_03 [
  ev_call < #$8005, #01 >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_04 [
  ev_set_1 < #F2, [
    ex_varabs_v1 < #$109D >
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_05 [
  ev_set_6 < #$109D, [
    ex_var0c_v1 < #F2 >
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_06 [
  ev_set_1 < #96, [
    ex_varabs_v1 < #$1009 >   ;00
    ex_sub_imm16 < #$0500 >   ;01
    ex_mul_imm < #04 >   ;02
    ex_add_imm16 < #$E800 >   ;03
  ] >   ;00
  ev_bank < #19 >   ;01
  ev_set_1 < #B4, [
    ex_var0c_p4 < #96 >   ;00
    ex_and_imm16 < #$01FF >   ;01
    ex_add_imm16 < #$BCE0 >   ;02
  ] >   ;02
  ev_bank < #09 >   ;03
  ev_set < #B6, [
    ex_var0c_p3 < #B4 >
  ] >   ;04
  ev_bank < #1D >   ;05
  ev_set_6 < #$15F0, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$0D00 >   ;02
  ] >   ;06
  ev_setc_6 < #80, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;07
  ev_set_5 < #$10FC, [
    ex_var0c_imm < #00 >
  ] >   ;08
  ev_goto < &event_script_2nd_03 >   ;09
]!
---------------------------------------------

event_script_2nd_07 [
  ev_set_4 < #FE, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;00
  ev_end <  >   ;01
]!

event_script_0EBE9B [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$035A >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;04
  ev_end <  >   ;05
]!
---------------------------------------------

binary_0EBEB4 [
  #20   ;00
  #F7   ;01
  #EC   ;02
  #D4   ;03
  #0E   ;04
  #1F   ;05
  #05   ;06
  #7C   ;07
  #80   ;08
  #05   ;09
  #DA   ;0A
  #D7   ;0B
  #03   ;0C
  #0B   ;0D
  #80   ;0E
  #01   ;0F
  #05   ;10
  #90   ;11
  #D3   ;12
  #C0   ;13
  #90   ;14
  #19   ;15
  #EC   ;16
  #75   ;17
  #03   ;18
  #1F   ;19
  #05   ;1A
  #20   ;1B
  #D7   ;1C
  #20   ;1D
  #F7   ;1E
  #EC   ;1F
  #D5   ;20
  #0E   ;21
  #1F   ;22
  #05   ;23
  #7C   ;24
  #80   ;25
  #05   ;26
  #DA   ;27
  #D7   ;28
  #03   ;29
  #0B   ;2A
  #80   ;2B
  #01   ;2C
  #05   ;2D
  #90   ;2E
  #D3   ;2F
  #C0   ;30
  #90   ;31
  #19   ;32
  #EC   ;33
  #75   ;34
  #03   ;35
  #1F   ;36
  #05   ;37
  #20   ;38
  #D7   ;39
  #20   ;3A
  #F7   ;3B
  #EC   ;3C
  #D6   ;3D
  #0E   ;3E
  #1F   ;3F
  #05   ;40
  #7C   ;41
  #80   ;42
  #05   ;43
  #DA   ;44
  #D7   ;45
  #03   ;46
  #0B   ;47
  #80   ;48
  #01   ;49
  #05   ;4A
  #90   ;4B
  #D3   ;4C
  #C0   ;4D
  #90   ;4E
  #19   ;4F
  #EC   ;50
  #1A   ;51
  #02   ;52
  #1F   ;53
  #05   ;54
  #20   ;55
  #D7   ;56
  #20   ;57
  #F7   ;58
  #EC   ;59
  #D7   ;5A
  #0E   ;5B
  #1F   ;5C
  #05   ;5D
  #7C   ;5E
  #80   ;5F
  #05   ;60
  #DA   ;61
  #D7   ;62
  #03   ;63
  #0B   ;64
  #80   ;65
  #01   ;66
  #05   ;67
  #90   ;68
  #D3   ;69
  #C0   ;6A
  #90   ;6B
  #19   ;6C
  #EC   ;6D
  #38   ;6E
  #02   ;6F
  #1F   ;70
  #05   ;71
  #20   ;72
  #D7   ;73
  #05   ;74
  #19   ;75
  #D7   ;76
  #1F   ;77
]
---------------------------------------------

event_script_0EBF2C [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0396 >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;04
  ev_goto < &event_script_0EBA8C >   ;05
  ev_set_1 < #F7, [
    ex_var0c_imm16 < #$0EC1 >
  ] >   ;06
  ev_jsr < &event_script_0E807C >   ;07
  ev_jsr < &event_script_0ED7DA >   ;08
  ev_jsr < &event_script_0ED390 >   ;09
  ev_call < #$800B, #01 >   ;0A
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$017E >
  ] >   ;0B
  ev_jsr < &event_script_0ED720 >   ;0C
  ev_set_1 < #F7, [
    ex_varabs_v0 < #$10C8 >   ;00
    ex_and_imm < #04 >   ;01
    ex_shr_imm < #02 >   ;02
    ex_var0c_imm16 < #$0EC2 >   ;03
  ] >   ;0D
  ev_jsr < &event_script_0E807C >   ;0E
  ev_jsr < &event_script_0ED7DA >   ;0F
  ev_jsr < &event_script_0ED390 >   ;10
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$00EF >
  ] >   ;11
  ev_jsr < &event_script_0ED720 >   ;12
  ev_call < #$800B, #01 >   ;13
  ev_end <  >   ;14
]!

event_script_0EBF89 [
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;00
  ev_set_1 < #F7, [
    ex_var0c_v0 < #F2 >   ;00
    ex_and_imm < #0F >   ;01
    ex_add_imm16 < #$0E00 >   ;02
  ] >   ;01
  ev_set < #B6, [
    ex_varabs_v0 < #$10D9 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;02
  ev_setc < #B6, [
    ex_var0e_imm < #00 >
  ] >   ;03
  ev_goto < &event_script_0EBFB8 >   ;04
  ev_set < #B6, [
    ex_varabs_v0 < #$10BF >   ;00
    ex_and_imm < #F0 >   ;01
  ] >   ;05
  ev_setc < #B6, [
    ex_var0c_imm < #F0 >
  ] >   ;06
  ev_goto < &event_script_0EBFC2 >   ;07
]!

event_script_0EBFB8 [
  ev_jsr < &event_script_0E807C >   ;00
  ev_jsr < &event_script_0ED7DA >   ;01
  ev_jsr < &event_script_0ED390 >   ;02
  ev_end <  >   ;03
]!

event_script_0EBFC2 [
  ev_set_5 < #$10BB, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_jsr < &event_script_0E807C >   ;01
  ev_jsr < &event_script_0ED7DA >   ;02
  ev_setc_6 < #04, [
    ex_varabs_v0 < #$10B5 >   ;00
    ex_and_imm < #04 >   ;01
  ] >   ;03
  ev_goto < &event_script_0EBFDF >   ;04
  ev_jsr < &event_script_0ED390 >   ;05
  ev_goto < &event_script_2nd_08 >   ;06
]!

event_script_0EBFDF [
  ev_set_6 < #$10FB, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_call < #$800B, #01 >   ;01
  ev_set_6 < #$1133, [
    ex_varabs_v1 < #$100B >   ;00
    ex_add_imm16 < #$0009 >   ;01
  ] >   ;02
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0052 >
  ] >   ;03
  ev_jsr < &event_script_0ED720 >   ;04
  ev_jsr < &event_script_0ED4FD >   ;05
  ev_set_1 < #F7, [
    ex_var0c_v0 < #F2 >   ;00
    ex_and_imm < #0F >   ;01
    ex_add_imm16 < #$0E00 >   ;02
  ] >   ;06
  ev_set_5 < #$1000, [
    ex_var0c_imm < #02 >
  ] >   ;07
  ev_jsr < &event_script_0E807C >   ;08
  ev_jsr < &event_script_0ED7DA >   ;09
  ev_set_5 < #$1700, [
    ex_var0c_imm < #01 >
  ] >   ;0A
  ev_set_5 < #$1702, [
    ex_var0c_imm < #00 >
  ] >   ;0B
  ev_call < #$8004, #04 >   ;0C
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$000F >
  ] >   ;0D
  ev_jsr < &event_script_0ED720 >   ;0E
  ev_end <  >   ;0F
]!

event_script_0EC031 [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$02EE >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;04
  ev_goto < &event_script_0EBA8D >   ;05
  ev_set_1 < #F7, [
    ex_var0c_imm16 < #$0E9B >
  ] >   ;06
  ev_jsr < &event_script_0E807C >   ;07
  ev_jsr < &event_script_0ED7DA >   ;08
  ev_jsr < &event_script_0ED390 >   ;09
  ev_call < #$800B, #01 >   ;0A
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$008C >
  ] >   ;0B
  ev_jsr < &event_script_0ED720 >   ;0C
  ev_end <  >   ;0D
]!
---------------------------------------------

event_script_2nd_08 [
  ev_jsr < &event_script_0ED719 >
]!

event_script_0EC06D [
  ev_jsr < &event_script_0EC08F >   ;00
  ev_setc_1 < #C1, [
    ex_var10_v1 < #B4 >
  ] >   ;01
  ev_goto < &event_script_0EC079 >   ;02
  ev_end <  >   ;03
]!

event_script_0EC079 [
  ev_set_5 < #$10F5, [
    ex_varabs_v0 < #$10F5 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ED455 >   ;01
  ev_set_5 < #$10BC, [
    ex_var0c_imm < #01 >
  ] >   ;02
  ev_goto < &event_script_0EC06D >   ;03
  ev_end <  >   ;04
]!

event_script_0EC08F [
  ev_set_1 < #96, [
    ex_varabs_v0 < #$10F5 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$BC60 >   ;02
  ] >   ;00
  ev_bank < #09 >   ;01
  ev_set_1 < #B4, [
    ex_var0c_p4 < #96 >
  ] >   ;02
  ev_bank < #1D >   ;03
  ev_set_1 < #C1, [
    ex_varabs_v1 < #$1125 >
  ] >   ;04
  ev_return <  >   ;05
]!
---------------------------------------------

event_script_2nd_09 [
  ev_set_1 < #B4, [
    ex_varabs_v1 < #$1006 >
  ] >   ;00
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_sub_v0 < #00 >   ;01
  ] >   ;01
  ev_setc_1 < #B4, [
    ex_var0d_v0 < #00 >
  ] >   ;02
  ev_set_6 < #$1006, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_end <  >   ;04
]!
---------------------------------------------

event_script_2nd_0A [
  ev_set_1 < #F2, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0EC5AE >   ;01
]!

event_script_0EC0CF [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v1 < #F2 >   ;02
    ex_add_imm16 < #$001E >   ;03
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_v1 < #96 >   ;00
    ex_sub_imm < #08 >   ;01
  ] >   ;01
  ev_set_4 < #96, [
    ex_var0c_p4 < #98 >
  ] >   ;02
  ev_inc < #BB >   ;03
  ev_setc < #BB, [
    ex_var0f_imm < #03 >
  ] >   ;04
  ev_goto < &event_script_0EC0CF >   ;05
  ev_jsr < &event_script_0ED52B >   ;06
  ev_end <  >   ;07
]!
---------------------------------------------

event_script_2nd_0B [
  ev_set_1 < #00, [
    ex_varabs_v0 < #$10DB >   ;00
    ex_and_imm < #0F >   ;01
    ex_mul_imm < #32 >   ;02
  ] >   ;00
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_v1 < #00 >   ;01
  ] >   ;01
  ev_set_5 < #$1701, [
    ex_var0c_imm < #86 >
  ] >   ;02
  ev_goto < &event_script_unreferenced_11 >   ;03
]!
---------------------------------------------

event_script_2nd_0C [
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$10FC >
  ] >   ;00
  ev_goto < &event_script_0EBA8C >   ;01
  ev_set_1 < #96, [
    ex_varabs_v0 < #$10FC >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_imm16 < #$100C >   ;02
  ] >   ;02
  ev_setc_6 < #20, [
    ex_varabs_v0 < #$11A0 >   ;00
    ex_and_imm < #20 >   ;01
  ] >   ;03
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;04
  ev_setc_6 < #10, [
    ex_varabs_v0 < #$11A0 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;05
  ev_goto < &event_script_0EC147 >   ;06
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;07
  ev_end <  >   ;08
]!

event_script_0EC147 [
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_0D [
  ev_set_1 < #D7, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_v1 < #00 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ED6BE >   ;01
  ev_end <  >   ;02
]!
---------------------------------------------

event_script_2nd_0F [
  ev_set_5 < #$000A, [
    ex_varabs_v0 < #$000A >   ;00
    ex_add_imm < #04 >   ;01
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_10 [
  ev_set_5 < #$000A, [
    ex_varabs_v0 < #$000A >   ;00
    ex_sub_imm < #04 >   ;01
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

event_script_2nd_11 [
  ev_set_1 < #D7, [
    ex_varabs_v0 < #$119D >   ;00
    ex_mul_v1 < #00 >   ;01
  ] >
]!
---------------------------------------------

event_script_2nd_15 [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set_1 < #B4, [
    ex_varabs_v1 < #$1006 >
  ] >   ;01
  ev_set < #B6, [
    ex_varabs_v0 < #$1008 >
  ] >   ;02
  ev_setc_1 < #D7, [
    ex_var0e_imm16 < #$2710 >   ;00
    ex_mul_v0 < #B6 >   ;01
    ex_add_v1 < #B4 >   ;02
  ] >   ;03
  ev_goto < &event_script_0EC1BC >   ;04
]!

event_script_0EC193 [
  ev_setc_1 < #D7, [
    ex_var0f_v1 < #B4 >
  ] >   ;00
  ev_goto < &event_script_0EC1A8 >   ;01
  ev_dec < #B6 >   ;02
  ev_set_1 < #B4, [
    ex_var0c_v1 < #B4 >   ;00
    ex_add_imm16 < #$2710 >   ;01
  ] >   ;03
  ev_goto < &event_script_0EC193 >   ;04
]!

event_script_0EC1A8 [
  ev_set_1 < #B4, [
    ex_var0c_v1 < #B4 >   ;00
    ex_sub_v1 < #D7 >   ;01
  ] >   ;00
  ev_set_6 < #$1006, [
    ex_var0c_v1 < #B4 >
  ] >   ;01
  ev_set_5 < #$1008, [
    ex_var0c_v0 < #B6 >
  ] >   ;02
  ev_end <  >   ;03
]!

event_script_0EC1BC [
  ev_set_5 < #$10BC, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_end <  >   ;01
]!

event_script_0EC1C3 [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_set < #F2, [
    ex_var0c_v0 < #B6 >
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;02
  ev_set < #D6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;03
  ev_setc_6 < #01, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;04
  ev_set < #D6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;05
  ev_set_1 < #00, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm < #3F >   ;02
  ] >   ;06
  ev_set_1 < #02, [
    ex_var0c_v0 < #D6 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm < #3F >   ;02
  ] >   ;07
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0106 >
  ] >   ;08
  ev_jsr < &event_script_0ED720 >   ;09
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$10BC >
  ] >   ;0A
  ev_goto < &event_script_0EBA8C >   ;0B
]!

event_script_0EC20E [
  ev_jsr < &event_script_0EC5AE >
]!

event_script_0EC211 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$13DD >   ;02
  ] >   ;00
  ev_set_4 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #BB >   ;02
    ex_mul_imm < #0A >   ;03
    ex_add_imm16 < #$D420 >   ;04
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1300 >   ;02
  ] >   ;02
  ev_set_1 < #9A, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #BB >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_imm16 < #$FA20 >   ;04
  ] >   ;03
  ev_set_4 < #96, [
    ex_var0c_p4 < #9A >
  ] >   ;04
  ev_inc < #BB >   ;05
  ev_setc < #BB, [
    ex_var0f_imm < #07 >
  ] >   ;06
  ev_goto < &event_script_0EC211 >   ;07
]!

event_script_0EC250 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0119 >
  ] >   ;00
  ev_setc < #F2, [
    ex_var10_imm < #50 >
  ] >   ;01
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$011A >
  ] >   ;02
  ev_jsr < &event_script_0ED720 >   ;03
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_jsr < &event_script_0ED439 >   ;05
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;06
  ev_goto < &event_script_0EBA8C >   ;07
  ev_jsr < &event_script_0ED447 >   ;08
  ev_set < #73, [
    ex_var0c_v0 < #B7 >
  ] >   ;09
  ev_jsr < &event_script_0EC3B5 >   ;0A
  ev_setc < #68, [
    ex_var0e_v0 < #F1 >
  ] >   ;0B
  ev_goto < &event_script_0EC29F >   ;0C
  ev_setc < #68, [
    ex_var0d_v0 < #F1 >
  ] >   ;0D
  ev_goto < &event_script_0EC299 >   ;0E
  ev_setc_1 < #D7, [
    ex_var10_v1 < #C1 >
  ] >   ;0F
  ev_goto < &event_script_0EC29F >   ;10
]!

event_script_0EC299 [
  ev_jsr < &event_script_0EC3E3 >   ;00
  ev_goto < &event_script_0EC250 >   ;01
]!

event_script_0EC29F [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #73 >   ;02
    ex_add_imm16 < #$BEF0 >   ;03
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$1300 >
  ] >   ;01
  ev_bank < #09 >   ;02
  ev_set_1 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_mul_imm < #20 >   ;01
    ex_add_imm16 < #$F700 >   ;02
  ] >   ;03
  ev_bank < #1C >   ;04
]!

event_script_0EC2BF [
  ev_set_4 < #98, [
    ex_var0c_p4 < #96 >
  ] >   ;00
  ev_inc_1 < #98 >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #96 >   ;03
  ev_inc_1 < #96 >   ;04
  ev_setc_1 < #98, [
    ex_var0d_imm16 < #$1320 >
  ] >   ;05
  ev_goto < &event_script_0EC2BF >   ;06
  ev_bank < #1D >   ;07
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$011B >
  ] >   ;08
  ev_jsr < &event_script_0ED720 >   ;09
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$011C >
  ] >   ;0A
  ev_jsr < &event_script_0ED720 >   ;0B
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_jsr < &event_script_0ED439 >   ;0D
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;0E
  ev_goto < &event_script_0EC20E >   ;0F
  ev_jsr < &event_script_0ED447 >   ;10
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;11
  ev_goto < &event_script_0EC20E >   ;12
  ev_dec < #B7 >   ;13
  ev_set < #3C, [
    ex_var0c_imm < #01 >   ;00
    ex_shl_v0 < #73 >   ;01
  ] >   ;14
  ev_set_1 < #9A, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_add_imm16 < #$003A >   ;03
  ] >   ;15
  ev_setc_6 < #00, [
    ex_var0c_p3 < #9A >   ;00
    ex_and_v0 < #3C >   ;01
  ] >   ;16
  ev_goto < &event_script_0EC332 >   ;17
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0225 >
  ] >   ;18
  ev_jsr < &event_script_0ED720 >   ;19
  ev_goto < &event_script_0EC20E >   ;1A
]!

event_script_0EC332 [
  ev_set_1 < #96, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #B7 >   ;01
    ex_add_v0 < #B6 >   ;02
    ex_add_imm16 < #$0030 >   ;03
  ] >   ;00
  ev_set < #28, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #08 >   ;01
    ex_add_v0 < #73 >   ;02
    ex_mul_imm < #0C >   ;03
    ex_add_imm16 < #$E180 >   ;04
  ] >   ;02
  ev_set < #32, [
    ex_var0c_p3 < #98 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;03
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0223 >
  ] >   ;04
  ev_setc < #32, [
    ex_var0e_v0 < #28 >
  ] >   ;05
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0224 >
  ] >   ;06
  ev_jsr < &event_script_0ED720 >   ;07
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$10BC >
  ] >   ;08
  ev_goto < &event_script_0EC20E >   ;09
  ev_set_3 < #9A, [
    ex_var0c_p3 < #9A >   ;00
    ex_or_v0 < #3C >   ;01
  ] >   ;0A
  ev_set_1 < #9A, [
    ex_var0c_v1 < #9A >   ;00
    ex_add_v0 < #D6 >   ;01
    ex_sub_v0 < #B6 >   ;02
  ] >   ;0B
  ev_set_3 < #9A, [
    ex_var0c_imm < #00 >
  ] >   ;0C
  ev_setc_6 < #00, [
    ex_var0c_p3 < #96 >
  ] >   ;0D
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #02 >   ;01
  ] >   ;0E
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;0F
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_v0 < #D6 >   ;01
    ex_sub_v0 < #B6 >   ;02
  ] >   ;10
  ev_set_3 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;11
  ev_jsr < &event_script_0EC3EE >   ;12
  ev_goto < &event_script_0EC20E >   ;13
]!

event_script_0EC3B5 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1300 >   ;02
  ] >   ;00
  ev_set < #F1, [
    ex_var0c_p4 < #96 >   ;00
    ex_div_imm16 < #$2710 >   ;01
  ] >   ;01
  ev_set_1 < #C1, [
    ex_var0c_v0 < #F1 >   ;00
    ex_mul_imm16 < #$2710 >   ;01
  ] >   ;02
  ev_set_1 < #C1, [
    ex_var0c_p4 < #96 >   ;00
    ex_sub_v1 < #C1 >   ;01
  ] >   ;03
  ev_set < #68, [
    ex_varabs_v0 < #$1008 >
  ] >   ;04
  ev_set_1 < #D7, [
    ex_varabs_v1 < #$1006 >
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0EC3E3 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0184 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_return <  >   ;02
]!

event_script_0EC3EE [
  ev_set_5 < #$1008, [
    ex_varabs_v0 < #$1008 >   ;00
    ex_sub_v0 < #F1 >   ;01
  ] >   ;00
  ev_setc_1 < #D7, [
    ex_var0d_v1 < #C1 >
  ] >   ;01
  ev_goto < &event_script_0EC413 >   ;02
]!

event_script_0EC3FF [
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_sub_v1 < #C1 >   ;01
  ] >   ;00
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0185 >
  ] >   ;01
  ev_jsr < &event_script_0ED720 >   ;02
  ev_return <  >   ;03
]!

event_script_0EC413 [
  ev_set_6 < #$1006, [
    ex_varabs_v1 < #$1006 >   ;00
    ex_add_imm16 < #$2710 >   ;01
  ] >   ;00
  ev_set_5 < #$1008, [
    ex_varabs_v0 < #$1008 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC3FF >   ;02
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

event_script_2nd_12 [
  ev_set < #B6, [
    ex_var0c_v0 < #00 >
  ] >   ;00
  ev_jsr < &event_script_0EC5AE >   ;01
]!

event_script_0EC431 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_div_imm < #02 >   ;01
    ex_add_imm16 < #$10BD >   ;02
  ] >   ;00
  ev_set < #B7, [
    ex_var0c_v0 < #BB >   ;00
    ex_and_imm < #01 >   ;01
    ex_mul_imm < #04 >   ;02
  ] >   ;01
  ev_set < #B8, [
    ex_var0c_p3 < #96 >   ;00
    ex_shl_v0 < #B7 >   ;01
    ex_and_imm < #F0 >   ;02
  ] >   ;02
  ev_setc < #B6, [
    ex_var0c_v0 < #B8 >
  ] >   ;03
  ev_goto < &event_script_0EC462 >   ;04
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$116B >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;05
  ev_set_3 < #96, [
    ex_var0c_imm < #40 >
  ] >   ;06
]!

event_script_0EC462 [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0EC431 >   ;02
  ev_end <  >   ;03
]!

event_script_0EC46D [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$03D9 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_set < #B8, [
    ex_var0c_imm < #20 >
  ] >   ;02
  ev_jsr < &event_script_0ED439 >   ;03
  ev_setc < #B7, [
    ex_var0e_imm < #00 >
  ] >   ;04
  ev_goto < &event_script_0EBA8C >   ;05
  ev_jsr < &event_script_0ED447 >   ;06
  ev_setc < #B7, [
    ex_var0c_imm < #02 >
  ] >   ;07
  ev_goto < &event_script_0EBA8C >   ;08
  ev_setc < #B7, [
    ex_var0c_imm < #00 >
  ] >   ;09
  ev_goto < &event_script_0EC1C3 >   ;0A
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$03DA >
  ] >   ;0B
  ev_jsr < &event_script_0ED720 >   ;0C
  ev_end <  >   ;0D
]!
---------------------------------------------

event_script_2nd_13 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$1127 >   ;02
  ] >   ;00
  ev_set_4 < #96, [
    ex_varabs_v1 < #$100B >
  ] >   ;01
  ev_end <  >   ;02
]!
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

event_script_2nd_14 [
  ev_set_6 < #$1701, [
    ex_varabs_v1 < #$1121 >
  ] >   ;00
  ev_goto < &event_script_unreferenced_11 >   ;01
]!

event_script_0EC4C0 [
  ev_set_6 < #$1990, [
    ex_var0c_imm16 < #$0323 >
  ] >   ;00
  ev_jsr < &event_script_0ED720 >   ;01
  ev_setc_6 < #00, [
    ex_varabs_v0 < #$10BC >
  ] >   ;02
  ev_goto < &event_script_0EC1C3 >   ;03
  ev_end <  >   ;04
]!
---------------------------------------------

event_script_2nd_16 [
  ev_set < #F1, [
    ex_var0c_imm < #0C >
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_jsr < &event_script_0ED447 >   ;02
]!
---------------------------------------------

event_script_2nd_19 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_imm16 < #$000A >   ;02
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_imm < #40 >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ED3F1 >   ;02
  ev_end <  >   ;03
]!
---------------------------------------------

event_script_2nd_17 [
  ev_set_5 < #$1701, [
    ex_var0c_rnd < #1D >
  ] >   ;00
  ev_goto < &event_script_unreferenced_11 >   ;01
]!
---------------------------------------------

event_script_2nd_18 [
  ev_set_6 < #$0010, [
    ex_varabs_v1 < #$0010 >   ;00
    ex_sub_imm < #32 >   ;01
  ] >   ;00
  ev_end <  >   ;01
]!
---------------------------------------------

binary_0EC509 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_0EC530 [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_set < #7E, [
    ex_var0c_v0 < #7E >   ;00
    ex_or_v0 < #CC >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600D >
  ] >   ;02
  ev_jsr < &event_script_0ECCFA >   ;03
  ev_copy_3 < #98, [
    ex_var0c_v0 < #7E >
  ] >   ;04
  ev_goto < &event_script_0ECF8A >   ;05
]!
---------------------------------------------

event_script_0EC54B [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #7D, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC55A [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6010 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set_1 < #12, [
    ex_var7f_p4 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC569 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600E >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set_1 < #10, [
    ex_var7f_p4 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC578 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6010 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #8F, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC587 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600E >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #8D, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC596 [
  ev_setc_1 < #8F, [
    ex_var0f_v1 < #8D >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;00
  ev_goto < &event_script_0EC5A8 >   ;01
  ev_set_1 < #8D, [
    ex_var0c_v1 < #8D >   ;00
    ex_add_v1 < #D7 >   ;01
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC5A8 [
  ev_set_1 < #8D, [
    ex_var0c_v1 < #8F >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0EC5AE [
  ev_set < #BB, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0EC5B4 [
  ev_jsr < &event_script_0ED8BD >   ;00
  ev_jsr < &event_script_0EC5E2 >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7E >   ;00
    ex_and_imm < #F8 >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ED8C3 >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6079 >
  ] >   ;04
  ev_setc_6 < #FF, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_goto < &event_script_0EC5D3 >   ;06
  ev_return <  >   ;07
]!

event_script_0EC5D3 [
  ev_setc < #9E, [
    ex_var10_imm < #10 >
  ] >   ;00
  ev_return <  >   ;01
  ev_setc < #9E, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_return <  >   ;03
  ev_goto < &event_script_0ED8BD >   ;04
]!

event_script_0EC5E2 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;00
  ev_jsr < &event_script_0ECCEF >   ;01
  ev_set_1 < #7D, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6064 >
  ] >   ;04
  ev_jsr < &event_script_0ECD07 >   ;05
  ev_set < #66, [
    ex_var7f_p3 < #96 >
  ] >   ;06
  ev_return <  >   ;07
  ev_set_1 < #9A, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #BA >   ;02
    ex_sub_imm < #00 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm < #00 >   ;05
    ex_add_imm16 < #$E540 >   ;06
  ] >   ;08
  ev_set < #C9, [
    ex_var0c_p3 < #9A >
  ] >   ;09
  ev_return <  >   ;0A
]!

event_script_0EC618 [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_v1 < #73 >
  ] >   ;01
  ev_jsr < &event_script_0ED8F3 >   ;02
  ev_copy_4 < #96, [
    ex_var0c_v1 < #75 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC629 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6067 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #81, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6021 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_set < #81, [
    ex_var7f_p3 < #98 >   ;00
    ex_subz_v0 < #81 >   ;01
  ] >   ;05
  ev_setc_6 < #80, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;06
]!
---------------------------------------------

binary_0EC64E [
  #00   ;00
  #81   ;01
  #0C   ;02
  #81   ;03
  #C2   ;04
  #02   ;05
  #06   ;06
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "Content dump and the script command map"; rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

event_script_0EC655 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6071 >   ;03
  ] >   ;00
  ev_set_1 < #91, [
    ex_var7f_p4 < #98 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EC668 [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #A8 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_set < #B6, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6051 >   ;03
  ] >   ;03
  ev_set < #93, [
    ex_var7f_p3 < #98 >
  ] >   ;04
  ev_setc < #93, [
    ex_var0c_imm < #FF >
  ] >   ;05
  ev_return <  >   ;06
  ev_set_1 < #98, [
    ex_var0c_v0 < #93 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
    ex_add_imm < #02 >   ;03
  ] >   ;07
  ev_set < #B6, [
    ex_var0c_p3 < #98 >
  ] >   ;08
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;09
  ev_return <  >   ;0A
]!

event_script_0EC6A6 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6066 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #8C, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6078 >
  ] >   ;03
  ev_jsr < &event_script_0ECCFA >   ;04
  ev_set < #B6, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;05
  ev_setc_6 < #FF, [
    ex_var0d_v0 < #B6 >   ;00
    ex_add_v0 < #8C >   ;01
  ] >   ;06
  ev_set < #B6, [
    ex_var0c_imm < #FF >   ;00
    ex_sub_v0 < #8C >   ;01
  ] >   ;07
  ev_set < #8C, [
    ex_var0c_v0 < #8C >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;08
  ev_return <  >   ;09
]!

event_script_0EC6DA [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$600E >   ;03
  ] >   ;00
  ev_copy_4 < #98, [
    ex_var7f_p4 < #98 >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;01
  ev_set_1 < #8D, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC6F4 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600D >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_copy_3 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_or_imm < #20 >   ;01
  ] >   ;02
  ev_goto < &event_script_0ECF8A >   ;03
]!

event_script_0EC707 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601E >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #80, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC716 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6023 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #82, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC725 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$601F >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #F9, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC734 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6022 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #83, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC743 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606A >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #86, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606B >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_set < #87, [
    ex_var7f_p3 < #98 >
  ] >   ;06
  ev_return <  >   ;07
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6078 >
  ] >   ;08
  ev_goto < &event_script_0ECCFA >   ;09
]!

event_script_0EC76A [
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_setc_6 < #00, [
    ex_var7f_p3 < #98 >
  ] >   ;03
  ev_return <  >   ;04
  ev_jsr < &event_script_0ED72C >   ;05
  ev_setc_6 < #02, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;06
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;07
]!

event_script_0EC78D [
  ev_return <  >
]!

event_script_0EC78E [
  ev_set < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_setc < #78, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_return <  >   ;02
  ev_setc_6 < #05, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;03
  ev_goto < &event_script_0EC7C7 >   ;04
  ev_setc_6 < #01, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;05
  ev_goto < &event_script_0EC7AE >   ;06
  ev_return <  >   ;07
]!

event_script_0EC7AE [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #05 >   ;03
  ] >   ;00
  ev_jsr < &event_script_0ED198 >   ;01
  ev_setc < #B3, [
    ex_var0f_v0 < #B8 >
  ] >   ;02
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC7C7 [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #03 >   ;03
    ex_add_imm < #32 >   ;04
  ] >   ;00
  ev_jsr < &event_script_0ED198 >   ;01
  ev_setc < #B3, [
    ex_var0f_v0 < #B8 >
  ] >   ;02
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC7E2 [
  ev_setc < #78, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0EC86C >   ;01
  ev_setc_6 < #05, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;02
  ev_goto < &event_script_0EC82A >   ;03
  ev_setc_6 < #06, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;04
  ev_goto < &event_script_0EC841 >   ;05
  ev_setc_6 < #01, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;06
  ev_goto < &event_script_0EC815 >   ;07
  ev_setc_6 < #04, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;08
  ev_goto < &event_script_0EC858 >   ;09
  ev_goto < &event_script_0EC86C >   ;0A
]!

event_script_0EC815 [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #02 >   ;03
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #B8 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC86C >   ;02
]!

event_script_0EC82A [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_imm < #0A >   ;04
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #B8 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC86C >   ;02
]!

event_script_0EC841 [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #03 >   ;03
    ex_add_imm < #32 >   ;04
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #B8 >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC86C >   ;02
]!

event_script_0EC858 [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #03 >   ;03
    ex_add_imm < #32 >   ;04
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #B8 >   ;01
  ] >   ;01
]!

event_script_0EC86C [
  ev_setc_6 < #08, [
    ex_var0c_v0 < #DA >   ;00
    ex_and_imm < #0C >   ;01
  ] >   ;00
  ev_goto < &event_script_0EC881 >   ;01
  ev_setc_6 < #04, [
    ex_var0c_v0 < #DA >   ;00
    ex_and_imm < #0C >   ;01
  ] >   ;02
  ev_goto < &event_script_0EC89C >   ;03
  ev_return <  >   ;04
]!

event_script_0EC881 [
  ev_setc_6 < #10, [
    ex_var0e_v0 < #00 >
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_add_imm < #0A >   ;01
  ] >   ;01
  ev_setc_6 < #10, [
    ex_var0e_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;02
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_imm < #0A >   ;01
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC89C [
  ev_setc_6 < #10, [
    ex_var0f_v0 < #00 >
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_add_imm < #0A >   ;01
  ] >   ;01
  ev_setc_6 < #10, [
    ex_var0f_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;02
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_imm < #0A >   ;01
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC8B7 [
  ev_jsr < &event_script_0ED72C >   ;00
  ev_setc_6 < #05, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;01
  ev_goto < &event_script_0EC8CF >   ;02
  ev_setc_6 < #01, [
    ex_var7f_p3 < #98 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;03
  ev_goto < &event_script_0EC8CF >   ;04
  ev_return <  >   ;05
]!

event_script_0EC8CF [
  ev_copy_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6076 >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_copy_3 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0EC8E3 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #7D, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_copy_4 < #98, [
    ex_var7f_p4 < #98 >   ;00
    ex_and_imm16 < #$FDED >   ;01
  ] >   ;03
  ev_setc_1 < #7D, [
    ex_var7f_p4 < #98 >
  ] >   ;04
  ev_return <  >   ;05
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;06
  ev_jsr < &event_script_0ECCFA >   ;07
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$007E >
  ] >   ;08
  ev_set < #D4, [
    ex_var0c_imm < #B3 >
  ] >   ;09
]!

event_script_0EC913 [
  ev_jsr < &event_script_0ED32C >   ;00
  ev_goto < &event_script_0ED364 >   ;01
]!

event_script_0EC919 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #72, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC928 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6070 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set < #7F, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC937 [
  ev_jsr < &event_script_0ED8BD >   ;00
  ev_jsr < &event_script_0EC54B >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7E >   ;00
    ex_and_imm < #F8 >   ;01
  ] >   ;02
  ev_jsr < &event_script_0ED8C3 >   ;03
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6079 >
  ] >   ;04
  ev_setc_6 < #FF, [
    ex_var7f_p3 < #96 >
  ] >   ;05
  ev_goto < &event_script_0EC956 >   ;06
  ev_return <  >   ;07
]!

event_script_0EC956 [
  ev_setc_6 < #10, [
    ex_var0f_imm < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;02
  ev_return <  >   ;03
  ev_goto < &event_script_0ED8BD >   ;04
]!

event_script_0EC969 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6068 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_set_1 < #84, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC978 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$007F >
  ] >   ;02
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$FF69 >
  ] >   ;03
  ev_goto < &event_script_0ECE44 >   ;04
]!

event_script_0EC990 [
  ev_jsr < &event_script_0EC9E0 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007F >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EC99A [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600A >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set < #0C, [
    ex_var7f_p3 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC9A9 [
  ev_set_1 < #9A, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm < #00 >   ;02
    ex_add_imm16 < #$D900 >   ;03
    ex_subz_v1 < #B4 >   ;04
  ] >   ;00
  ev_set < #C9, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EC9BD [
  ev_set_1 < #9A, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
    ex_add_imm < #01 >   ;03
    ex_subz_v1 < #B4 >   ;04
  ] >   ;00
  ev_set_1 < #CA, [
    ex_var0c_p4 < #9A >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0EC9D1 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600C >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set_1 < #0E, [
    ex_var7f_p4 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0EC9E0 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_return <  >   ;02
]!

event_script_0EC9EA [
  ev_jsr < &event_script_0ED8BD >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600D >
  ] >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_setc_6 < #00, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #E8 >   ;01
  ] >   ;03
  ev_jsr < &event_script_0ED8C3 >   ;04
  ev_setc_6 < #10, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;05
  ev_jsr < &event_script_0ED8C3 >   ;06
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6079 >
  ] >   ;07
  ev_setc_6 < #FF, [
    ex_var7f_p3 < #96 >
  ] >   ;08
  ev_goto < &event_script_0ECA19 >   ;09
  ev_return <  >   ;0A
]!

event_script_0ECA19 [
  ev_setc < #00, [
    ex_var10_imm < #10 >
  ] >   ;00
  ev_return <  >   ;01
  ev_setc < #00, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_return <  >   ;03
  ev_goto < &event_script_0ED8BD >   ;04
]!

event_script_0ECA28 [
  ev_set_1 < #96, [
    ex_var0c_imm < #28 >   ;00
    ex_mul_v0 < #00 >   ;01
    ex_add_imm16 < #$6700 >   ;02
    ex_add_v0 < #BB >   ;03
  ] >   ;00
  ev_set < #B7, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_setc < #00, [
    ex_var10_imm < #06 >
  ] >   ;02
  ev_set < #B7, [
    ex_var0c_imm < #10 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0ECA44 [
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$F698 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_p3 < #B4 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ECA52 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$F680 >   ;00
    ex_add_v0 < #BB >   ;01
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECA5B [
  ev_set_1 < #96, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$600E >   ;03
  ] >   ;00
  ev_copy_4 < #96, [
    ex_var7f_p4 < #96 >   ;00
    ex_subz_v1 < #D7 >   ;01
  ] >   ;01
  ev_set_1 < #10, [
    ex_var7f_p4 < #96 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ECA75 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600A >
  ] >   ;00
  ev_set < #B6, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_setc < #B6, [
    ex_var10_imm < #80 >
  ] >   ;02
  ev_goto < &event_script_0ECAE7 >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606C >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_set_1 < #88, [
    ex_var7f_p4 < #98 >
  ] >   ;06
  ev_inc_1 < #98 >   ;07
  ev_inc_1 < #98 >   ;08
  ev_set_1 < #8A, [
    ex_var7f_p4 < #98 >
  ] >   ;09
  ev_inc_1 < #98 >   ;0A
  ev_inc_1 < #98 >   ;0B
  ev_set < #7F, [
    ex_var7f_p3 < #98 >
  ] >   ;0C
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6000 >   ;03
  ] >   ;0D
  ev_mirror_down_4 < #98 >   ;0E
  ev_set_1 < #98, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #71 >   ;01
  ] >   ;0F
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$007E >
  ] >   ;10
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606C >
  ] >   ;11
  ev_jsr < &event_script_0ECCFA >   ;12
  ev_copy_4 < #98, [
    ex_var0c_v1 < #88 >
  ] >   ;13
  ev_inc_1 < #98 >   ;14
  ev_inc_1 < #98 >   ;15
  ev_copy_4 < #98, [
    ex_var0c_v1 < #8A >
  ] >   ;16
  ev_inc_1 < #98 >   ;17
  ev_inc_1 < #98 >   ;18
  ev_copy_3 < #98, [
    ex_var0c_v0 < #7F >
  ] >   ;19
  ev_goto < &event_script_0ECB25 >   ;1A
]!

event_script_0ECAE7 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$600E >
  ] >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_call < #$9821, #00 >   ;02
  ev_jsr < &event_script_0ED030 >   ;03
  ev_set < #01, [
    ex_var0c_v0 < #DB >
  ] >   ;04
  ev_jsr < &event_script_0EC5AE >   ;05
]!

event_script_0ECB01 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6000 >   ;02
  ] >   ;00
  ev_mirror_down_4 < #96 >   ;01
  ev_set_1 < #96, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #71 >   ;01
  ] >   ;02
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$007E >
  ] >   ;03
  ev_inc < #BB >   ;04
  ev_setc < #BB, [
    ex_var0d_v0 < #01 >
  ] >   ;05
  ev_goto < &event_script_0ECB01 >   ;06
]!

event_script_0ECB25 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_add_imm16 < #$8000 >   ;02
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_imm < #B3 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ECB35 [
  ev_jsr < &event_script_0ECA75 >   ;00
  ev_goto < &event_script_0ED364 >   ;01
]!

event_script_0ECB3B [
  ev_set < #B6, [
    ex_var0c_v0 < #7E >   ;00
    ex_xor_imm < #FF >   ;01
    ex_and_v0 < #CC >   ;02
  ] >   ;00
  ev_set < #7E, [
    ex_var0c_v0 < #7E >   ;00
    ex_or_v0 < #CC >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600D >
  ] >   ;02
  ev_jsr < &event_script_0ECCFA >   ;03
  ev_copy_3 < #98, [
    ex_var0c_v0 < #7E >
  ] >   ;04
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;05
]!

event_script_0ECB5E [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #B6 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ECB7A >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_shl_imm < #01 >   ;01
  ] >   ;02
  ev_inc < #BC >   ;03
  ev_setc < #BC, [
    ex_var0f_imm < #07 >
  ] >   ;04
  ev_goto < &event_script_0ECB5E >   ;05
  ev_return <  >   ;06
]!

event_script_0ECB7A [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #BC >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm16 < #$FF8D >   ;02
  ] >   ;00
  ev_goto < &event_script_0ECE44 >   ;01
]!

event_script_0ECB87 [
  ev_set < #B6, [
    ex_var0c_v0 < #7D >   ;00
    ex_xor_imm < #FF >   ;01
    ex_and_v0 < #CC >   ;02
  ] >   ;00
  ev_set < #7D, [
    ex_var0c_v0 < #7D >   ;00
    ex_or_v0 < #CC >   ;01
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600C >
  ] >   ;02
  ev_jsr < &event_script_0ECCFA >   ;03
  ev_copy_3 < #98, [
    ex_var0c_v0 < #7D >
  ] >   ;04
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6071 >
  ] >   ;05
  ev_jsr < &event_script_0ECCFA >   ;06
  ev_setc_6 < #10, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;07
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$0077 >
  ] >   ;08
  ev_setc_6 < #20, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #20 >   ;01
  ] >   ;09
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$0078 >
  ] >   ;0A
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;0B
]!

event_script_0ECBCD [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #B6 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ECBE9 >   ;01
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_shl_imm < #01 >   ;01
  ] >   ;02
  ev_inc < #BC >   ;03
  ev_setc < #BC, [
    ex_var0f_imm < #07 >
  ] >   ;04
  ev_goto < &event_script_0ECBCD >   ;05
  ev_return <  >   ;06
]!

event_script_0ECBE9 [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #BC >   ;00
    ex_mul_imm < #06 >   ;01
    ex_add_imm16 < #$FFBD >   ;02
  ] >   ;00
  ev_goto < &event_script_0ECE44 >   ;01
]!

event_script_0ECBF6 [
  ev_jsr < &event_script_0ECC01 >   ;00
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_subz_v1 < #B4 >   ;01
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ECC01 [
  ev_setc < #78, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_goto < &event_script_0ECC23 >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;02
  ev_goto < &event_script_0ECC16 >   ;03
  ev_goto < &event_script_0ECC23 >   ;04
]!

event_script_0ECC16 [
  ev_set < #20, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #02 >   ;03
    ex_add_v0 < #20 >   ;04
  ] >
]!

event_script_0ECC23 [
  ev_set < #B8, [
    ex_var0c_v0 < #7A >   ;00
    ex_shr_imm < #04 >   ;01
  ] >   ;00
  ev_set < #CA, [
    ex_var0c_imm < #14 >   ;00
    ex_subz_v0 < #CA >   ;01
    ex_mul_v0 < #B8 >   ;02
    ex_div_imm < #0F >   ;03
    ex_add_v0 < #CA >   ;04
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_imm < #10 >   ;00
    ex_sub_v0 < #D5 >   ;01
  ] >   ;02
  ev_set < #B6, [
    ex_randvar_v0 < #B6 >   ;00
    ex_add_v0 < #D5 >   ;01
    ex_add_imm < #20 >   ;02
  ] >   ;03
  ev_setc_6 < #40, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;05
  ev_set_1 < #D7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_v0 < #20 >   ;01
    ex_div_imm < #20 >   ;02
    ex_mul_v0 < #CA >   ;03
  ] >   ;06
  ev_return <  >   ;07
]!

event_script_0ECC61 [
  ev_jsr < &event_script_0ECCB6 >   ;00
  ev_set < #B8, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_v0 < #DA >   ;01
  ] >   ;02
  ev_set < #B8, [
    ex_var0c_imm < #02 >
  ] >   ;03
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_and_imm < #AA >   ;01
  ] >   ;04
  ev_goto < &event_script_0ECC8D >   ;05
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_shl_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;06
  ev_dec < #B8 >   ;07
  ev_goto < &event_script_0ECC98 >   ;08
]!

event_script_0ECC8D [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_shr_imm < #01 >   ;01
    ex_and_v0 < #DA >   ;02
  ] >   ;00
  ev_dec < #B8 >   ;01
]!

event_script_0ECC98 [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #CA >   ;00
    ex_add_v0 < #B8 >   ;01
    ex_sub_imm < #01 >   ;02
    ex_mul_v0 < #B6 >   ;03
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECCA4 [
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$FF2D >
  ] >   ;00
  ev_goto < &event_script_0ECE44 >   ;01
]!

event_script_0ECCAD [
  ev_set_1 < #9A, [
    ex_var0c_v0 < #CD >   ;00
    ex_add_imm16 < #$1332 >   ;01
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECCB6 [
  ev_jsr < &event_script_0ECCAD >   ;00
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_mul_v0 < #24 >   ;01
    ex_div_imm < #80 >   ;02
  ] >   ;01
  ev_set < #B6, [
    ex_var0c_p3 < #9A >   ;00
    ex_add_v0 < #24 >   ;01
    ex_subz_v0 < #B6 >   ;02
  ] >   ;02
  ev_setc < #78, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_return <  >   ;04
  ev_setc_6 < #07, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;05
  ev_goto < &event_script_0ECCDC >   ;06
  ev_return <  >   ;07
]!

event_script_0ECCDC [
  ev_set < #B8, [
    ex_var0c_v0 < #77 >   ;00
    ex_and_imm < #F0 >   ;01
    ex_shr_imm < #04 >   ;02
    ex_mul_imm < #02 >   ;03
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_add_v0 < #B8 >   ;01
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ECCEF [
  ev_set_1 < #98, [
    ex_var0c_v0 < #9E >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_v1 < #98 >   ;02
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECCFA [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_v1 < #98 >   ;03
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECD07 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_v1 < #96 >   ;02
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ECD12 [
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$1300 >   ;00
    ex_add_v0 < #B6 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_set_1 < #B4, [
    ex_var0c_v0 < #00 >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_v1 < #B4 >   ;02
  ] >   ;02
]!

event_script_0ECD27 [
  ev_set_3 < #C1, [
    ex_var7f_p3 < #96 >
  ] >   ;00
  ev_inc_1 < #C1 >   ;01
  ev_inc_1 < #96 >   ;02
  ev_setc_1 < #96, [
    ex_var0f_v1 < #B4 >
  ] >   ;03
  ev_goto < &event_script_0ECD27 >   ;04
  ev_return <  >   ;05
]!

event_script_0ECD39 [
  ev_setc_1 < #73, [
    ex_var0d_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_0ECD78 >   ;01
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;02
  ev_goto < &event_script_0ECD85 >   ;03
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_sub_imm < #01 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E540 >   ;05
  ] >   ;04
]!

event_script_0ECD59 [
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$13C9 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #96 >   ;00
    ex_add_imm < #0B >   ;01
  ] >   ;01
]!

event_script_0ECD66 [
  ev_set_3 < #C1, [
    ex_var0c_p3 < #96 >
  ] >   ;00
  ev_inc_1 < #C1 >   ;01
  ev_inc_1 < #96 >   ;02
  ev_setc_1 < #96, [
    ex_var0f_v1 < #B4 >
  ] >   ;03
  ev_goto < &event_script_0ECD66 >   ;04
  ev_return <  >   ;05
]!

event_script_0ECD78 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
  ] >   ;00
  ev_goto < &event_script_0ECD59 >   ;01
]!

event_script_0ECD85 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E180 >   ;05
  ] >   ;00
  ev_goto < &event_script_0ECD59 >   ;01
]!

event_script_0ECD98 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm16 < #$0100 >   ;02
    ex_add_imm16 < #$6074 >   ;03
  ] >   ;00
  ev_set_1 < #98, [
    ex_var7f_p3 < #98 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v1 < #98 >   ;02
    ex_sub_imm16 < #$6074 >   ;03
    ex_add_imm16 < #$6046 >   ;04
  ] >   ;01
  ev_set < #A0, [
    ex_var7f_p3 < #98 >
  ] >   ;02
  ev_setc_1 < #91, [
    ex_var0d_imm < #80 >
  ] >   ;03
  ev_goto < &event_script_0ECDF8 >   ;04
  ev_setc < #91, [
    ex_var10_imm < #80 >
  ] >   ;05
  ev_goto < &event_script_0ECE05 >   ;06
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #92 >   ;02
    ex_sub_imm < #01 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E540 >   ;05
  ] >   ;07
]!

event_script_0ECDD9 [
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$13A1 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #98 >   ;00
    ex_add_imm < #0B >   ;01
  ] >   ;01
]!

event_script_0ECDE6 [
  ev_set_3 < #C1, [
    ex_var0c_p3 < #98 >
  ] >   ;00
  ev_inc_1 < #C1 >   ;01
  ev_inc_1 < #98 >   ;02
  ev_setc_1 < #98, [
    ex_var0f_v1 < #B4 >
  ] >   ;03
  ev_goto < &event_script_0ECDE6 >   ;04
  ev_return <  >   ;05
]!

event_script_0ECDF8 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
  ] >   ;00
  ev_goto < &event_script_0ECDD9 >   ;01
]!

event_script_0ECE05 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_and_imm < #7F >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #92 >   ;03
    ex_mul_imm < #0C >   ;04
    ex_add_imm16 < #$E180 >   ;05
  ] >   ;00
  ev_goto < &event_script_0ECDD9 >   ;01
]!

event_script_0ECE18 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm < #02 >   ;02
    ex_add_imm16 < #$6F00 >   ;03
  ] >   ;00
  ev_copy_4 < #98, [
    ex_var0c_v1 < #D7 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ECE2A [
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$6F00 >
  ] >
]!

event_script_0ECE30 [
  ev_copy_4 < #B4, [
    ex_var0c_imm16 < #$0000 >
  ] >   ;00
  ev_inc_1 < #B4 >   ;01
  ev_inc_1 < #B4 >   ;02
  ev_setc_1 < #B4, [
    ex_var0d_imm16 < #$6F80 >
  ] >   ;03
  ev_goto < &event_script_0ECE30 >   ;04
  ev_return <  >   ;05
]!

event_script_0ECE44 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_mul_imm < #06 >   ;02
    ex_add_imm16 < #$6F40 >   ;03
  ] >   ;00
  ev_copy_4 < #98, [
    ex_var0c_p4 < #B4 >
  ] >   ;01
  ev_inc_1 < #98 >   ;02
  ev_inc_1 < #98 >   ;03
  ev_inc_1 < #B4 >   ;04
  ev_inc_1 < #B4 >   ;05
  ev_copy_4 < #98, [
    ex_var0c_p4 < #B4 >
  ] >   ;06
  ev_inc_1 < #98 >   ;07
  ev_inc_1 < #98 >   ;08
  ev_inc_1 < #B4 >   ;09
  ev_inc_1 < #B4 >   ;0A
  ev_copy_4 < #98, [
    ex_var0c_p4 < #B4 >
  ] >   ;0B
  ev_return <  >   ;0C
]!

event_script_0ECE70 [
  ev_jsr < &event_script_0EC5AE >
]!

event_script_0ECE73 [
  ev_setc < #BB, [
    ex_var10_v0 < #B6 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;02
]!

event_script_0ECE80 [
  ev_set_1 < #BD, [
    ex_var0c_v0 < #BC >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v1 < #B4 >   ;02
  ] >   ;00
  ev_set_1 < #BF, [
    ex_var0c_v1 < #BD >   ;00
    ex_add_imm < #02 >   ;01
  ] >   ;01
  ev_set < #B7, [
    ex_var7f_p3 < #BD >
  ] >   ;02
  ev_set < #B8, [
    ex_var7f_p3 < #BF >
  ] >   ;03
  ev_setc < #B7, [
    ex_var0e_v0 < #B8 >
  ] >   ;04
  ev_goto < &event_script_0ECEB1 >   ;05
  ev_set_1 < #C1, [
    ex_var7f_p4 < #BD >
  ] >   ;06
  ev_copy_4 < #BD, [
    ex_var7f_p4 < #BF >
  ] >   ;07
  ev_copy_4 < #BF, [
    ex_var0c_v1 < #C1 >
  ] >   ;08
]!

event_script_0ECEB1 [
  ev_inc < #BC >   ;00
  ev_setc < #BC, [
    ex_var0d_v0 < #B6 >   ;00
    ex_sub_v0 < #BB >   ;01
    ex_sub_imm < #01 >   ;02
  ] >   ;01
  ev_goto < &event_script_0ECE80 >   ;02
  ev_inc < #BB >   ;03
  ev_goto < &event_script_0ECE73 >   ;04
  ev_return <  >   ;05
]!

event_script_0ECEC5 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6053 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_return <  >   ;02
]!

event_script_0ECED3 [
  ev_jsr < &event_script_0ECEC5 >   ;00
  ev_set < #73, [
    ex_var7f_p3 < #96 >
  ] >   ;01
  ev_setc_6 < #FF, [
    ex_var0c_v0 < #73 >
  ] >   ;02
  ev_goto < &event_script_0ECF3D >   ;03
  ev_set_1 < #B4, [
    ex_var0c_imm < #00 >
  ] >   ;04
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;05
  ev_set_1 < #B4, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #07 >   ;02
  ] >   ;06
  ev_jsr < &event_script_0EC9A9 >   ;07
  ev_setc_6 < #10, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;08
  ev_goto < &event_script_0ECF48 >   ;09
  ev_setc_6 < #20, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;0A
  ev_goto < &event_script_0ECF5E >   ;0B
  ev_setc_6 < #0E, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #0E >   ;01
  ] >   ;0C
  ev_goto < &event_script_0ECF74 >   ;0D
]!

event_script_0ECF17 [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ECF2D >   ;01
  ev_jsr < &event_script_0ECEC5 >   ;02
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;03
  ev_goto < &event_script_0ECF3D >   ;04
]!

event_script_0ECF2D [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6065 >
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;02
]!

event_script_0ECF3D [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0f_imm < #07 >
  ] >   ;01
  ev_goto < &event_script_0ECED3 >   ;02
  ev_return <  >   ;03
]!

event_script_0ECF48 [
  ev_jsr < &event_script_0EC9BD >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6068 >
  ] >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_copy_4 < #96, [
    ex_var7f_p4 < #96 >   ;00
    ex_or_v1 < #CA >   ;01
  ] >   ;03
  ev_goto < &event_script_0ECF17 >   ;04
]!

event_script_0ECF5E [
  ev_jsr < &event_script_0EC9BD >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$606A >
  ] >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_copy_4 < #96, [
    ex_var7f_p4 < #96 >   ;00
    ex_or_v1 < #CA >   ;01
  ] >   ;03
  ev_goto < &event_script_0ECF17 >   ;04
]!

event_script_0ECF74 [
  ev_set_1 < #B4, [
    ex_var0c_v1 < #96 >
  ] >   ;00
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6051 >
  ] >   ;01
  ev_jsr < &event_script_0ECD07 >   ;02
  ev_copy_4 < #96, [
    ex_var7f_p4 < #B4 >
  ] >   ;03
  ev_goto < &event_script_0ECF17 >   ;04
]!

event_script_0ECF8A [
  ev_jsr < &event_script_0EC54B >   ;00
  ev_setc_6 < #08, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #08 >   ;01
  ] >   ;01
  ev_goto < &event_script_0ECB35 >   ;02
  ev_setc_6 < #00, [
    ex_var0d_v0 < #7E >   ;00
    ex_and_imm < #A0 >   ;01
  ] >   ;03
  ev_jsr < &event_script_0ED014 >   ;04
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7E >   ;00
    ex_and_imm < #F8 >   ;01
  ] >   ;05
  ev_return <  >   ;06
  ev_setc_6 < #10, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;07
  ev_goto < &event_script_0ED023 >   ;08
  ev_setc_6 < #00, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;09
  ev_set < #AF, [
    ex_var0c_v0 < #AF >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;0A
]!

event_script_0ECFC1 [
  ev_set < #BB, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;00
  ev_set < #D9, [
    ex_var0c_v0 < #AE >
  ] >   ;01
  ev_setc < #75, [
    ex_var10_imm < #10 >
  ] >   ;02
  ev_set < #D9, [
    ex_var0c_v0 < #01 >
  ] >   ;03
  ev_set < #BB, [
    ex_var0c_v0 < #BB >   ;00
    ex_xor_imm < #10 >   ;01
  ] >   ;04
]!

event_script_0ECFDE [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$6079 >   ;02
  ] >   ;00
  ev_setc < #75, [
    ex_var7f_p3 < #B4 >
  ] >   ;01
  ev_jsr < &event_script_0ECFFC >   ;02
  ev_inc < #BB >   ;03
  ev_setc < #BB, [
    ex_var0d_v0 < #D9 >
  ] >   ;04
  ev_goto < &event_script_0ECFDE >   ;05
  ev_return <  >   ;06
]!

event_script_0ECFFC [
  ev_copy_3 < #B4, [
    ex_var0c_imm < #FF >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm16 < #$0100 >   ;01
    ex_add_imm16 < #$600D >   ;02
  ] >   ;01
  ev_copy_3 < #B4, [
    ex_var7f_p3 < #B4 >   ;00
    ex_and_imm < #EB >   ;01
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED014 [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$600E >
  ] >   ;00
  ev_jsr < &event_script_0ECCFA >   ;01
  ev_copy_4 < #98, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED023 [
  ev_set < #B0, [
    ex_var0c_v0 < #B0 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;00
  ev_jsr < &event_script_0ED014 >   ;01
  ev_goto < &event_script_0ECFC1 >   ;02
]!

event_script_0ED030 [
  ev_call < #$8020, #02 >   ;00
  ev_return <  >   ;01
]!

event_script_0ED035 [
  ev_jsr < &event_script_0ECD39 >   ;00
  ev_setc_6 < #80, [
    ex_var0c_v0 < #D1 >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;01
  ev_goto < &event_script_0ED04D >   ;02
  ev_setc_6 < #40, [
    ex_var0c_v0 < #D1 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;03
  ev_goto < &event_script_0ED06D >   ;04
  ev_return <  >   ;05
]!

event_script_0ED04D [
  ev_set_1 < #B4, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #B4 >   ;00
    ex_shl_v0 < #00 >   ;01
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_div_imm < #10 >   ;01
    ex_mul_imm < #02 >   ;02
    ex_add_imm16 < #$6640 >   ;03
  ] >   ;02
  ev_copy_4 < #96, [
    ex_var7f_p4 < #96 >   ;00
    ex_or_v1 < #B4 >   ;01
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0ED06D [
  ev_set_1 < #B4, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v1 < #B4 >   ;00
    ex_shl_v0 < #00 >   ;01
  ] >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_div_imm < #10 >   ;01
    ex_mul_imm < #02 >   ;02
    ex_add_imm16 < #$6644 >   ;03
  ] >   ;02
  ev_copy_4 < #96, [
    ex_var0c_v1 < #B4 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0ED08B [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0ED8BD >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606D >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_set < #89, [
    ex_var7f_p3 < #98 >
  ] >   ;06
  ev_setc < #89, [
    ex_var0e_v0 < #B8 >
  ] >   ;07
  ev_return <  >   ;08
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606F >
  ] >   ;09
  ev_jsr < &event_script_0ECCFA >   ;0A
  ev_set < #8B, [
    ex_var7f_p3 < #98 >
  ] >   ;0B
  ev_setc < #8B, [
    ex_var0d_v0 < #B8 >
  ] >   ;0C
  ev_return <  >   ;0D
  ev_goto < &event_script_0ED8C3 >   ;0E
]!

event_script_0ED0C2 [
  ev_jsr < &event_script_0EC937 >   ;00
  ev_setc < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0ED8BD >   ;03
  ev_setc < #7F, [
    ex_var0d_imm < #10 >
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #7F >   ;00
    ex_add_imm < #04 >   ;01
  ] >   ;05
  ev_setc < #7F, [
    ex_var10_imm < #10 >
  ] >   ;06
  ev_set < #B6, [
    ex_var0c_imm < #13 >   ;00
    ex_sub_v0 < #7F >   ;01
  ] >   ;07
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606C >
  ] >   ;08
  ev_jsr < &event_script_0ECCFA >   ;09
  ev_set < #88, [
    ex_var7f_p3 < #98 >
  ] >   ;0A
  ev_setc < #88, [
    ex_var0e_v0 < #B6 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_imm < #05 >   ;02
  ] >   ;0B
  ev_return <  >   ;0C
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606E >
  ] >   ;0D
  ev_jsr < &event_script_0ECCFA >   ;0E
  ev_set < #8A, [
    ex_var7f_p3 < #98 >
  ] >   ;0F
  ev_setc < #8A, [
    ex_var0d_v0 < #B6 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_imm < #02 >   ;02
  ] >   ;10
  ev_return <  >   ;11
  ev_goto < &event_script_0ED8C3 >   ;12
]!

event_script_0ED119 [
  ev_set < #9E, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;00
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606D >
  ] >   ;01
  ev_jsr < &event_script_0ECCFA >   ;02
  ev_set < #B8, [
    ex_var7f_p3 < #98 >
  ] >   ;03
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$606F >
  ] >   ;04
  ev_jsr < &event_script_0ECCFA >   ;05
  ev_set < #B8, [
    ex_var7f_p3 < #98 >   ;00
    ex_add_v0 < #B8 >   ;01
    ex_div_imm < #02 >   ;02
  ] >   ;06
]!

event_script_0ED140 [
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;00
  ev_set < #F5, [
    ex_var0c_v0 < #01 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;01
  ev_setc < #75, [
    ex_var10_imm < #10 >
  ] >   ;02
  ev_set < #F5, [
    ex_var0c_v0 < #AE >   ;00
    ex_subz_imm < #01 >   ;01
    ex_add_imm < #10 >   ;02
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0ED15D [
  ev_set < #D6, [
    ex_var0c_imm < #64 >   ;00
    ex_add_v0 < #22 >   ;01
  ] >   ;00
  ev_setc_6 < #40, [
    ex_var0c_v0 < #0D >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;01
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_imm < #05 >   ;01
  ] >   ;02
  ev_setc_6 < #80, [
    ex_var0c_v0 < #0E >   ;00
    ex_and_imm < #80 >   ;01
  ] >   ;03
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;04
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v0 < #D6 >   ;02
  ] >   ;05
  ev_setc_6 < #00, [
    ex_var0c_v0 < #7D >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;06
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_subz_v0 < #81 >   ;01
  ] >   ;07
  ev_return <  >   ;08
]!

event_script_0ED198 [
  ev_set < #B3, [
    ex_var0c_rnd < #64 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED19E [
  ev_set_1 < #9A, [
    ex_var0c_v0 < #9F >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$101D >   ;02
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED1A9 [
  ev_set < #B6, [
    ex_varabs_v0 < #$15F0 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED1B0 [
  ev_set < #B7, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_imm < #08 >   ;01
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #07 >   ;01
  ] >   ;01
  ev_set_1 < #9A, [
    ex_var0c_imm16 < #$10FD >   ;00
    ex_add_v0 < #B7 >   ;01
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED1C7 [
  ev_set_1 < #B4, [
    ex_var0c_imm16 < #$FF33 >
  ] >   ;00
  ev_set_5 < #$1701, [
    ex_var0c_imm < #B4 >
  ] >   ;01
  ev_jsr < &event_script_0ECE44 >   ;02
  ev_goto < &event_script_0ED36E >   ;03
]!

event_script_0ED1D9 [
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0ED1DE [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #CC >   ;00
    ex_shl_v0 < #BC >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0ED1FA >   ;01
  ev_inc < #BC >   ;02
  ev_setc < #BC, [
    ex_var0f_imm < #07 >
  ] >   ;03
  ev_goto < &event_script_0ED1DE >   ;04
  ev_set < #D6, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0ED1FA [
  ev_set_1 < #9A, [
    ex_var0c_imm16 < #$F340 >   ;00
    ex_add_v0 < #BC >   ;01
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED208 [
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >
]!

event_script_0ED20D [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #CC >   ;00
    ex_shl_v0 < #BC >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_goto < &event_script_0ED229 >   ;01
  ev_inc < #BC >   ;02
  ev_setc < #BC, [
    ex_var0f_imm < #07 >
  ] >   ;03
  ev_goto < &event_script_0ED20D >   ;04
  ev_set < #D6, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0ED229 [
  ev_set_1 < #9A, [
    ex_var0c_imm16 < #$F348 >   ;00
    ex_add_v0 < #BC >   ;01
  ] >   ;00
  ev_set < #D6, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED237 [
  ev_set < #BC, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_imm < #08 >
  ] >   ;01
]!

event_script_0ED241 [
  ev_setc_6 < #80, [
    ex_var0c_v0 < #CC >   ;00
    ex_shl_v0 < #BC >   ;01
    ex_and_imm < #80 >   ;02
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_sub_imm < #01 >   ;01
  ] >   ;01
  ev_inc < #BC >   ;02
  ev_setc < #BC, [
    ex_var0f_imm < #07 >
  ] >   ;03
  ev_goto < &event_script_0ED241 >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0ED263 [
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_0ED280 >   ;01
  ev_setc < #74, [
    ex_var0e_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0ED293 >   ;03
  ev_set_1 < #DD, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0A >   ;01
    ex_add_imm16 < #$CA20 >   ;02
  ] >   ;04
  ev_goto < &event_script_0ED2A3 >   ;05
]!

event_script_0ED280 [
  ev_set_1 < #DD, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_mul_imm < #0A >   ;04
    ex_add_imm16 < #$D420 >   ;05
  ] >   ;00
  ev_goto < &event_script_0ED2A3 >   ;01
]!

event_script_0ED293 [
  ev_set_1 < #DD, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_sub_imm < #01 >   ;03
    ex_mul_imm < #0A >   ;04
    ex_add_imm16 < #$D740 >   ;05
  ] >
]!

event_script_0ED2A3 [
  ev_set_6 < #$1990, [
    ex_var0c_v0 < #00 >   ;00
    ex_div_imm < #10 >   ;01
    ex_add_imm16 < #$0110 >   ;02
  ] >   ;00
  ev_goto < &event_script_0ED720 >   ;01
]!

event_script_0ED2B1 [
  ev_set_3 < #ED, [
    ex_var0c_v0 < #F1 >
  ] >   ;00
  ev_setc_1 < #ED, [
    ex_var0c_v1 < #EF >
  ] >   ;01
  ev_return <  >   ;02
  ev_inc_1 < #ED >   ;03
  ev_goto < &event_script_0ED2B1 >   ;04
]!

event_script_0ED2C1 [
  ev_copy_3 < #ED, [
    ex_var0c_v0 < #F1 >
  ] >   ;00
  ev_setc_1 < #ED, [
    ex_var0c_v1 < #EF >
  ] >   ;01
  ev_return <  >   ;02
  ev_inc_1 < #ED >   ;03
  ev_goto < &event_script_0ED2C1 >   ;04
]!

event_script_0ED2D1 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_add_imm16 < #$8000 >   ;01
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_v0 < #D4 >
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0d_v0 < #D0 >   ;00
    ex_and_imm < #03 >   ;01
  ] >   ;02
  ev_goto < &event_script_0ED2E9 >   ;03
  ev_return <  >   ;04
]!

event_script_0ED2E9 [
  ev_call < #$8030, #02 >   ;00
  ev_return <  >   ;01
]!

event_script_0ED2EE [
  ev_setc < #73, [
    ex_var10_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_0ED30D >   ;01
  ev_setc < #74, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0ED31E >   ;03
  ev_set_1 < #98, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #74 >   ;02
    ex_add_imm16 < #$FE2C >   ;03
  ] >   ;04
  ev_goto < &event_script_0ED326 >   ;05
]!

event_script_0ED30D [
  ev_set_1 < #98, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #74 >   ;03
    ex_add_imm16 < #$FDDD >   ;04
  ] >   ;00
  ev_goto < &event_script_0ED326 >   ;01
]!

event_script_0ED31E [
  ev_set_1 < #98, [
    ex_var0c_v0 < #73 >   ;00
    ex_add_imm16 < #$FD5D >   ;01
  ] >
]!

event_script_0ED326 [
  ev_set < #D4, [
    ex_var0c_p3 < #98 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED32C [
  ev_setc_6 < #00, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #03 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ED359 >   ;01
]!

event_script_0ED336 [
  ev_setc < #D4, [
    ex_var10_imm < #F8 >
  ] >   ;00
  ev_goto < &event_script_0ED344 >   ;01
  ev_setc < #F4, [
    ex_var0c_imm < #01 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED344 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
    ex_add_imm16 < #$8000 >   ;02
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_v0 < #D4 >
  ] >   ;01
  ev_set < #F4, [
    ex_var0c_imm < #01 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED359 [
  ev_setc < #00, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #1F >   ;01
  ] >   ;00
  ev_return <  >   ;01
  ev_goto < &event_script_0ED336 >   ;02
]!

event_script_0ED364 [
  ev_call < #$8030, #02 >   ;00
  ev_set < #F4, [
    ex_var0c_imm < #00 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED36E [
  ev_set_5 < #$1703, [
    ex_var0c_imm < #0F >
  ] >   ;00
  ev_setc_6 < #00, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;01
  ev_set_5 < #$1703, [
    ex_var0c_imm < #8F >
  ] >   ;02
  ev_goto < &event_script_0ED390 >   ;03
]!

event_script_0ED384 [
  ev_set_5 < #$1703, [
    ex_var0c_imm < #4F >
  ] >   ;00
  ev_set_5 < #$1701, [
    ex_var0c_v0 < #D3 >
  ] >   ;01
]!

event_script_0ED390 [
  ev_set_5 < #$1700, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_set_5 < #$1702, [
    ex_var0c_imm < #0F >
  ] >   ;01
  ev_call < #$8004, #04 >   ;02
  ev_return <  >   ;03
]!

event_script_0ED3A1 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #75 >   ;00
    ex_add_imm16 < #$8000 >   ;01
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_v0 < #AC >
  ] >   ;01
  ev_call < #$8030, #02 >   ;02
  ev_return <  >   ;03
]!

event_script_0ED3B3 [
  ev_setc < #91, [
    ex_var10_imm < #80 >
  ] >   ;00
  ev_goto < &event_script_0ED3D2 >   ;01
  ev_setc < #92, [
    ex_var0c_imm < #00 >
  ] >   ;02
  ev_goto < &event_script_0ED3E3 >   ;03
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_mul_imm < #04 >   ;01
    ex_add_v0 < #92 >   ;02
    ex_add_imm16 < #$FE2D >   ;03
  ] >   ;04
  ev_goto < &event_script_0ED3EB >   ;05
]!

event_script_0ED3D2 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #08 >   ;02
    ex_add_v0 < #92 >   ;03
    ex_add_imm16 < #$FDDD >   ;04
  ] >   ;00
  ev_goto < &event_script_0ED3EB >   ;01
]!

event_script_0ED3E3 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #91 >   ;00
    ex_add_imm16 < #$FD5D >   ;01
  ] >
]!

event_script_0ED3EB [
  ev_set < #D4, [
    ex_var0c_p3 < #98 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED3F1 [
  ev_set < #B7, [
    ex_var0c_imm < #F0 >
  ] >   ;00
  ev_setc_6 < #00, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;01
  ev_goto < &event_script_0ED414 >   ;02
]!

event_script_0ED400 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #B6 >   ;00
    ex_div_imm < #02 >   ;01
    ex_add_imm16 < #$109D >   ;02
  ] >   ;00
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_and_v0 < #B7 >   ;01
    ex_or_v0 < #F1 >   ;02
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED414 [
  ev_set < #F1, [
    ex_var0c_v0 < #F1 >   ;00
    ex_mul_imm < #10 >   ;01
  ] >   ;00
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_div_imm < #10 >   ;01
  ] >   ;01
  ev_goto < &event_script_0ED400 >   ;02
]!

event_script_0ED425 [
  ev_jsr < &event_script_0EC8B7 >   ;00
  ev_setc_6 < #01, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;01
  ev_set_1 < #D7, [
    ex_var0c_v1 < #D7 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;02
  ev_inc_1 < #D7 >   ;03
  ev_return <  >   ;04
]!

event_script_0ED439 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$1615 >   ;00
    ex_add_v0 < #B8 >   ;01
  ] >   ;00
  ev_set < #B7, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED447 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$1614 >   ;00
    ex_add_v0 < #B8 >   ;01
  ] >   ;00
  ev_set < #B7, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED455 [
  ev_jsr < &event_script_0EC5AE >
]!

event_script_0ED458 [
  ev_set_1 < #96, [
    ex_varabs_v0 < #$10F5 >   ;00
    ex_mul_imm < #60 >   ;01
    ex_add_v0 < #BB >   ;02
    ex_div_imm < #02 >   ;03
    ex_add_imm16 < #$F0A0 >   ;04
  ] >   ;00
  ev_bank < #1C >   ;01
  ev_set < #B6, [
    ex_var0c_p3 < #96 >
  ] >   ;02
  ev_bank < #1D >   ;03
  ev_setc_6 < #00, [
    ex_var0c_v0 < #BB >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;04
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_shr_imm < #04 >   ;01
  ] >   ;05
  ev_set < #B6, [
    ex_var0c_v0 < #B6 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;06
  ev_setc < #B6, [
    ex_var0c_imm < #0F >
  ] >   ;07
  ev_goto < &event_script_0ED4E8 >   ;08
  ev_set_1 < #98, [
    ex_var0c_v0 < #BB >   ;00
    ex_div_imm < #02 >   ;01
    ex_add_imm16 < #$10BD >   ;02
  ] >   ;09
  ev_set < #B7, [
    ex_var0c_p3 < #98 >
  ] >   ;0A
  ev_setc_6 < #00, [
    ex_var0c_v0 < #BB >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;0B
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_shr_imm < #04 >   ;01
  ] >   ;0C
  ev_set < #B7, [
    ex_var0c_v0 < #B7 >   ;00
    ex_and_imm < #0F >   ;01
  ] >   ;0D
  ev_setc < #B7, [
    ex_var10_imm < #0D >
  ] >   ;0E
  ev_goto < &event_script_0ED4E8 >   ;0F
  ev_setc < #BB, [
    ex_var0f_imm < #0F >
  ] >   ;10
  ev_goto < &event_script_0ED4D9 >   ;11
  ev_setc < #BB, [
    ex_var10_imm < #50 >
  ] >   ;12
  ev_goto < &event_script_0ED4D9 >   ;13
  ev_setc < #B7, [
    ex_var0e_v0 < #B6 >
  ] >   ;14
  ev_goto < &event_script_0ED4E8 >   ;15
  ev_setc < #B6, [
    ex_var0c_imm < #0E >
  ] >   ;16
  ev_goto < &event_script_0ED4F3 >   ;17
]!

event_script_0ED4D9 [
  ev_set < #F1, [
    ex_var0c_v0 < #B6 >
  ] >   ;00
  ev_set < #B6, [
    ex_var0c_v0 < #BB >   ;00
    ex_add_imm < #40 >   ;01
  ] >   ;01
  ev_jsr < &event_script_0ED3F1 >   ;02
]!

event_script_0ED4E8 [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #5F >
  ] >   ;01
  ev_goto < &event_script_0ED458 >   ;02
  ev_return <  >   ;03
]!

event_script_0ED4F3 [
  ev_set < #B6, [
    ex_var0c_v0 < #B7 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ED4D9 >   ;01
]!

event_script_0ED4FD [
  ev_set_6 < #$111F, [
    ex_varabs_v1 < #$100B >
  ] >   ;00
  ev_set_6 < #$111D, [
    ex_varabs_v1 < #$1009 >
  ] >   ;01
  ev_set_5 < #$11A1, [
    ex_varabs_v0 < #$11A0 >
  ] >   ;02
  ev_set_5 < #$18D8, [
    ex_var0c_imm < #FF >
  ] >   ;03
  ev_set_5 < #$18DA, [
    ex_var0c_imm < #FF >
  ] >   ;04
  ev_return <  >   ;05
]!

event_script_0ED51F [
  ev_set_6 < #$15F0, [
    ex_var0c_imm16 < #$08FF >
  ] >   ;00
  ev_call < #$8005, #01 >   ;01
  ev_return <  >   ;02
]!

event_script_0ED52B [
  ev_set_1 < #F2, [
    ex_var0c_imm < #80 >   ;00
    ex_mul_v0 < #00 >   ;01
  ] >   ;00
  ev_set_1 < #ED, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$0066 >   ;01
  ] >   ;01
  ev_set_1 < #EF, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$0069 >   ;01
  ] >   ;02
  ev_set < #F1, [
    ex_var0c_imm < #00 >
  ] >   ;03
  ev_jsr < &event_script_0ED2B1 >   ;04
  ev_jsr < &event_script_0EC5AE >   ;05
]!

event_script_0ED54D [
  ev_set_1 < #96, [
    ex_var0c_v0 < #BB >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v1 < #F2 >   ;02
    ex_add_imm16 < #$0045 >   ;03
  ] >   ;00
  ev_set < #73, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_setc_6 < #FF, [
    ex_var0c_v0 < #73 >
  ] >   ;02
  ev_goto < &event_script_0ED61E >   ;03
  ev_setc < #73, [
    ex_var0d_imm < #80 >
  ] >   ;04
  ev_goto < &event_script_0ED580 >   ;05
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_sub_imm < #80 >   ;01
    ex_mul_imm < #05 >   ;02
    ex_add_imm16 < #$0600 >   ;03
    ex_add_imm16 < #$D900 >   ;04
  ] >   ;06
  ev_goto < &event_script_0ED58A >   ;07
]!

event_script_0ED580 [
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_mul_imm < #0C >   ;01
    ex_add_imm16 < #$D900 >   ;02
  ] >
]!

event_script_0ED58A [
  ev_set_1 < #C1, [
    ex_var0c_imm16 < #$13C9 >
  ] >   ;00
  ev_set_4 < #C1, [
    ex_var0c_p4 < #96 >
  ] >   ;01
  ev_inc_1 < #C1 >   ;02
  ev_inc_1 < #C1 >   ;03
  ev_jsr < &event_script_0ED8F3 >   ;04
  ev_set_4 < #C1, [
    ex_var0c_p4 < #96 >
  ] >   ;05
  ev_inc_1 < #C1 >   ;06
  ev_inc_1 < #C1 >   ;07
  ev_jsr < &event_script_0ED8F3 >   ;08
  ev_set_3 < #C1, [
    ex_var0c_p3 < #96 >
  ] >   ;09
  ev_set_1 < #96, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$0066 >   ;01
  ] >   ;0A
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #CC >   ;01
  ] >   ;0B
  ev_set_1 < #96, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$0067 >   ;01
  ] >   ;0C
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #CD >   ;01
  ] >   ;0D
  ev_setc_6 < #00, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;0E
  ev_goto < &event_script_0ED61E >   ;0F
  ev_setc_6 < #30, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;10
  ev_goto < &event_script_0ED5FB >   ;11
  ev_setc_6 < #10, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #30 >   ;01
  ] >   ;12
  ev_goto < &event_script_0ED60F >   ;13
  ev_set_1 < #96, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$006A >   ;01
  ] >   ;14
  ev_set_4 < #96, [
    ex_var0c_p4 < #96 >   ;00
    ex_or_v1 < #CA >   ;01
  ] >   ;15
  ev_goto < &event_script_0ED61E >   ;16
]!

event_script_0ED5FB [
  ev_set_1 < #96, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$001E >   ;01
    ex_add_v0 < #CA >   ;02
  ] >   ;00
  ev_set_3 < #96, [
    ex_var0c_p3 < #96 >   ;00
    ex_add_v0 < #CB >   ;01
  ] >   ;01
  ev_goto < &event_script_0ED61E >   ;02
]!

event_script_0ED60F [
  ev_set_1 < #96, [
    ex_var0c_v1 < #F2 >   ;00
    ex_add_imm16 < #$0068 >   ;01
  ] >   ;00
  ev_set_4 < #96, [
    ex_var0c_p4 < #96 >   ;00
    ex_or_v1 < #CA >   ;01
  ] >   ;01
]!

event_script_0ED61E [
  ev_inc < #BB >   ;00
  ev_setc < #BB, [
    ex_var0f_imm < #05 >
  ] >   ;01
  ev_goto < &event_script_0ED54D >   ;02
  ev_return <  >   ;03
]!

event_script_0ED629 [
  ev_set < #F1, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_setc_6 < #03, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #03 >   ;01
  ] >   ;01
  ev_goto < &event_script_0ED682 >   ;02
  ev_setc_6 < #02, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #03 >   ;01
  ] >   ;03
  ev_goto < &event_script_0ED695 >   ;04
  ev_setc_6 < #04, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #0C >   ;01
  ] >   ;05
  ev_goto < &event_script_0ED68D >   ;06
  ev_setc_6 < #08, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #0C >   ;01
  ] >   ;07
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_or_imm < #20 >   ;01
  ] >   ;08
]!

event_script_0ED65A [
  ev_setc_6 < #01, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #03 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ED6A0 >   ;01
  ev_setc < #00, [
    ex_var10_imm < #10 >
  ] >   ;02
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_and_imm < #EF >   ;01
  ] >   ;03
  ev_setc < #00, [
    ex_var0d_imm < #10 >
  ] >   ;04
  ev_set < #75, [
    ex_var0c_v0 < #75 >   ;00
    ex_or_imm < #10 >   ;01
  ] >   ;05
  ev_set < #F1, [
    ex_var0c_imm < #02 >
  ] >   ;06
  ev_return <  >   ;07
]!

event_script_0ED682 [
  ev_set < #75, [
    ex_var0c_imm < #80 >
  ] >   ;00
  ev_set < #F1, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED68D [
  ev_set < #75, [
    ex_var0c_imm < #40 >
  ] >   ;00
  ev_goto < &event_script_0ED65A >   ;01
]!

event_script_0ED695 [
  ev_set < #75, [
    ex_var0c_v0 < #00 >
  ] >   ;00
  ev_set < #F1, [
    ex_var0c_imm < #01 >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED6A0 [
  ev_set < #75, [
    ex_var0c_v0 < #00 >   ;00
    ex_and_imm < #10 >   ;01
    ex_or_v0 < #75 >   ;02
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED6AA [
  ev_set_1 < #96, [
    ex_var0c_v0 < #00 >   ;00
    ex_add_imm16 < #$8000 >   ;01
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var0c_imm < #A5 >
  ] >   ;01
  ev_call < #$8034, #02 >   ;02
  ev_goto < &event_script_0ED720 >   ;03
]!

event_script_0ED6BE [
  ev_setc_1 < #D7, [
    ex_var10_imm16 < #$270F >
  ] >   ;00
  ev_set_1 < #D7, [
    ex_var0c_imm16 < #$270F >
  ] >   ;01
  ev_set_6 < #$1006, [
    ex_var0c_v1 < #D7 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED6D1 [
  ev_jsr < &event_script_0EC6A6 >   ;00
  ev_set_1 < #B4, [
    ex_var0c_v0 < #8C >   ;00
    ex_mul_imm < #05 >   ;01
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED6DC [
  ev_set < #D6, [
    ex_var0c_v0 < #24 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_v0 < #D6 >   ;02
    ex_subz_v0 < #82 >   ;03
    ex_subz_v0 < #82 >   ;04
  ] >   ;00
  ev_setc_6 < #10, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #10 >   ;01
  ] >   ;01
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED6F8 [
  ev_set < #D6, [
    ex_var0c_v0 < #D5 >   ;00
    ex_mul_imm < #07 >   ;01
    ex_add_v0 < #D6 >   ;02
    ex_subz_v0 < #F9 >   ;03
    ex_subz_v0 < #F9 >   ;04
  ] >   ;00
  ev_setc_6 < #01, [
    ex_var0c_v0 < #A9 >   ;00
    ex_and_imm < #01 >   ;01
  ] >   ;01
  ev_set < #D6, [
    ex_var0c_v0 < #D6 >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;02
]!

event_script_0ED713 [
  ev_set < #9F, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED719 [
  ev_set_5 < #$10BC, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED720 [
  ev_call < #$9818, #00 >   ;00
  ev_return <  >   ;01
]!

event_script_0ED725 [
  ev_set_1 < #96, [
    ex_var0c_imm16 < #$6000 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED72C [
  ev_set_1 < #98, [
    ex_var0c_imm16 < #$6075 >
  ] >   ;00
  ev_goto < &event_script_0ECCFA >   ;01
]!

event_script_0ED735 [
  ev_set_1 < #B4, [
    ex_var0c_v0 < #B7 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$F140 >   ;02
  ] >   ;00
  ev_set_1 < #B4, [
    ex_var0c_p4 < #B4 >
  ] >   ;01
  ev_setc_6 < #00, [
    ex_var0c_v0 < #B4 >
  ] >   ;02
  ev_goto < &event_script_0ED751 >   ;03
  ev_set < #B5, [
    ex_var0c_imm < #01 >
  ] >   ;04
]!

event_script_0ED751 [
  ev_jsr < &event_script_0ED713 >
]!

event_script_0ED754 [
  ev_jsr < &event_script_0ED19E >   ;00
  ev_setc < #B7, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_goto < &event_script_0ED785 >   ;02
]!

event_script_0ED75F [
  ev_inc < #9F >   ;00
  ev_setc < #9F, [
    ex_var0d_imm < #40 >
  ] >   ;01
  ev_goto < &event_script_0ED754 >   ;02
  ev_jsr < &event_script_0ED7A5 >   ;03
  ev_setc_6 < #01, [
    ex_varabs_v0 < #$10BC >
  ] >   ;04
  ev_goto < &event_script_0ED778 >   ;05
  ev_goto < &event_script_0ED8BD >   ;06
]!

event_script_0ED778 [
  ev_set_4 < #9A, [
    ex_var0c_v1 < #B4 >
  ] >   ;00
  ev_set_3 < #9A, [
    ex_var0c_v0 < #B7 >
  ] >   ;01
]!

event_script_0ED782 [
  ev_goto < &event_script_0ED8C3 >
]!

event_script_0ED785 [
  ev_set_1 < #96, [
    ex_var0c_v1 < #9A >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;00
  ev_set < #B8, [
    ex_var0c_p3 < #96 >
  ] >   ;01
  ev_setc_6 < #63, [
    ex_var0d_v0 < #B8 >   ;00
    ex_add_v0 < #B5 >   ;01
  ] >   ;02
  ev_goto < &event_script_0ED75F >   ;03
  ev_set_3 < #96, [
    ex_var0c_v0 < #B8 >   ;00
    ex_add_v0 < #B5 >   ;01
  ] >   ;04
  ev_goto < &event_script_0ED782 >   ;05
]!

event_script_0ED7A5 [
  ev_jsr < &event_script_0ED719 >   ;00
  ev_jsr < &event_script_0ED713 >   ;01
]!

event_script_0ED7AB [
  ev_jsr < &event_script_0ED19E >   ;00
  ev_setc_6 < #FF, [
    ex_var0c_p3 < #9A >
  ] >   ;01
  ev_goto < &event_script_0ED7C1 >   ;02
  ev_inc < #9F >   ;03
  ev_setc < #9F, [
    ex_var0f_imm < #3E >
  ] >   ;04
  ev_goto < &event_script_0ED7AB >   ;05
  ev_return <  >   ;06
]!

event_script_0ED7C1 [
  ev_set_5 < #$10BC, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED7C8 [
  ev_set_3 < #98, [
    ex_var0c_p3 < #98 >   ;00
    ex_add_imm < #01 >   ;01
  ] >   ;00
  ev_setc_3 < #98, [
    ex_var0e_imm < #63 >
  ] >   ;01
  ev_set_3 < #98, [
    ex_var0c_imm < #63 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED7DA [
  ev_set_6 < #$15F0, [
    ex_var0c_imm16 < #$0FFE >
  ] >   ;00
  ev_call < #$8005, #01 >   ;01
  ev_return <  >   ;02
]!

event_script_0ED7E6 [
  ev_jsr < &event_script_0ED8BD >   ;00
  ev_setc_6 < #00, [
    ex_var0c_v0 < #CB >   ;00
    ex_or_v0 < #79 >   ;01
  ] >   ;01
  ev_return <  >   ;02
  ev_jsr < &event_script_0EC743 >   ;03
  ev_jsr < &event_script_0EC76A >   ;04
  ev_setc < #B8, [
    ex_var0c_imm < #00 >
  ] >   ;05
  ev_goto < &event_script_0ED80A >   ;06
  ev_setc_6 < #00, [
    ex_var0c_v0 < #CB >   ;00
    ex_and_imm < #90 >   ;01
  ] >   ;07
  ev_goto < &event_script_0ED80A >   ;08
  ev_return <  >   ;09
]!

event_script_0ED80A [
  ev_setc_6 < #00, [
    ex_var0d_v0 < #CB >   ;00
    ex_or_v0 < #79 >   ;01
    ex_and_v0 < #86 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ED8C3 >   ;01
  ev_return <  >   ;02
  ev_return <  >   ;03
]!

event_script_0ED818 [
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_imm16 < #$0010 >   ;02
  ] >   ;00
  ev_set_1 < #8F, [
    ex_var0c_p4 < #98 >
  ] >   ;01
  ev_set_1 < #98, [
    ex_var0c_v0 < #75 >   ;00
    ex_mul_imm < #80 >   ;01
    ex_add_imm16 < #$000E >   ;02
  ] >   ;02
  ev_set_1 < #8D, [
    ex_var0c_p4 < #98 >
  ] >   ;03
  ev_return <  >   ;04
]!

event_script_0ED837 [
  ev_setc_6 < #40, [
    ex_var0c_v0 < #D0 >   ;00
    ex_and_imm < #40 >   ;01
  ] >   ;00
  ev_goto < &event_script_0ED85D >   ;01
  ev_set_1 < #96, [
    ex_var0c_v0 < #73 >   ;00
    ex_and_imm < #7F >   ;01
    ex_add_imm16 < #$6026 >   ;02
  ] >   ;02
  ev_jsr < &event_script_0ECD07 >   ;03
  ev_set < #B6, [
    ex_var0c_v0 < #C9 >   ;00
    ex_and_imm < #3F >   ;01
  ] >   ;04
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_v0 < #B6 >   ;01
  ] >   ;05
  ev_return <  >   ;06
]!

event_script_0ED85D [
  ev_set_1 < #96, [
    ex_var0c_v0 < #76 >   ;00
    ex_mul_imm < #02 >   ;01
    ex_add_imm16 < #$6046 >   ;02
  ] >   ;00
  ev_jsr < &event_script_0ECD07 >   ;01
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_subz_imm < #01 >   ;01
  ] >   ;02
  ev_setc_6 < #00, [
    ex_var7f_p3 < #96 >
  ] >   ;03
  ev_goto < &event_script_0ED87A >   ;04
  ev_return <  >   ;05
]!

event_script_0ED87A [
  ev_dec_1 < #96 >   ;00
  ev_copy_4 < #96, [
    ex_var0c_imm16 < #$FFFF >
  ] >   ;01
  ev_return <  >   ;02
]!

event_script_0ED883 [
  ev_set_1 < #96, [
    ex_var0c_v1 < #9A >   ;00
    ex_add_imm16 < #$603A >   ;01
  ] >   ;00
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #EF >   ;01
  ] >   ;01
  ev_inc_1 < #96 >   ;02
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #BF >   ;01
  ] >   ;03
  ev_inc_1 < #96 >   ;04
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #BF >   ;01
  ] >   ;05
  ev_inc_1 < #96 >   ;06
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #77 >   ;01
  ] >   ;07
  ev_set_1 < #96, [
    ex_var0c_v1 < #9A >   ;00
    ex_add_imm16 < #$6043 >   ;01
  ] >   ;08
  ev_copy_3 < #96, [
    ex_var7f_p3 < #96 >   ;00
    ex_and_imm < #5F >   ;01
  ] >   ;09
  ev_return <  >   ;0A
]!

event_script_0ED8BD [
  ev_set < #B2, [
    ex_var0c_imm < #00 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED8C3 [
  ev_set < #B2, [
    ex_var0c_imm < #01 >
  ] >   ;00
  ev_return <  >   ;01
]!

event_script_0ED8C9 [
  ev_set_1 < #FB, [
    ex_var0c_v1 < #FB >   ;00
    ex_div_imm < #02 >   ;01
  ] >   ;00
  ev_copy_4 < #98, [
    ex_var0c_imm16 < #$C350 >   ;00
    ex_sub_v1 < #FB >   ;01
  ] >   ;01
  ev_copy_4 < #96, [
    ex_var7f_p4 < #98 >
  ] >   ;02
  ev_return <  >   ;03
]!

event_script_0ED8DE [
  ev_jsr < &event_script_0EC629 >   ;00
  ev_jsr < &event_script_0ED15D >   ;01
  ev_jsr < &event_script_0EC655 >   ;02
  ev_jsr < &event_script_0ECD98 >   ;03
  ev_jsr < &event_script_0EC668 >   ;04
  ev_jsr < &event_script_0EC7E2 >   ;05
  ev_goto < &event_script_0ED198 >   ;06
]!

event_script_0ED8F3 [
  ev_inc_1 < #96 >   ;00
  ev_inc_1 < #96 >   ;01
  ev_return <  >   ;02
]
---------------------------------------------

binary_0ED8F9 [
  #FF   ;00
  #FF   ;01
  #FF   ;02
  #FF   ;03
  #FF   ;04
  #FF   ;05
  #FF   ;06
]
---------------------------------------------

; Bank-$1D 12-byte record table at $1D:D900-$1D:DEFF (file 0x0ED900-0x0EDF00, 128 x 12 bytes). $00:D00D computes id*12 (RUNBOOK 5.24.8); byte +0 is read by $00:A81E/$00:A906/$00:AECB/$00:CEED and only ids 64-86 carry its $40 bit; byte +7 (bit $0C) is read by $00:AF0A/$00:D328. Field roles beyond those readers are unnamed.
; rs1-baserom region `event_record_table` (table, mapped): 0x0ED900..0x0EDF00.

event_record_table [
  event-record < #84, #06, #00, #00, #00, #03, #FF, #10, #00, #08, #80, #0D >   ;00
  event-record < #84, #07, #00, #00, #00, #03, #FF, #10, #00, #08, #80, #0D >   ;01
  event-record < #84, #09, #00, #00, #00, #03, #FF, #10, #00, #08, #80, #0D >   ;02
  event-record < #84, #0E, #00, #00, #00, #03, #0C, #10, #00, #08, #80, #0D >   ;03
  event-record < #84, #07, #00, #00, #00, #01, #FF, #10, #00, #07, #80, #0A >   ;04
  event-record < #84, #08, #00, #00, #00, #01, #FF, #10, #00, #07, #80, #0A >   ;05
  event-record < #84, #0A, #00, #00, #00, #01, #FF, #10, #00, #07, #80, #0A >   ;06
  event-record < #84, #0C, #00, #00, #00, #01, #FF, #10, #00, #4C, #80, #20 >   ;07
  event-record < #84, #08, #00, #00, #00, #01, #FF, #10, #00, #09, #80, #0B >   ;08
  event-record < #84, #09, #00, #00, #00, #01, #FF, #10, #00, #09, #80, #0B >   ;09
  event-record < #84, #0B, #00, #00, #00, #01, #FF, #10, #00, #09, #80, #0B >   ;0A
  event-record < #84, #10, #00, #00, #00, #01, #FF, #10, #00, #09, #80, #0B >   ;0B
  event-record < #84, #08, #00, #00, #00, #01, #FF, #90, #00, #07, #80, #10 >   ;0C
  event-record < #84, #09, #00, #00, #00, #01, #FF, #90, #00, #07, #80, #10 >   ;0D
  event-record < #84, #0B, #00, #00, #00, #01, #FF, #90, #00, #07, #80, #10 >   ;0E
  event-record < #84, #10, #00, #00, #00, #01, #09, #90, #00, #07, #80, #10 >   ;0F
  event-record < #84, #07, #00, #00, #00, #01, #FF, #A0, #00, #07, #80, #0E >   ;10
  event-record < #84, #08, #00, #00, #00, #01, #FF, #A0, #00, #07, #80, #0E >   ;11
  event-record < #84, #0A, #00, #00, #00, #01, #FF, #A0, #00, #07, #80, #0E >   ;12
  event-record < #84, #0F, #00, #00, #00, #01, #FF, #A0, #00, #07, #80, #0E >   ;13
  event-record < #84, #06, #00, #00, #00, #03, #FF, #B0, #00, #0B, #80, #0F >   ;14
  event-record < #84, #07, #00, #00, #00, #03, #FF, #B0, #00, #0B, #80, #0F >   ;15
  event-record < #84, #09, #00, #00, #00, #03, #FF, #B0, #00, #0B, #80, #0F >   ;16
  event-record < #84, #0D, #00, #00, #00, #03, #0E, #B0, #00, #0B, #80, #0F >   ;17
  event-record < #84, #06, #00, #00, #00, #01, #FF, #10, #00, #0A, #80, #11 >   ;18
  event-record < #84, #07, #00, #00, #00, #01, #FF, #10, #00, #0A, #80, #0C >   ;19
  event-record < #84, #09, #00, #00, #00, #01, #FF, #10, #00, #0A, #80, #0C >   ;1A
  event-record < #84, #0E, #00, #00, #00, #01, #FF, #10, #00, #0A, #80, #11 >   ;1B
  event-record < #0E, #00, #0A, #00, #00, #FF, #FF, #02, #01, #0C, #80, #00 >   ;1C
  event-record < #0E, #00, #14, #00, #00, #FF, #FF, #02, #01, #0C, #80, #00 >   ;1D
  event-record < #0E, #00, #1E, #00, #00, #FF, #FF, #02, #01, #0C, #80, #00 >   ;1E
  event-record < #0E, #00, #32, #00, #00, #FF, #FF, #02, #01, #0C, #80, #00 >   ;1F
  event-record < #84, #05, #00, #00, #00, #03, #FF, #90, #00, #08, #80, #E3 >   ;20
  event-record < #84, #07, #00, #00, #00, #04, #FF, #90, #00, #09, #80, #E2 >   ;21
  event-record < #04, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;22
  event-record < #8D, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;23
  event-record < #84, #08, #02, #00, #07, #06, #0F, #B4, #00, #24, #80, #BF >   ;24
  event-record < #84, #00, #00, #00, #00, #01, #FF, #00, #00, #07, #80, #10 >   ;25
  event-record < #84, #0F, #00, #00, #00, #0F, #10, #10, #01, #07, #80, #10 >   ;26
  event-record < #84, #00, #00, #00, #00, #05, #01, #02, #11, #0C, #80, #0C >   ;27
  event-record < #84, #0F, #00, #00, #00, #FF, #FF, #90, #00, #07, #80, #10 >   ;28
  event-record < #84, #0A, #00, #00, #00, #FF, #FF, #10, #01, #07, #80, #10 >   ;29
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;2A
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;2B
  event-record < #80, #05, #80, #00, #00, #FF, #FF, #30, #00, #0D, #80, #C1 >   ;2C
  event-record < #80, #05, #08, #00, #03, #FF, #FF, #30, #00, #0D, #80, #C4 >   ;2D
  event-record < #80, #05, #04, #00, #03, #FF, #FF, #30, #00, #0D, #80, #C5 >   ;2E
  event-record < #80, #00, #08, #04, #02, #FF, #FF, #34, #00, #21, #80, #C3 >   ;2F
  event-record < #80, #00, #10, #10, #00, #FF, #FF, #30, #00, #0F, #80, #BA >   ;30
  event-record < #80, #00, #10, #10, #00, #FF, #FF, #30, #00, #0F, #80, #D2 >   ;31
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #08, #80, #C9 >   ;32
  event-record < #80, #00, #10, #10, #00, #FF, #FF, #30, #00, #0F, #80, #CA >   ;33
  event-record < #80, #04, #00, #00, #00, #FF, #FF, #10, #00, #07, #80, #C8 >   ;34
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #20, #00, #07, #80, #BA >   ;35
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #07, #80, #BA >   ;36
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #20, #00, #07, #80, #BA >   ;37
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #07, #80, #C9 >   ;38
  event-record < #80, #00, #04, #30, #00, #FF, #FF, #10, #00, #26, #80, #2A >   ;39
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #08, #80, #BA >   ;3A
  event-record < #80, #01, #00, #00, #00, #FF, #FF, #10, #00, #44, #80, #00 >   ;3B
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;3C
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;3D
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;3E
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;3F
  event-record < #C4, #14, #14, #00, #00, #FF, #FF, #D1, #00, #00, #8D, #BF >   ;40
  event-record < #C4, #32, #64, #00, #00, #FF, #FF, #D1, #00, #00, #8D, #BF >   ;41
  event-record < #C4, #5A, #C8, #00, #00, #FF, #FF, #D1, #00, #00, #8D, #BF >   ;42
  event-record < #40, #1E, #05, #00, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;43
  event-record < #40, #1E, #05, #01, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;44
  event-record < #40, #1E, #05, #02, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;45
  event-record < #40, #1E, #05, #03, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;46
  event-record < #40, #1E, #05, #04, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;47
  event-record < #40, #1E, #05, #05, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;48
  event-record < #40, #1E, #05, #07, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;49
  event-record < #40, #1E, #05, #06, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;4A
  event-record < #40, #1E, #05, #08, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;4B
  event-record < #40, #1E, #05, #09, #00, #FF, #FF, #D1, #00, #02, #8D, #00 >   ;4C
  event-record < #40, #FF, #BF, #00, #00, #FF, #FF, #D1, #00, #01, #8D, #00 >   ;4D
  event-record < #40, #00, #00, #00, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;4E
  event-record < #40, #00, #00, #01, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;4F
  event-record < #40, #00, #00, #02, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;50
  event-record < #40, #00, #00, #03, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;51
  event-record < #40, #00, #00, #04, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;52
  event-record < #40, #00, #00, #05, #00, #FF, #FF, #D1, #00, #03, #8D, #00 >   ;53
  event-record < #40, #00, #00, #00, #00, #FF, #FF, #D1, #00, #04, #8D, #00 >   ;54
  event-record < #40, #00, #00, #00, #00, #FF, #FF, #D5, #00, #05, #8D, #00 >   ;55
  event-record < #C4, #FC, #07, #00, #00, #FF, #FF, #D1, #00, #01, #8D, #BF >   ;56
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;57
  event-record < #8A, #04, #40, #03, #01, #0A, #09, #34, #00, #1A, #80, #01 >   ;58
  event-record < #84, #EE, #08, #FF, #00, #FF, #FF, #F4, #00, #2D, #80, #67 >   ;59
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;5A
  event-record < #84, #07, #00, #00, #00, #01, #FF, #90, #00, #09, #80, #C8 >   ;5B
  event-record < #84, #06, #00, #00, #00, #FF, #FF, #90, #00, #0B, #80, #C8 >   ;5C
  event-record < #84, #06, #00, #00, #00, #FF, #FF, #A0, #00, #07, #80, #BA >   ;5D
  event-record < #80, #06, #00, #00, #00, #FF, #FF, #10, #00, #08, #80, #C9 >   ;5E
  event-record < #80, #06, #00, #00, #00, #FF, #FF, #10, #00, #07, #80, #C8 >   ;5F
  event-record < #80, #06, #00, #00, #00, #FF, #FF, #10, #00, #07, #80, #BA >   ;60
  event-record < #80, #06, #00, #00, #00, #FF, #FF, #30, #00, #0A, #80, #D8 >   ;61
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #30, #00, #0D, #80, #BA >   ;62
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #02, #80, #E1 >   ;63
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #10, #00, #02, #80, #E1 >   ;64
  event-record < #80, #00, #08, #04, #00, #FF, #FF, #10, #00, #0F, #80, #D5 >   ;65
  event-record < #80, #00, #10, #20, #00, #FF, #FF, #30, #00, #0F, #80, #BA >   ;66
  event-record < #80, #00, #14, #80, #00, #FF, #FF, #34, #00, #21, #80, #DD >   ;67
  event-record < #80, #00, #14, #80, #00, #FF, #FF, #30, #00, #21, #80, #BA >   ;68
  event-record < #80, #04, #32, #40, #00, #FF, #FF, #00, #40, #0C, #80, #12 >   ;69
  event-record < #80, #00, #24, #00, #00, #FF, #FF, #10, #00, #4A, #80, #BA >   ;6A
  event-record < #80, #00, #24, #00, #00, #FF, #FF, #10, #00, #4A, #80, #BA >   ;6B
  event-record < #80, #20, #24, #32, #00, #FF, #FF, #34, #00, #27, #80, #D1 >   ;6C
  event-record < #80, #00, #04, #30, #00, #FF, #FF, #20, #00, #26, #80, #BA >   ;6D
  event-record < #80, #00, #32, #00, #00, #FF, #FF, #02, #01, #0C, #80, #BA >   ;6E
  event-record < #80, #00, #00, #00, #00, #FF, #FF, #02, #00, #07, #80, #BA >   ;6F
  event-record < #80, #00, #00, #00, #00, #FF, #FF, #00, #00, #07, #80, #00 >   ;70
  event-record < #80, #05, #00, #00, #00, #FF, #FF, #20, #00, #07, #80, #C8 >   ;71
  event-record < #84, #F6, #08, #FF, #00, #FF, #FF, #F4, #00, #2D, #80, #67 >   ;72
  event-record < #84, #F8, #08, #FF, #00, #FF, #FF, #F4, #00, #2D, #80, #67 >   ;73
  event-record < #84, #F7, #08, #FF, #00, #FF, #FF, #F4, #00, #2D, #80, #67 >   ;74
  event-record < #84, #F9, #08, #FF, #00, #FF, #FF, #F4, #00, #2D, #80, #67 >   ;75
  event-record < #80, #00, #00, #00, #00, #FF, #FF, #02, #00, #48, #80, #B3 >   ;76
  event-record < #80, #80, #EF, #00, #00, #FF, #FF, #B6, #00, #47, #80, #B3 >   ;77
  event-record < #80, #40, #DF, #00, #00, #FF, #FF, #B6, #00, #47, #80, #B3 >   ;78
  event-record < #80, #19, #00, #02, #00, #0D, #0E, #10, #00, #07, #80, #DA >   ;79
  event-record < #80, #19, #00, #01, #00, #0E, #0D, #10, #00, #07, #80, #EB >   ;7A
  event-record < #80, #00, #00, #00, #00, #FF, #10, #00, #00, #46, #80, #FF >   ;7B
  event-record < #80, #00, #00, #00, #00, #FF, #10, #00, #00, #45, #80, #FE >   ;7C
  event-record < #80, #00, #00, #00, #00, #04, #10, #04, #00, #05, #80, #FD >   ;7D
  event-record < #80, #00, #00, #00, #00, #FF, #FF, #02, #01, #04, #80, #12 >   ;7E
  event-record < #00, #00, #00, #00, #00, #FF, #FF, #00, #00, #03, #80, #BA >   ;7F
]
---------------------------------------------

; Bank-$1D 5-byte auxiliary table at $1D:DF00-$1D:E17F (file 0x0EDF00-0x0EE180, 128 x 5 bytes). Indexed (id & $7F)*5; byte +0 is read by $00:A837/$00:A91F and tested for bit $08 and AND #$07. The table ends exactly at $1D:E180.
; rs1-baserom region `event_aux_table` (table, mapped): 0x0EDF00..0x0EE180.

event_aux_table [
  event-aux < #09, #00, #00, #04, #21 >   ;00
  event-aux < #09, #00, #00, #06, #27 >   ;01
  event-aux < #09, #00, #00, #03, #1A >   ;02
  event-aux < #09, #00, #00, #0A, #23 >   ;03
  event-aux < #09, #00, #00, #0C, #29 >   ;04
  event-aux < #09, #00, #00, #08, #1C >   ;05
  event-aux < #09, #00, #00, #12, #25 >   ;06
  event-aux < #09, #00, #00, #16, #2D >   ;07
  event-aux < #09, #00, #00, #0F, #1E >   ;08
  event-aux < #29, #02, #00, #2A, #34 >   ;09
  event-aux < #09, #00, #00, #22, #2B >   ;0A
  event-aux < #09, #00, #00, #1C, #22 >   ;0B
  event-aux < #09, #00, #00, #55, #33 >   ;0C
  event-aux < #08, #00, #00, #01, #04 >   ;0D
  event-aux < #08, #00, #00, #02, #05 >   ;0E
  event-aux < #08, #00, #00, #03, #06 >   ;0F
  event-aux < #08, #00, #00, #04, #06 >   ;10
  event-aux < #08, #00, #00, #05, #06 >   ;11
  event-aux < #08, #00, #00, #06, #08 >   ;12
  event-aux < #08, #00, #00, #01, #00 >   ;13
  event-aux < #1D, #00, #01, #01, #00 >   ;14
  event-aux < #08, #00, #00, #03, #04 >   ;15
  event-aux < #18, #C0, #00, #04, #07 >   ;16
  event-aux < #08, #00, #00, #02, #04 >   ;17
  event-aux < #08, #00, #00, #07, #06 >   ;18
  event-aux < #08, #00, #00, #0C, #07 >   ;19
  event-aux < #0A, #00, #00, #02, #07 >   ;1A
  event-aux < #0A, #00, #00, #03, #0A >   ;1B
  event-aux < #0A, #00, #00, #04, #0C >   ;1C
  event-aux < #0A, #00, #00, #05, #0C >   ;1D
  event-aux < #0A, #00, #00, #06, #0B >   ;1E
  event-aux < #0A, #00, #00, #07, #0D >   ;1F
  event-aux < #0A, #00, #00, #01, #01 >   ;20
  event-aux < #0A, #00, #00, #02, #08 >   ;21
  event-aux < #0A, #00, #00, #04, #08 >   ;22
  event-aux < #0A, #00, #00, #0A, #0C >   ;23
  event-aux < #0A, #00, #00, #0C, #0F >   ;24
  event-aux < #0A, #00, #00, #08, #0A >   ;25
  event-aux < #0A, #00, #00, #18, #0E >   ;26
  event-aux < #3B, #03, #0A, #05, #00 >   ;27
  event-aux < #2B, #FF, #FF, #0A, #14 >   ;28
  event-aux < #0B, #00, #00, #07, #1E >   ;29
  event-aux < #0C, #00, #00, #00, #00 >   ;2A
  event-aux < #0C, #00, #00, #00, #00 >   ;2B
  event-aux < #0C, #00, #00, #00, #00 >   ;2C
  event-aux < #0D, #00, #00, #01, #00 >   ;2D
  event-aux < #0D, #00, #00, #05, #00 >   ;2E
  event-aux < #1D, #00, #80, #01, #00 >   ;2F
  event-aux < #28, #00, #20, #00, #00 >   ;30
  event-aux < #28, #00, #04, #00, #00 >   ;31
  event-aux < #28, #88, #00, #00, #00 >   ;32
  event-aux < #28, #82, #00, #00, #00 >   ;33
  event-aux < #28, #80, #00, #00, #00 >   ;34
  event-aux < #28, #4A, #00, #00, #00 >   ;35
  event-aux < #28, #48, #00, #00, #00 >   ;36
  event-aux < #28, #40, #00, #00, #00 >   ;37
  event-aux < #28, #10, #00, #00, #00 >   ;38
  event-aux < #28, #0C, #00, #00, #00 >   ;39
  event-aux < #28, #08, #00, #00, #00 >   ;3A
  event-aux < #28, #04, #00, #00, #00 >   ;3B
  event-aux < #28, #02, #00, #00, #00 >   ;3C
  event-aux < #18, #00, #9C, #00, #00 >   ;3D
  event-aux < #18, #00, #80, #00, #00 >   ;3E
  event-aux < #18, #00, #79, #00, #00 >   ;3F
  event-aux < #18, #00, #58, #00, #00 >   ;40
  event-aux < #18, #00, #3C, #00, #00 >   ;41
  event-aux < #18, #00, #30, #00, #00 >   ;42
  event-aux < #18, #00, #24, #00, #00 >   ;43
  event-aux < #18, #00, #20, #00, #00 >   ;44
  event-aux < #18, #00, #1C, #00, #00 >   ;45
  event-aux < #18, #00, #18, #00, #00 >   ;46
  event-aux < #18, #00, #10, #00, #00 >   ;47
  event-aux < #18, #FF, #00, #00, #00 >   ;48
  event-aux < #18, #C0, #00, #00, #00 >   ;49
  event-aux < #18, #81, #00, #00, #00 >   ;4A
  event-aux < #18, #80, #00, #00, #00 >   ;4B
  event-aux < #18, #60, #00, #00, #00 >   ;4C
  event-aux < #18, #48, #00, #00, #00 >   ;4D
  event-aux < #18, #44, #00, #00, #00 >   ;4E
  event-aux < #18, #40, #00, #00, #00 >   ;4F
  event-aux < #18, #20, #00, #00, #00 >   ;50
  event-aux < #18, #10, #00, #00, #00 >   ;51
  event-aux < #18, #09, #00, #00, #00 >   ;52
  event-aux < #18, #01, #00, #00, #00 >   ;53
  event-aux < #18, #00, #00, #00, #00 >   ;54
  event-aux < #18, #00, #00, #00, #00 >   ;55
  event-aux < #28, #00, #00, #00, #00 >   ;56
  event-aux < #28, #00, #00, #00, #00 >   ;57
  event-aux < #28, #82, #04, #00, #00 >   ;58
  event-aux < #08, #09, #58, #00, #00 >   ;59
  event-aux < #18, #00, #BC, #00, #00 >   ;5A
  event-aux < #18, #A0, #00, #00, #00 >   ;5B
  event-aux < #18, #00, #A0, #00, #00 >   ;5C
  event-aux < #18, #00, #28, #00, #00 >   ;5D
  event-aux < #18, #00, #AC, #00, #00 >   ;5E
  event-aux < #18, #00, #84, #00, #00 >   ;5F
  event-aux < #0D, #44, #80, #00, #00 >   ;60
  event-aux < #18, #80, #80, #00, #00 >   ;61
  event-aux < #0C, #10, #80, #00, #00 >   ;62
  event-aux < #08, #20, #80, #01, #00 >   ;63
  event-aux < #0D, #01, #80, #01, #00 >   ;64
  event-aux < #0D, #02, #80, #00, #00 >   ;65
  event-aux < #0A, #00, #90, #01, #00 >   ;66
  event-aux < #08, #00, #FE, #00, #00 >   ;67
  event-aux < #08, #00, #80, #00, #00 >   ;68
  event-aux < #1C, #00, #90, #01, #00 >   ;69
  event-aux < #0A, #00, #00, #01, #00 >   ;6A
  event-aux < #08, #00, #00, #00, #00 >   ;6B
  event-aux < #08, #00, #00, #00, #00 >   ;6C
  event-aux < #00, #00, #00, #00, #00 >   ;6D
  event-aux < #00, #00, #00, #00, #00 >   ;6E
  event-aux < #00, #00, #00, #00, #00 >   ;6F
  event-aux < #08, #80, #1C, #48, #00 >   ;70
  event-aux < #08, #40, #1C, #08, #00 >   ;71
  event-aux < #08, #20, #3C, #40, #00 >   ;72
  event-aux < #08, #1C, #3C, #00, #00 >   ;73
  event-aux < #08, #00, #00, #00, #00 >   ;74
  event-aux < #08, #00, #00, #00, #00 >   ;75
  event-aux < #08, #00, #00, #00, #00 >   ;76
  event-aux < #08, #00, #00, #00, #00 >   ;77
  event-aux < #08, #00, #00, #00, #00 >   ;78
  event-aux < #08, #00, #00, #00, #00 >   ;79
  event-aux < #08, #00, #00, #00, #00 >   ;7A
  event-aux < #08, #00, #00, #00, #00 >   ;7B
  event-aux < #08, #00, #00, #00, #00 >   ;7C
  event-aux < #08, #00, #00, #00, #00 >   ;7D
  event-aux < #08, #00, #00, #00, #00 >   ;7E
  event-aux < #08, #00, #00, #00, #00 >   ;7F
]
---------------------------------------------

; Bank-$1D spell-entry table at $1D:E180-$1D:E53F (file 0x0EE180-0x0EE540, 80 x 12 bytes). $00:D854 draws entries and $00:D7E3 builds a page from +$3A spell masks (RUNBOOK 5.11); indexed (($51 & $0F)*8 + $20)*12 and ($1F*8 + $20)*12; byte +0 read by $00:AE61/$00:D65E/$00:D80B/$00:D88A, +7 by $00:AE9A/$00:D35E.
; rs1-baserom region `spell_entry_table` (table, mapped): 0x0EE180..0x0EE540.

spell_entry_table [
  spell-entry < #81, #04, #80, #00, #00, #09, #0A, #B0, #00, #0D, #80, #DE >   ;00
  spell-entry < #82, #00, #80, #00, #00, #09, #0A, #91, #00, #15, #80, #DE >   ;01
  spell-entry < #84, #02, #0A, #0A, #00, #09, #0A, #92, #00, #18, #80, #24 >   ;02
  spell-entry < #84, #03, #80, #00, #00, #09, #0A, #B4, #00, #10, #80, #DE >   ;03
  spell-entry < #87, #0A, #48, #6B, #00, #09, #0A, #82, #00, #14, #80, #1A >   ;04
  spell-entry < #88, #08, #80, #00, #00, #09, #0A, #B8, #00, #11, #80, #DE >   ;05
  spell-entry < #89, #08, #80, #00, #00, #09, #0A, #B4, #00, #10, #80, #F1 >   ;06
  spell-entry < #8A, #0F, #80, #20, #00, #09, #0A, #B0, #00, #13, #80, #DE >   ;07
  spell-entry < #C1, #02, #40, #00, #01, #0A, #09, #B1, #00, #06, #8D, #01 >   ;08
  spell-entry < #81, #00, #0A, #0A, #01, #0A, #09, #B1, #00, #18, #80, #01 >   ;09
  spell-entry < #82, #03, #40, #00, #0A, #0A, #09, #B4, #00, #1A, #80, #01 >   ;0A
  spell-entry < #82, #0A, #00, #00, #01, #0A, #09, #B1, #00, #17, #80, #01 >   ;0B
  spell-entry < #83, #0A, #40, #00, #01, #0A, #09, #B0, #00, #0D, #80, #2A >   ;0C
  spell-entry < #85, #40, #20, #30, #01, #0A, #09, #B4, #00, #19, #80, #01 >   ;0D
  spell-entry < #87, #0A, #0C, #3F, #01, #0A, #09, #82, #00, #14, #80, #1B >   ;0E
  spell-entry < #89, #08, #40, #20, #01, #0A, #09, #B4, #00, #10, #80, #01 >   ;0F
  spell-entry < #81, #04, #20, #00, #02, #0B, #0C, #B0, #00, #1E, #80, #34 >   ;10
  spell-entry < #81, #01, #0A, #0A, #02, #0B, #0C, #82, #00, #18, #80, #2F >   ;11
  spell-entry < #84, #00, #00, #00, #02, #0B, #0C, #B4, #00, #19, #80, #02 >   ;12
  spell-entry < #86, #07, #00, #00, #02, #0B, #0C, #B1, #00, #1C, #80, #02 >   ;13
  spell-entry < #86, #0A, #00, #00, #02, #0B, #0C, #B1, #00, #1D, #80, #02 >   ;14
  spell-entry < #87, #03, #0A, #05, #02, #0B, #0C, #82, #00, #1B, #80, #30 >   ;15
  spell-entry < #87, #0A, #00, #3F, #02, #0B, #0C, #82, #00, #14, #80, #1C >   ;16
  spell-entry < #89, #20, #84, #40, #02, #0B, #0C, #B0, #00, #0E, #80, #02 >   ;17
  spell-entry < #81, #04, #18, #00, #03, #0C, #0B, #B0, #00, #1E, #80, #37 >   ;18
  spell-entry < #82, #00, #08, #00, #03, #0C, #0B, #B1, #00, #15, #80, #03 >   ;19
  spell-entry < #84, #04, #0A, #0A, #03, #0C, #0B, #B1, #00, #18, #80, #03 >   ;1A
  spell-entry < #87, #0A, #00, #77, #03, #0C, #0B, #82, #00, #14, #80, #1D >   ;1B
  spell-entry < #88, #05, #14, #00, #03, #0C, #0B, #B8, #00, #34, #80, #03 >   ;1C
  spell-entry < #89, #18, #88, #20, #03, #0C, #0B, #B0, #00, #0E, #80, #03 >   ;1D
  spell-entry < #8A, #08, #18, #00, #03, #0C, #0B, #B4, #00, #10, #80, #03 >   ;1E
  spell-entry < #8A, #00, #80, #08, #03, #0C, #0B, #B1, #00, #1F, #80, #03 >   ;1F
  spell-entry < #81, #04, #02, #00, #04, #0D, #0E, #B0, #00, #0D, #80, #43 >   ;20
  spell-entry < #82, #00, #02, #00, #04, #0D, #0E, #B4, #00, #20, #80, #3F >   ;21
  spell-entry < #84, #02, #10, #80, #04, #0D, #0E, #B4, #00, #21, #80, #04 >   ;22
  spell-entry < #86, #05, #0A, #0A, #04, #0D, #0E, #B1, #00, #18, #80, #04 >   ;23
  spell-entry < #C6, #05, #02, #00, #04, #0D, #0E, #B1, #00, #06, #8D, #04 >   ;24
  spell-entry < #88, #05, #02, #00, #04, #0D, #0E, #B8, #00, #11, #80, #04 >   ;25
  spell-entry < #89, #08, #02, #00, #04, #0D, #0E, #B4, #00, #10, #80, #AC >   ;26
  spell-entry < #8A, #79, #0F, #02, #04, #0D, #0E, #82, #00, #22, #80, #47 >   ;27
  spell-entry < #82, #01, #20, #20, #05, #0E, #0D, #B0, #00, #0F, #80, #4A >   ;28
  spell-entry < #82, #00, #01, #00, #05, #0E, #0D, #B7, #00, #20, #80, #4C >   ;29
  spell-entry < #83, #00, #10, #01, #05, #0E, #0D, #B0, #00, #0E, #80, #4D >   ;2A
  spell-entry < #84, #05, #01, #00, #05, #0E, #0D, #B0, #00, #0D, #80, #05 >   ;2B
  spell-entry < #88, #05, #01, #00, #05, #0E, #0D, #B8, #00, #11, #80, #05 >   ;2C
  spell-entry < #89, #01, #80, #20, #05, #0E, #0D, #B0, #00, #0E, #80, #48 >   ;2D
  spell-entry < #89, #08, #01, #00, #05, #0E, #0D, #B4, #00, #10, #80, #EF >   ;2E
  spell-entry < #8A, #7A, #0F, #00, #05, #0E, #0D, #82, #00, #22, #80, #52 >   ;2F
  spell-entry < #82, #00, #08, #04, #06, #0F, #10, #B4, #00, #21, #80, #07 >   ;30
  spell-entry < #83, #00, #00, #00, #06, #0F, #10, #B0, #00, #2A, #80, #07 >   ;31
  spell-entry < #85, #00, #10, #32, #06, #0F, #10, #B4, #00, #27, #80, #07 >   ;32
  spell-entry < #87, #00, #10, #04, #06, #0F, #10, #B0, #00, #0E, #80, #07 >   ;33
  spell-entry < #88, #05, #00, #08, #06, #0F, #10, #B0, #00, #28, #80, #07 >   ;34
  spell-entry < #88, #00, #00, #FF, #06, #0F, #10, #B0, #00, #26, #80, #07 >   ;35
  spell-entry < #88, #00, #00, #00, #06, #0F, #10, #B0, #00, #25, #80, #07 >   ;36
  spell-entry < #8A, #0F, #80, #20, #06, #0F, #10, #B0, #00, #29, #80, #07 >   ;37
  spell-entry < #81, #05, #00, #00, #07, #10, #0F, #82, #00, #23, #80, #59 >   ;38
  spell-entry < #81, #06, #0A, #0A, #07, #10, #0F, #82, #00, #18, #80, #53 >   ;39
  spell-entry < #81, #05, #05, #00, #07, #10, #0F, #82, #00, #23, #80, #55 >   ;3A
  spell-entry < #81, #00, #32, #00, #07, #10, #0F, #82, #11, #0C, #80, #54 >   ;3B
  spell-entry < #84, #05, #02, #00, #07, #10, #0F, #B4, #00, #24, #80, #06 >   ;3C
  spell-entry < #85, #00, #20, #20, #07, #10, #0F, #B4, #00, #0F, #80, #06 >   ;3D
  spell-entry < #C5, #05, #00, #00, #07, #10, #0F, #91, #00, #06, #8D, #06 >   ;3E
  spell-entry < #8A, #0F, #00, #00, #07, #10, #0F, #B0, #00, #0D, #80, #5A >   ;3F
  spell-entry < #81, #04, #00, #00, #08, #11, #12, #B0, #00, #0D, #80, #6E >   ;40
  spell-entry < #81, #00, #04, #10, #08, #11, #12, #B0, #00, #26, #80, #09 >   ;41
  spell-entry < #C5, #05, #00, #00, #08, #11, #12, #B1, #00, #06, #8D, #09 >   ;42
  spell-entry < #86, #07, #0A, #0A, #08, #11, #12, #B1, #00, #18, #80, #09 >   ;43
  spell-entry < #86, #0A, #00, #00, #08, #11, #12, #B1, #00, #1C, #80, #09 >   ;44
  spell-entry < #86, #0F, #00, #00, #08, #11, #12, #B1, #00, #1D, #80, #09 >   ;45
  spell-entry < #87, #0A, #03, #00, #08, #11, #12, #B5, #00, #2E, #80, #6D >   ;46
  spell-entry < #89, #08, #00, #00, #08, #11, #12, #B4, #00, #10, #80, #70 >   ;47
  spell-entry < #81, #04, #80, #10, #09, #12, #11, #B0, #00, #0D, #80, #08 >   ;48
  spell-entry < #81, #00, #00, #00, #09, #12, #11, #B4, #00, #2C, #80, #08 >   ;49
  spell-entry < #85, #00, #10, #10, #09, #12, #11, #B4, #00, #21, #80, #9F >   ;4A
  spell-entry < #85, #00, #10, #80, #09, #12, #11, #B4, #00, #21, #80, #08 >   ;4B
  spell-entry < #86, #00, #10, #02, #09, #12, #11, #B0, #00, #0E, #80, #08 >   ;4C
  spell-entry < #87, #00, #00, #1C, #09, #12, #11, #82, #00, #2B, #80, #64 >   ;4D
  spell-entry < #88, #05, #04, #10, #09, #12, #11, #B8, #00, #11, #80, #08 >   ;4E
  spell-entry < #8A, #EF, #09, #28, #09, #12, #11, #B4, #00, #2D, #80, #67 >   ;4F
]
---------------------------------------------

; Bank-$1D 48-byte block table at $1D:E540-$1D:F13F (file 0x0EE540-0x0EF140, 64 x 48 bytes = 256 x 12-byte records). $00:D2E0 computes X = $55*48 + ($56-1)*12; byte +0 & $3F is compared with $41 ($00:D11D/$00:D307), +4 & $FF with #$0A ($00:D0F2), +7 to $D3A2 ($00:D31A).
; rs1-baserom region `event_block_table` (table, mapped): 0x0EE540..0x0EF140.

event_block_table [
  event-block-record < #81, #00, #10, #10, #0A, #FF, #FF, #98, #00, #2F, #80, #75 >   ;00
  event-block-record < #82, #06, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7D >   ;01
  event-block-record < #84, #00, #90, #20, #0A, #FF, #FF, #98, #00, #37, #80, #A8 >   ;02
  event-block-record < #8A, #12, #00, #00, #0A, #FF, #FF, #90, #00, #08, #80, #68 >   ;03
  event-block-record < #81, #00, #10, #10, #0A, #FF, #FF, #98, #00, #2F, #80, #75 >   ;04
  event-block-record < #82, #07, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7D >   ;05
  event-block-record < #84, #00, #90, #20, #0A, #FF, #FF, #98, #00, #37, #80, #A8 >   ;06
  event-block-record < #8C, #15, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #E5 >   ;07
  event-block-record < #81, #00, #10, #10, #0A, #FF, #FF, #98, #00, #2F, #80, #75 >   ;08
  event-block-record < #82, #09, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7D >   ;09
  event-block-record < #85, #12, #10, #20, #0A, #FF, #FF, #90, #00, #08, #80, #0D >   ;0A
  event-block-record < #8A, #00, #00, #00, #0A, #FF, #FF, #82, #00, #49, #80, #B7 >   ;0B
  event-block-record < #81, #00, #10, #10, #0A, #FF, #FF, #98, #00, #2F, #80, #75 >   ;0C
  event-block-record < #86, #0E, #04, #40, #0A, #FF, #FF, #90, #00, #36, #80, #4F >   ;0D
  event-block-record < #87, #05, #20, #00, #0A, #FF, #FF, #82, #00, #42, #80, #8F >   ;0E
  event-block-record < #90, #0E, #20, #00, #0A, #FF, #FF, #B4, #00, #32, #80, #9A >   ;0F
  event-block-record < #81, #07, #00, #00, #0A, #FF, #FF, #B0, #80, #07, #80, #76 >   ;10
  event-block-record < #82, #07, #10, #00, #0A, #FF, #FF, #B8, #00, #33, #80, #A0 >   ;11
  event-block-record < #83, #07, #00, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #88 >   ;12
  event-block-record < #8A, #15, #01, #00, #0A, #FF, #FF, #90, #00, #43, #80, #51 >   ;13
  event-block-record < #81, #08, #00, #00, #0A, #FF, #FF, #B0, #80, #07, #80, #76 >   ;14
  event-block-record < #82, #08, #10, #00, #0A, #FF, #FF, #B8, #00, #33, #80, #A0 >   ;15
  event-block-record < #83, #08, #00, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #88 >   ;16
  event-block-record < #86, #08, #80, #20, #0A, #FF, #FF, #B8, #00, #3E, #80, #10 >   ;17
  event-block-record < #81, #0A, #00, #00, #0A, #FF, #FF, #B0, #80, #07, #80, #76 >   ;18
  event-block-record < #82, #0A, #10, #00, #0A, #FF, #FF, #B8, #00, #33, #80, #A0 >   ;19
  event-block-record < #83, #0A, #88, #01, #0A, #FF, #FF, #98, #00, #3A, #80, #8A >   ;1A
  event-block-record < #8A, #1E, #00, #00, #0A, #FF, #FF, #B0, #00, #07, #80, #98 >   ;1B
  event-block-record < #81, #0D, #00, #00, #0A, #FF, #FF, #B0, #80, #4C, #80, #76 >   ;1C
  event-block-record < #83, #00, #80, #08, #0A, #FF, #FF, #B4, #00, #31, #80, #84 >   ;1D
  event-block-record < #84, #11, #02, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #90 >   ;1E
  event-block-record < #8A, #28, #00, #00, #0A, #FF, #FF, #90, #80, #4C, #80, #0A >   ;1F
  event-block-record < #81, #08, #00, #00, #0A, #FF, #FF, #B0, #00, #09, #80, #77 >   ;20
  event-block-record < #82, #08, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7E >   ;21
  event-block-record < #84, #08, #10, #01, #0A, #FF, #FF, #98, #00, #39, #80, #89 >   ;22
  event-block-record < #8A, #18, #02, #00, #0A, #FF, #FF, #90, #00, #43, #80, #96 >   ;23
  event-block-record < #81, #09, #00, #00, #0A, #FF, #FF, #B0, #00, #09, #80, #77 >   ;24
  event-block-record < #82, #09, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7E >   ;25
  event-block-record < #84, #09, #10, #01, #0A, #FF, #FF, #98, #00, #39, #80, #89 >   ;26
  event-block-record < #8C, #1B, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #96 >   ;27
  event-block-record < #81, #0B, #00, #00, #0A, #FF, #FF, #B0, #00, #09, #80, #77 >   ;28
  event-block-record < #82, #0B, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #7E >   ;29
  event-block-record < #86, #16, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #8B >   ;2A
  event-block-record < #86, #00, #90, #20, #0A, #FF, #FF, #B4, #00, #3D, #80, #89 >   ;2B
  event-block-record < #81, #10, #00, #00, #0A, #FF, #FF, #B0, #00, #09, #80, #77 >   ;2C
  event-block-record < #83, #10, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #85 >   ;2D
  event-block-record < #85, #18, #10, #00, #0A, #FF, #FF, #B8, #00, #33, #80, #8B >   ;2E
  event-block-record < #8A, #30, #00, #00, #0A, #FF, #FF, #B0, #00, #09, #80, #9B >   ;2F
  event-block-record < #82, #08, #04, #20, #0A, #FF, #FF, #90, #00, #07, #80, #78 >   ;30
  event-block-record < #84, #10, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #7F >   ;31
  event-block-record < #88, #10, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #94 >   ;32
  event-block-record < #8A, #18, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #94 >   ;33
  event-block-record < #82, #09, #04, #20, #0A, #FF, #FF, #90, #00, #07, #80, #78 >   ;34
  event-block-record < #84, #12, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #7F >   ;35
  event-block-record < #88, #12, #00, #00, #0A, #FF, #FF, #98, #00, #33, #80, #94 >   ;36
  event-block-record < #8A, #1B, #04, #10, #0A, #FF, #FF, #90, #00, #3B, #80, #97 >   ;37
  event-block-record < #82, #0B, #04, #20, #0A, #FF, #FF, #90, #00, #07, #80, #78 >   ;38
  event-block-record < #84, #16, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #7F >   ;39
  event-block-record < #88, #16, #00, #00, #0A, #FF, #FF, #98, #00, #34, #80, #8C >   ;3A
  event-block-record < #8A, #21, #04, #00, #0A, #FF, #FF, #90, #00, #43, #80, #99 >   ;3B
  event-block-record < #82, #10, #04, #20, #0A, #FF, #FF, #90, #00, #07, #80, #78 >   ;3C
  event-block-record < #82, #00, #08, #32, #0A, #FF, #FF, #B4, #00, #32, #80, #E7 >   ;3D
  event-block-record < #87, #18, #08, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #91 >   ;3E
  event-block-record < #8C, #30, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #98 >   ;3F
  event-block-record < #81, #00, #04, #32, #0A, #FF, #FF, #98, #00, #30, #80, #79 >   ;40
  event-block-record < #84, #0E, #00, #00, #0A, #FF, #FF, #A0, #00, #07, #80, #80 >   ;41
  event-block-record < #86, #0E, #80, #20, #0A, #FF, #FF, #A0, #00, #35, #80, #9D >   ;42
  event-block-record < #8A, #15, #00, #00, #0A, #FF, #FF, #A0, #00, #07, #80, #E4 >   ;43
  event-block-record < #81, #00, #04, #32, #0A, #FF, #FF, #98, #00, #30, #80, #79 >   ;44
  event-block-record < #84, #10, #00, #00, #0A, #FF, #FF, #A0, #00, #07, #80, #80 >   ;45
  event-block-record < #86, #10, #80, #20, #0A, #FF, #FF, #A0, #00, #35, #80, #9D >   ;46
  event-block-record < #8A, #18, #10, #01, #0A, #FF, #FF, #A0, #00, #3F, #80, #60 >   ;47
  event-block-record < #81, #00, #04, #32, #0A, #FF, #FF, #98, #00, #30, #80, #79 >   ;48
  event-block-record < #84, #14, #00, #00, #0A, #FF, #FF, #A0, #00, #07, #80, #80 >   ;49
  event-block-record < #85, #14, #00, #00, #0A, #FF, #FF, #90, #01, #33, #80, #8D >   ;4A
  event-block-record < #8A, #10, #80, #20, #0A, #FF, #FF, #B8, #00, #3E, #80, #51 >   ;4B
  event-block-record < #81, #00, #04, #32, #0A, #FF, #FF, #98, #00, #30, #80, #79 >   ;4C
  event-block-record < #82, #0F, #00, #00, #0A, #FF, #FF, #B8, #00, #34, #80, #86 >   ;4D
  event-block-record < #88, #1E, #04, #00, #0A, #FF, #FF, #B8, #00, #34, #80, #92 >   ;4E
  event-block-record < #8A, #18, #04, #32, #0A, #FF, #FF, #B4, #00, #32, #80, #1F >   ;4F
  event-block-record < #81, #00, #14, #20, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;50
  event-block-record < #84, #0C, #00, #00, #0A, #FF, #FF, #B0, #00, #0B, #80, #82 >   ;51
  event-block-record < #85, #0C, #08, #80, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;52
  event-block-record < #8A, #12, #00, #00, #0A, #FF, #FF, #B0, #00, #0B, #80, #95 >   ;53
  event-block-record < #81, #00, #14, #20, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;54
  event-block-record < #84, #0E, #00, #00, #0A, #FF, #FF, #B0, #00, #0B, #80, #82 >   ;55
  event-block-record < #85, #0E, #08, #80, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;56
  event-block-record < #8A, #15, #04, #00, #0A, #FF, #FF, #B0, #00, #43, #80, #7B >   ;57
  event-block-record < #81, #00, #14, #20, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;58
  event-block-record < #84, #12, #00, #00, #0A, #FF, #FF, #B0, #00, #0B, #80, #82 >   ;59
  event-block-record < #86, #00, #90, #20, #0A, #FF, #FF, #B4, #00, #3D, #80, #0F >   ;5A
  event-block-record < #8A, #14, #00, #00, #0A, #FF, #FF, #B8, #00, #34, #80, #9E >   ;5B
  event-block-record < #81, #00, #14, #20, #0A, #FF, #FF, #B0, #00, #0B, #80, #7B >   ;5C
  event-block-record < #83, #0D, #80, #20, #0A, #FF, #FF, #B0, #00, #35, #80, #9E >   ;5D
  event-block-record < #86, #11, #00, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #95 >   ;5E
  event-block-record < #8A, #27, #00, #00, #0A, #FF, #FF, #B0, #00, #4B, #80, #9C >   ;5F
  event-block-record < #81, #06, #10, #20, #0A, #FF, #FF, #90, #00, #0A, #80, #7A >   ;60
  event-block-record < #84, #0C, #00, #00, #0A, #FF, #FF, #90, #00, #0A, #80, #81 >   ;61
  event-block-record < #86, #09, #10, #20, #0A, #FF, #FF, #98, #00, #2F, #80, #2E >   ;62
  event-block-record < #8A, #12, #00, #00, #0A, #FF, #FF, #90, #00, #0A, #80, #8E >   ;63
  event-block-record < #81, #07, #10, #20, #0A, #FF, #FF, #90, #00, #0A, #80, #7A >   ;64
  event-block-record < #84, #0E, #00, #00, #0A, #FF, #FF, #90, #00, #0A, #80, #81 >   ;65
  event-block-record < #86, #0B, #10, #20, #0A, #FF, #FF, #98, #00, #2F, #80, #2E >   ;66
  event-block-record < #8D, #0E, #80, #20, #0A, #FF, #FF, #90, #00, #40, #80, #2E >   ;67
  event-block-record < #81, #09, #10, #20, #0A, #FF, #FF, #90, #00, #0A, #80, #7A >   ;68
  event-block-record < #84, #12, #00, #00, #0A, #FF, #FF, #90, #00, #0A, #80, #81 >   ;69
  event-block-record < #85, #12, #04, #B0, #0A, #FF, #FF, #90, #00, #3B, #80, #8E >   ;6A
  event-block-record < #8A, #1B, #04, #32, #0A, #FF, #FF, #90, #00, #41, #80, #2C >   ;6B
  event-block-record < #81, #0E, #10, #20, #0A, #FF, #FF, #90, #00, #0A, #80, #7A >   ;6C
  event-block-record < #83, #0E, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #87 >   ;6D
  event-block-record < #87, #15, #00, #00, #0A, #FF, #FF, #B4, #00, #3C, #80, #93 >   ;6E
  event-block-record < #8C, #2A, #80, #20, #0A, #FF, #FF, #90, #00, #35, #80, #2D >   ;6F
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #7C >   ;70
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #83 >   ;71
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #83 >   ;72
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #83 >   ;73
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;74
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;75
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;76
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;77
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;78
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;79
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7A
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7B
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7C
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7D
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7E
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;7F
  event-block-record < #81, #0B, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #E6 >   ;80
  event-block-record < #81, #0C, #00, #00, #0A, #FF, #FF, #02, #02, #0C, #80, #E3 >   ;81
  event-block-record < #84, #0B, #00, #00, #0A, #FF, #FF, #34, #00, #3C, #80, #50 >   ;82
  event-block-record < #88, #1E, #00, #00, #0A, #FF, #FF, #90, #00, #07, #80, #32 >   ;83
  event-block-record < #81, #07, #00, #00, #0A, #FF, #FF, #B0, #00, #07, #80, #E2 >   ;84
  event-block-record < #83, #07, #00, #00, #0A, #FF, #FF, #98, #01, #33, #80, #69 >   ;85
  event-block-record < #87, #0F, #10, #20, #0A, #FF, #FF, #90, #00, #07, #80, #E2 >   ;86
  event-block-record < #8A, #1E, #00, #00, #0A, #FF, #FF, #B0, #00, #07, #80, #E2 >   ;87
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;88
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;89
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8A
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8B
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8C
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8D
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8E
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;8F
  event-block-record < #81, #02, #40, #00, #0A, #FF, #FF, #B1, #00, #06, #80, #01 >   ;90
  event-block-record < #82, #0A, #00, #00, #0A, #FF, #FF, #B1, #00, #17, #80, #01 >   ;91
  event-block-record < #83, #00, #0A, #0A, #0A, #FF, #FF, #B1, #00, #18, #80, #01 >   ;92
  event-block-record < #B2, #00, #00, #00, #0A, #FF, #FF, #B5, #00, #4D, #80, #BF >   ;93
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;94
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;95
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;96
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;97
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;98
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;99
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;9A
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;9B
  event-block-record < #81, #07, #0A, #0A, #0A, #FF, #FF, #B1, #00, #18, #80, #0C >   ;9C
  event-block-record < #83, #0A, #00, #00, #0A, #FF, #FF, #B1, #00, #1C, #80, #09 >   ;9D
  event-block-record < #85, #00, #10, #02, #0A, #FF, #FF, #B0, #00, #0E, #80, #08 >   ;9E
  event-block-record < #B2, #32, #00, #00, #0A, #FF, #FF, #B4, #00, #08, #80, #0C >   ;9F
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;A0
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;A1
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;A2
  event-block-record < #BF, #09, #00, #00, #0A, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;A3
  event-block-record < #81, #06, #00, #00, #00, #FF, #FF, #B4, #10, #3C, #80, #88 >   ;A4
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;A5
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;A6
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;A7
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;A8
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;A9
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AA
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AB
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AC
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AD
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AE
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;AF
  event-block-record < #80, #05, #80, #00, #00, #FF, #FF, #B4, #00, #10, #80, #C1 >   ;B0
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B1
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B2
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B3
  event-block-record < #80, #05, #08, #00, #03, #FF, #FF, #B4, #00, #10, #80, #C4 >   ;B4
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B5
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B6
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B7
  event-block-record < #80, #05, #04, #00, #03, #FF, #FF, #B4, #00, #10, #80, #C5 >   ;B8
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;B9
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;BA
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;BB
  event-block-record < #80, #05, #08, #04, #02, #FF, #FF, #B8, #00, #39, #80, #C3 >   ;BC
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;BD
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;BE
  event-block-record < #81, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;BF
  event-block-record < #80, #00, #10, #20, #00, #FF, #FF, #B0, #00, #0F, #80, #BA >   ;C0
  event-block-record < #80, #00, #10, #40, #00, #FF, #FF, #B0, #00, #0F, #80, #BA >   ;C1
  event-block-record < #80, #00, #90, #20, #00, #FF, #FF, #B0, #00, #0E, #80, #BA >   ;C2
  event-block-record < #80, #00, #84, #40, #00, #FF, #FF, #90, #00, #0E, #80, #BA >   ;C3
  event-block-record < #80, #00, #10, #04, #00, #FF, #FF, #B0, #00, #0F, #80, #D2 >   ;C4
  event-block-record < #80, #00, #90, #20, #00, #FF, #FF, #B0, #00, #0E, #80, #D2 >   ;C5
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;C6
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;C7
  event-block-record < #80, #05, #84, #40, #00, #FF, #FF, #90, #00, #36, #80, #C9 >   ;C8
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;C9
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;CA
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;CB
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #B0, #00, #0F, #80, #CA >   ;CC
  event-block-record < #80, #00, #10, #80, #00, #FF, #FF, #B0, #00, #0F, #80, #CA >   ;CD
  event-block-record < #80, #00, #10, #20, #00, #FF, #FF, #B0, #00, #0F, #80, #CA >   ;CE
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;CF
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #C8 >   ;D0
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;D1
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;D2
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;D3
  event-block-record < #80, #00, #24, #00, #00, #FF, #FF, #A0, #00, #4A, #80, #BA >   ;D4
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #A0, #00, #07, #80, #BA >   ;D5
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;D6
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;D7
  event-block-record < #80, #00, #24, #00, #00, #FF, #FF, #80, #00, #4A, #80, #BA >   ;D8
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #B0, #00, #07, #80, #BA >   ;D9
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;DA
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;DB
  event-block-record < #80, #00, #24, #00, #00, #FF, #FF, #A0, #00, #4A, #80, #BA >   ;DC
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #A0, #00, #07, #80, #BA >   ;DD
  event-block-record < #80, #00, #10, #20, #00, #FF, #FF, #A0, #00, #07, #80, #BA >   ;DE
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;DF
  event-block-record < #80, #00, #08, #04, #0A, #FF, #FF, #90, #00, #07, #80, #C9 >   ;E0
  event-block-record < #80, #00, #10, #20, #0A, #FF, #FF, #90, #00, #07, #80, #C9 >   ;E1
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;E2
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;E3
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #90, #00, #0F, #80, #2A >   ;E4
  event-block-record < #80, #05, #00, #00, #00, #FF, #FF, #90, #00, #02, #80, #2A >   ;E5
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;E6
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;E7
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #90, #00, #07, #80, #BA >   ;E8
  event-block-record < #80, #00, #08, #04, #00, #FF, #FF, #B0, #00, #07, #80, #BA >   ;E9
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;EA
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;EB
  event-block-record < #80, #02, #00, #00, #00, #FF, #FF, #90, #00, #44, #80, #00 >   ;EC
  event-block-record < #80, #03, #00, #00, #00, #FF, #FF, #90, #00, #44, #80, #00 >   ;ED
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;EE
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;EF
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F0
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F1
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F2
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F3
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F4
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F5
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F6
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F7
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F8
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;F9
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FA
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FB
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FC
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FD
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FE
  event-block-record < #80, #00, #00, #00, #00, #FF, #FF, #80, #00, #00, #80, #00 >   ;FF
]
---------------------------------------------

; Bank-$1D word table at $1D:F140-$1D:F33F (file 0x0EF140-0x0EF340, 256 little-endian words). $00:D028 indexes ($41 & $FF)*2, loads the word into $1666 and branches to $D0AF when it is zero. Values are dominated by $0100 (162), $FA63 (45) and $0300 (30); the role is unnamed.
; rs1-baserom region `event_word_table` (table, mapped): 0x0EF140..0x0EF340.

event_word_table [
  #$FA63   ;00
  #$FA63   ;01
  #$FA63   ;02
  #$FA63   ;03
  #$FA63   ;04
  #$FA63   ;05
  #$FA63   ;06
  #$FA63   ;07
  #$FA63   ;08
  #$FA63   ;09
  #$FA63   ;0A
  #$FA63   ;0B
  #$FA63   ;0C
  #$FA63   ;0D
  #$FA63   ;0E
  #$FA63   ;0F
  #$FA63   ;10
  #$FA63   ;11
  #$FA63   ;12
  #$FA63   ;13
  #$FA63   ;14
  #$FA63   ;15
  #$FA63   ;16
  #$FA63   ;17
  #$FA63   ;18
  #$FA63   ;19
  #$FA63   ;1A
  #$FA63   ;1B
  #$FA63   ;1C
  #$FA63   ;1D
  #$FA63   ;1E
  #$FA63   ;1F
  #$FA63   ;20
  #$FA63   ;21
  #$FA63   ;22
  #$FA63   ;23
  #$FA63   ;24
  #$FA63   ;25
  #$FFFC   ;26
  #$FA63   ;27
  #$FFFF   ;28
  #$FFFC   ;29
  #$FA63   ;2A
  #$FA63   ;2B
  #$FFFD   ;2C
  #$FFFD   ;2D
  #$FFFD   ;2E
  #$FFFD   ;2F
  #$7654   ;30
  #$FFA5   ;31
  #$FFF8   ;32
  #$FC84   ;33
  #$FFFF   ;34
  #$FF63   ;35
  #$FFF8   ;36
  #$FC84   ;37
  #$FFA5   ;38
  #$FFA5   ;39
  #$FFD5   ;3A
  #$F543   ;3B
  #$FA63   ;3C
  #$FA63   ;3D
  #$FA63   ;3E
  #$FA63   ;3F
  #$0300   ;40
  #$0300   ;41
  #$0300   ;42
  #$0300   ;43
  #$0300   ;44
  #$0300   ;45
  #$0300   ;46
  #$0300   ;47
  #$0300   ;48
  #$0300   ;49
  #$0300   ;4A
  #$0300   ;4B
  #$0300   ;4C
  #$0300   ;4D
  #$0300   ;4E
  #$0300   ;4F
  #$0300   ;50
  #$0300   ;51
  #$0300   ;52
  #$0300   ;53
  #$0300   ;54
  #$0300   ;55
  #$0300   ;56
  #$0300   ;57
  #$0100   ;58
  #$0100   ;59
  #$0300   ;5A
  #$0300   ;5B
  #$0100   ;5C
  #$0100   ;5D
  #$0100   ;5E
  #$0100   ;5F
  #$0100   ;60
  #$0100   ;61
  #$0100   ;62
  #$0100   ;63
  #$0100   ;64
  #$0100   ;65
  #$0100   ;66
  #$0100   ;67
  #$0100   ;68
  #$0100   ;69
  #$0100   ;6A
  #$0100   ;6B
  #$0100   ;6C
  #$0100   ;6D
  #$0100   ;6E
  #$0100   ;6F
  #$0100   ;70
  #$0100   ;71
  #$0300   ;72
  #$0300   ;73
  #$0300   ;74
  #$0300   ;75
  #$0100   ;76
  #$0100   ;77
  #$0100   ;78
  #$0100   ;79
  #$0100   ;7A
  #$0100   ;7B
  #$0100   ;7C
  #$0100   ;7D
  #$0100   ;7E
  #$0100   ;7F
  #$0100   ;80
  #$0100   ;81
  #$0100   ;82
  #$0100   ;83
  #$0100   ;84
  #$0100   ;85
  #$0100   ;86
  #$0100   ;87
  #$0100   ;88
  #$0100   ;89
  #$0100   ;8A
  #$0100   ;8B
  #$0100   ;8C
  #$0100   ;8D
  #$0100   ;8E
  #$0100   ;8F
  #$0100   ;90
  #$0100   ;91
  #$0100   ;92
  #$0100   ;93
  #$0100   ;94
  #$0100   ;95
  #$0100   ;96
  #$0100   ;97
  #$0100   ;98
  #$0100   ;99
  #$0100   ;9A
  #$0100   ;9B
  #$0100   ;9C
  #$0100   ;9D
  #$0100   ;9E
  #$0100   ;9F
  #$0100   ;A0
  #$0100   ;A1
  #$0100   ;A2
  #$0100   ;A3
  #$0100   ;A4
  #$0100   ;A5
  #$0100   ;A6
  #$0100   ;A7
  #$0100   ;A8
  #$0100   ;A9
  #$0100   ;AA
  #$0100   ;AB
  #$0100   ;AC
  #$0100   ;AD
  #$0100   ;AE
  #$0100   ;AF
  #$0100   ;B0
  #$0100   ;B1
  #$0100   ;B2
  #$0100   ;B3
  #$0100   ;B4
  #$0100   ;B5
  #$0100   ;B6
  #$0100   ;B7
  #$0100   ;B8
  #$0100   ;B9
  #$0100   ;BA
  #$0100   ;BB
  #$0100   ;BC
  #$0100   ;BD
  #$0100   ;BE
  #$0100   ;BF
  #$0100   ;C0
  #$0100   ;C1
  #$0100   ;C2
  #$0100   ;C3
  #$0100   ;C4
  #$0100   ;C5
  #$0100   ;C6
  #$0100   ;C7
  #$0100   ;C8
  #$0100   ;C9
  #$0100   ;CA
  #$0100   ;CB
  #$0100   ;CC
  #$0100   ;CD
  #$0100   ;CE
  #$0100   ;CF
  #$0100   ;D0
  #$0100   ;D1
  #$0100   ;D2
  #$0100   ;D3
  #$0100   ;D4
  #$0100   ;D5
  #$0100   ;D6
  #$0100   ;D7
  #$0100   ;D8
  #$0100   ;D9
  #$0100   ;DA
  #$0100   ;DB
  #$0100   ;DC
  #$0100   ;DD
  #$0100   ;DE
  #$0100   ;DF
  #$0100   ;E0
  #$0100   ;E1
  #$0100   ;E2
  #$0100   ;E3
  #$0100   ;E4
  #$0100   ;E5
  #$0100   ;E6
  #$0100   ;E7
  #$0100   ;E8
  #$0100   ;E9
  #$0100   ;EA
  #$0100   ;EB
  #$0100   ;EC
  #$0100   ;ED
  #$0100   ;EE
  #$0100   ;EF
  #$0100   ;F0
  #$0100   ;F1
  #$0100   ;F2
  #$0100   ;F3
  #$0100   ;F4
  #$0100   ;F5
  #$0100   ;F6
  #$0100   ;F7
  #$0100   ;F8
  #$0100   ;F9
  #$0100   ;FA
  #$0100   ;FB
  #$0100   ;FC
  #$0100   ;FD
  #$0100   ;FE
  #$0100   ;FF
]
---------------------------------------------

; Bank-$1D $F340-$F44F (272 B): 8-byte-aligned groups dominated by 00/40/80/FF flag bytes. Verified script readers under active bank $1D: $D1FA reads $F340+$13:BC, $D229 reads $F348+$13:BC, $84B4 reads $F350+$13:0C (byte reads; decoded, not reached by the strict CFG). Record stride and meaning open.
; rs1-baserom region `event_tail_flags_f340` (data, partial): 0x0EF340..0x0EF450.

event_tail_flags_f340 [
  #1E   ;00
  #1E   ;01
  #1E   ;02
  #1E   ;03
  #1E   ;04
  #1E   ;05
  #1E   ;06
  #1E   ;07
  #32   ;08
  #32   ;09
  #32   ;0A
  #32   ;0B
  #32   ;0C
  #32   ;0D
  #32   ;0E
  #32   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #80   ;18
  #80   ;19
  #80   ;1A
  #80   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #FF   ;22
  #FF   ;23
  #FF   ;24
  #FF   ;25
  #FF   ;26
  #FF   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #80   ;2C
  #80   ;2D
  #80   ;2E
  #80   ;2F
  #FF   ;30
  #FF   ;31
  #FF   ;32
  #FF   ;33
  #00   ;34
  #00   ;35
  #00   ;36
  #00   ;37
  #80   ;38
  #00   ;39
  #00   ;3A
  #40   ;3B
  #00   ;3C
  #00   ;3D
  #80   ;3E
  #FF   ;3F
  #00   ;40
  #00   ;41
  #00   ;42
  #80   ;43
  #00   ;44
  #00   ;45
  #00   ;46
  #00   ;47
  #FF   ;48
  #00   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #40   ;4D
  #00   ;4E
  #00   ;4F
  #00   ;50
  #00   ;51
  #40   ;52
  #00   ;53
  #00   ;54
  #FF   ;55
  #FF   ;56
  #40   ;57
  #80   ;58
  #80   ;59
  #80   ;5A
  #40   ;5B
  #60   ;5C
  #80   ;5D
  #00   ;5E
  #40   ;5F
  #00   ;60
  #80   ;61
  #80   ;62
  #80   ;63
  #00   ;64
  #40   ;65
  #40   ;66
  #40   ;67
  #40   ;68
  #FF   ;69
  #FF   ;6A
  #FF   ;6B
  #00   ;6C
  #00   ;6D
  #00   ;6E
  #FF   ;6F
  #00   ;70
  #00   ;71
  #00   ;72
  #00   ;73
  #00   ;74
  #00   ;75
  #00   ;76
  #00   ;77
  #00   ;78
  #00   ;79
  #00   ;7A
  #00   ;7B
  #00   ;7C
  #00   ;7D
  #00   ;7E
  #00   ;7F
  #00   ;80
  #80   ;81
  #00   ;82
  #00   ;83
  #00   ;84
  #00   ;85
  #00   ;86
  #FF   ;87
  #FF   ;88
  #FF   ;89
  #00   ;8A
  #40   ;8B
  #FF   ;8C
  #00   ;8D
  #00   ;8E
  #00   ;8F
  #00   ;90
  #00   ;91
  #00   ;92
  #00   ;93
  #00   ;94
  #00   ;95
  #00   ;96
  #00   ;97
  #00   ;98
  #00   ;99
  #00   ;9A
  #00   ;9B
  #00   ;9C
  #00   ;9D
  #80   ;9E
  #00   ;9F
  #00   ;A0
  #00   ;A1
  #00   ;A2
  #00   ;A3
  #00   ;A4
  #00   ;A5
  #00   ;A6
  #00   ;A7
  #00   ;A8
  #00   ;A9
  #00   ;AA
  #00   ;AB
  #00   ;AC
  #00   ;AD
  #00   ;AE
  #00   ;AF
  #00   ;B0
  #00   ;B1
  #00   ;B2
  #00   ;B3
  #FF   ;B4
  #FF   ;B5
  #00   ;B6
  #00   ;B7
  #00   ;B8
  #00   ;B9
  #00   ;BA
  #00   ;BB
  #00   ;BC
  #80   ;BD
  #40   ;BE
  #00   ;BF
  #00   ;C0
  #00   ;C1
  #00   ;C2
  #00   ;C3
  #00   ;C4
  #00   ;C5
  #00   ;C6
  #00   ;C7
  #00   ;C8
  #00   ;C9
  #00   ;CA
  #00   ;CB
  #00   ;CC
  #00   ;CD
  #00   ;CE
  #00   ;CF
  #00   ;D0
  #00   ;D1
  #80   ;D2
  #80   ;D3
  #80   ;D4
  #80   ;D5
  #00   ;D6
  #00   ;D7
  #00   ;D8
  #00   ;D9
  #80   ;DA
  #40   ;DB
  #40   ;DC
  #80   ;DD
  #00   ;DE
  #00   ;DF
  #00   ;E0
  #00   ;E1
  #00   ;E2
  #00   ;E3
  #00   ;E4
  #00   ;E5
  #00   ;E6
  #00   ;E7
  #00   ;E8
  #00   ;E9
  #00   ;EA
  #00   ;EB
  #00   ;EC
  #00   ;ED
  #00   ;EE
  #00   ;EF
  #00   ;F0
  #00   ;F1
  #00   ;F2
  #00   ;F3
  #00   ;F4
  #00   ;F5
  #00   ;F6
  #00   ;F7
  #00   ;F8
  #C0   ;F9
  #00   ;FA
  #00   ;FB
  #00   ;FC
  #00   ;FD
  #00   ;FE
  #00   ;FF
  #00   ;100
  #00   ;101
  #00   ;102
  #00   ;103
  #00   ;104
  #00   ;105
  #00   ;106
  #00   ;107
  #00   ;108
  #00   ;109
  #00   ;10A
  #00   ;10B
  #00   ;10C
  #00   ;10D
  #80   ;10E
  #80   ;10F
]
---------------------------------------------

; Bank-$1D $F450-$F46F (32 B): byte ramp 00,08,10,18,20,28,30,38,40,48,50,58,60,68,70,78,80,84,88,8C,90,94,98,9C,A0,A4,A8,AC,B0,B4,B8,BC. Verified script readers under active bank $1D: $84C1 reads $F450+$13:B1 (byte) and $8451 reads $F460+$13:B1 (word); decoded, not reached by the strict CFG. Role open.
; rs1-baserom region `event_tail_ramp_f450` (data, partial): 0x0EF450..0x0EF470.

event_tail_ramp_f450 [
  #00   ;00
  #08   ;01
  #10   ;02
  #18   ;03
  #20   ;04
  #28   ;05
  #30   ;06
  #38   ;07
  #40   ;08
  #48   ;09
  #50   ;0A
  #58   ;0B
  #60   ;0C
  #68   ;0D
  #70   ;0E
  #78   ;0F
  #80   ;10
  #84   ;11
  #88   ;12
  #8C   ;13
  #90   ;14
  #94   ;15
  #98   ;16
  #9C   ;17
  #A0   ;18
  #A4   ;19
  #A8   ;1A
  #AC   ;1B
  #B0   ;1C
  #B4   ;1D
  #B8   ;1E
  #BC   ;1F
]
---------------------------------------------

; Bank-$1D $F470-$F4AF (64 B): eight 8-byte zero-padded rows with increasing runs cut off by $FF (row starts: FF, FF, 23, 0C 53, 05 1D 6E, 05 13 3C 71, 04 0C 23 53 A0, 04 0C 1D 3C 6E B3). $8594 computes $F470+8*$13:67 and $859E writes a row byte; verified script writer under active bank $1D, not reached by the strict CFG. Row semantics open.
; rs1-baserom region `event_tail_rows_f470` (data, partial): 0x0EF470..0x0EF4B0.

event_tail_rows_f470 [
  #FF   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #FF   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #23   ;10
  #FF   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #0C   ;18
  #53   ;19
  #FF   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #05   ;20
  #1D   ;21
  #6E   ;22
  #FF   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #05   ;28
  #13   ;29
  #3C   ;2A
  #71   ;2B
  #FF   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #04   ;30
  #0C   ;31
  #23   ;32
  #53   ;33
  #A0   ;34
  #FF   ;35
  #00   ;36
  #00   ;37
  #04   ;38
  #0C   ;39
  #1D   ;3A
  #3C   ;3B
  #6E   ;3C
  #B3   ;3D
  #FF   ;3E
  #00   ;3F
]
---------------------------------------------

; Bank-$1D $F4B0-$F54F: 160 zero bytes after the eight padded rows and before the $F550 lead block; pure zero span (mapped). Base $F4B0 is used by the statically unreachable $877A block: $878A/$8795/$87A9 compute pointers and $87B9/$87C1 write 0/1; no live hit in the Phase 5 battle probes.
; rs1-baserom region `event_tail_zero_f4b0` (padding, mapped): 0x0EF4B0..0x0EF550.

event_tail_zero_f4b0 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
  #00   ;31
  #00   ;32
  #00   ;33
  #00   ;34
  #00   ;35
  #00   ;36
  #00   ;37
  #00   ;38
  #00   ;39
  #00   ;3A
  #00   ;3B
  #00   ;3C
  #00   ;3D
  #00   ;3E
  #00   ;3F
  #00   ;40
  #00   ;41
  #00   ;42
  #00   ;43
  #00   ;44
  #00   ;45
  #00   ;46
  #00   ;47
  #00   ;48
  #00   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #00   ;4D
  #00   ;4E
  #00   ;4F
  #00   ;50
  #00   ;51
  #00   ;52
  #00   ;53
  #00   ;54
  #00   ;55
  #00   ;56
  #00   ;57
  #00   ;58
  #00   ;59
  #00   ;5A
  #00   ;5B
  #00   ;5C
  #00   ;5D
  #00   ;5E
  #00   ;5F
  #00   ;60
  #00   ;61
  #00   ;62
  #00   ;63
  #00   ;64
  #00   ;65
  #00   ;66
  #00   ;67
  #00   ;68
  #00   ;69
  #00   ;6A
  #00   ;6B
  #00   ;6C
  #00   ;6D
  #00   ;6E
  #00   ;6F
  #00   ;70
  #00   ;71
  #00   ;72
  #00   ;73
  #00   ;74
  #00   ;75
  #00   ;76
  #00   ;77
  #00   ;78
  #00   ;79
  #00   ;7A
  #00   ;7B
  #00   ;7C
  #00   ;7D
  #00   ;7E
  #00   ;7F
  #00   ;80
  #00   ;81
  #00   ;82
  #00   ;83
  #00   ;84
  #00   ;85
  #00   ;86
  #00   ;87
  #00   ;88
  #00   ;89
  #00   ;8A
  #00   ;8B
  #00   ;8C
  #00   ;8D
  #00   ;8E
  #00   ;8F
  #00   ;90
  #00   ;91
  #00   ;92
  #00   ;93
  #00   ;94
  #00   ;95
  #00   ;96
  #00   ;97
  #00   ;98
  #00   ;99
  #00   ;9A
  #00   ;9B
  #00   ;9C
  #00   ;9D
  #00   ;9E
  #00   ;9F
]
---------------------------------------------

; Bank-$1D $F550-$F64F lead block: 235 zero bytes plus 21 bytes of $01 inside $F630-$F64F (all 256 bytes are 00 or 01). leads.json keeps the reported lead at $EF550. No direct reader; the $8795 computed arm in the statically unreachable $877A block would land at $F630+ and was not hit in live probes; semantics open.
; rs1-baserom region `event_tail_lead_f550` (data, partial): 0x0EF550..0x0EF650.

event_tail_lead_f550 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
  #00   ;31
  #00   ;32
  #00   ;33
  #00   ;34
  #00   ;35
  #00   ;36
  #00   ;37
  #00   ;38
  #00   ;39
  #00   ;3A
  #00   ;3B
  #00   ;3C
  #00   ;3D
  #00   ;3E
  #00   ;3F
  #00   ;40
  #00   ;41
  #00   ;42
  #00   ;43
  #00   ;44
  #00   ;45
  #00   ;46
  #00   ;47
  #00   ;48
  #00   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #00   ;4D
  #00   ;4E
  #00   ;4F
  #00   ;50
  #00   ;51
  #00   ;52
  #00   ;53
  #00   ;54
  #00   ;55
  #00   ;56
  #00   ;57
  #00   ;58
  #00   ;59
  #00   ;5A
  #00   ;5B
  #00   ;5C
  #00   ;5D
  #00   ;5E
  #00   ;5F
  #00   ;60
  #00   ;61
  #00   ;62
  #00   ;63
  #00   ;64
  #00   ;65
  #00   ;66
  #00   ;67
  #00   ;68
  #00   ;69
  #00   ;6A
  #00   ;6B
  #00   ;6C
  #00   ;6D
  #00   ;6E
  #00   ;6F
  #00   ;70
  #00   ;71
  #00   ;72
  #00   ;73
  #00   ;74
  #00   ;75
  #00   ;76
  #00   ;77
  #00   ;78
  #00   ;79
  #00   ;7A
  #00   ;7B
  #00   ;7C
  #00   ;7D
  #00   ;7E
  #00   ;7F
  #00   ;80
  #00   ;81
  #00   ;82
  #00   ;83
  #00   ;84
  #00   ;85
  #00   ;86
  #00   ;87
  #00   ;88
  #00   ;89
  #00   ;8A
  #00   ;8B
  #00   ;8C
  #00   ;8D
  #00   ;8E
  #00   ;8F
  #00   ;90
  #00   ;91
  #00   ;92
  #00   ;93
  #00   ;94
  #00   ;95
  #00   ;96
  #00   ;97
  #00   ;98
  #00   ;99
  #00   ;9A
  #00   ;9B
  #00   ;9C
  #00   ;9D
  #00   ;9E
  #00   ;9F
  #00   ;A0
  #00   ;A1
  #00   ;A2
  #00   ;A3
  #00   ;A4
  #00   ;A5
  #00   ;A6
  #00   ;A7
  #00   ;A8
  #00   ;A9
  #00   ;AA
  #00   ;AB
  #00   ;AC
  #00   ;AD
  #00   ;AE
  #00   ;AF
  #00   ;B0
  #00   ;B1
  #00   ;B2
  #00   ;B3
  #00   ;B4
  #00   ;B5
  #00   ;B6
  #00   ;B7
  #00   ;B8
  #00   ;B9
  #00   ;BA
  #00   ;BB
  #00   ;BC
  #00   ;BD
  #00   ;BE
  #00   ;BF
  #00   ;C0
  #00   ;C1
  #00   ;C2
  #00   ;C3
  #00   ;C4
  #00   ;C5
  #00   ;C6
  #00   ;C7
  #00   ;C8
  #00   ;C9
  #00   ;CA
  #00   ;CB
  #00   ;CC
  #00   ;CD
  #00   ;CE
  #00   ;CF
  #00   ;D0
  #00   ;D1
  #00   ;D2
  #00   ;D3
  #00   ;D4
  #00   ;D5
  #00   ;D6
  #00   ;D7
  #00   ;D8
  #00   ;D9
  #00   ;DA
  #00   ;DB
  #00   ;DC
  #00   ;DD
  #00   ;DE
  #00   ;DF
  #01   ;E0
  #01   ;E1
  #00   ;E2
  #01   ;E3
  #00   ;E4
  #01   ;E5
  #01   ;E6
  #01   ;E7
  #00   ;E8
  #01   ;E9
  #01   ;EA
  #01   ;EB
  #01   ;EC
  #01   ;ED
  #00   ;EE
  #01   ;EF
  #01   ;F0
  #00   ;F1
  #01   ;F2
  #01   ;F3
  #00   ;F4
  #00   ;F5
  #00   ;F6
  #01   ;F7
  #01   ;F8
  #01   ;F9
  #00   ;FA
  #00   ;FB
  #01   ;FC
  #01   ;FD
  #01   ;FE
  #00   ;FF
]
---------------------------------------------

; Bank-$1D $F650-$F67F (48 B): 0/1 flag area with 30 ones and 18 zeros. No direct reader; the $8795 computed pointer can land here only if the $877A block is entered (no static incoming edge, zero live hits). Provisional.
; rs1-baserom region `event_tail_flags_f650` (data, partial): 0x0EF650..0x0EF680.

event_tail_flags_f650 [
  #01   ;00
  #00   ;01
  #01   ;02
  #00   ;03
  #00   ;04
  #01   ;05
  #01   ;06
  #00   ;07
  #01   ;08
  #00   ;09
  #01   ;0A
  #01   ;0B
  #01   ;0C
  #01   ;0D
  #01   ;0E
  #00   ;0F
  #01   ;10
  #01   ;11
  #01   ;12
  #01   ;13
  #01   ;14
  #01   ;15
  #00   ;16
  #01   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #01   ;1C
  #01   ;1D
  #00   ;1E
  #01   ;1F
  #01   ;20
  #01   ;21
  #00   ;22
  #00   ;23
  #01   ;24
  #00   ;25
  #00   ;26
  #01   ;27
  #01   ;28
  #00   ;29
  #01   ;2A
  #01   ;2B
  #01   ;2C
  #01   ;2D
  #01   ;2E
  #00   ;2F
]
---------------------------------------------

; Bank-$1D $F680-$F73F (192 B): byte parameter runs between the $F650 flags and $F740 arrays. Verified script readers under active bank $1D: $9091 ($F680), $CA52 ($F680+$13:BB), $CA44 ($F698+$13:BB), $92E4 ($F6B0+$13:B4), $92B9 ($F6F0+$13:B4), $9065/$9082/$90A8/$91E9/$920D/$92CE/$9457 ($F730-$F737 bytes), and $C2B3/$BB89 ($F700+0x20*...); all decoded, not reached by the strict CFG. Field meanings open.
; rs1-baserom region `event_tail_runs_f680` (data, partial): 0x0EF680..0x0EF740.

event_tail_runs_f680 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #05   ;18
  #08   ;19
  #08   ;1A
  #08   ;1B
  #08   ;1C
  #08   ;1D
  #08   ;1E
  #08   ;1F
  #08   ;20
  #05   ;21
  #05   ;22
  #05   ;23
  #05   ;24
  #05   ;25
  #05   ;26
  #05   ;27
  #05   ;28
  #05   ;29
  #05   ;2A
  #05   ;2B
  #05   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
  #00   ;31
  #00   ;32
  #00   ;33
  #00   ;34
  #00   ;35
  #00   ;36
  #00   ;37
  #00   ;38
  #00   ;39
  #00   ;3A
  #00   ;3B
  #00   ;3C
  #00   ;3D
  #00   ;3E
  #00   ;3F
  #00   ;40
  #00   ;41
  #00   ;42
  #00   ;43
  #00   ;44
  #00   ;45
  #00   ;46
  #00   ;47
  #00   ;48
  #00   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #00   ;4D
  #00   ;4E
  #00   ;4F
  #00   ;50
  #00   ;51
  #00   ;52
  #00   ;53
  #00   ;54
  #00   ;55
  #00   ;56
  #00   ;57
  #00   ;58
  #00   ;59
  #00   ;5A
  #00   ;5B
  #00   ;5C
  #00   ;5D
  #00   ;5E
  #00   ;5F
  #00   ;60
  #00   ;61
  #00   ;62
  #00   ;63
  #00   ;64
  #00   ;65
  #00   ;66
  #00   ;67
  #00   ;68
  #00   ;69
  #00   ;6A
  #00   ;6B
  #00   ;6C
  #00   ;6D
  #00   ;6E
  #00   ;6F
  #0A   ;70
  #0A   ;71
  #0A   ;72
  #0A   ;73
  #0A   ;74
  #0A   ;75
  #0A   ;76
  #0A   ;77
  #0A   ;78
  #0A   ;79
  #0A   ;7A
  #0A   ;7B
  #0A   ;7C
  #0A   ;7D
  #0A   ;7E
  #0A   ;7F
  #0A   ;80
  #0A   ;81
  #0A   ;82
  #0A   ;83
  #0A   ;84
  #0A   ;85
  #0A   ;86
  #0A   ;87
  #0A   ;88
  #0A   ;89
  #0A   ;8A
  #0A   ;8B
  #0A   ;8C
  #0A   ;8D
  #0A   ;8E
  #0A   ;8F
  #0A   ;90
  #0A   ;91
  #0A   ;92
  #0A   ;93
  #0A   ;94
  #0A   ;95
  #0A   ;96
  #0A   ;97
  #0A   ;98
  #0A   ;99
  #0A   ;9A
  #0A   ;9B
  #00   ;9C
  #00   ;9D
  #00   ;9E
  #00   ;9F
  #00   ;A0
  #00   ;A1
  #00   ;A2
  #00   ;A3
  #00   ;A4
  #00   ;A5
  #00   ;A6
  #00   ;A7
  #00   ;A8
  #00   ;A9
  #00   ;AA
  #00   ;AB
  #00   ;AC
  #00   ;AD
  #00   ;AE
  #00   ;AF
  #07   ;B0
  #32   ;B1
  #05   ;B2
  #03   ;B3
  #22   ;B4
  #05   ;B5
  #06   ;B6
  #08   ;B7
  #00   ;B8
  #00   ;B9
  #00   ;BA
  #00   ;BB
  #00   ;BC
  #00   ;BD
  #00   ;BE
  #00   ;BF
]
---------------------------------------------

; Bank-$1D $F740-$FABF (896 B): indexed byte/word arrays. Verified script readers under active bank $1D: $9573 reads $F740 + var-7f *$13:96 (byte); $BB01/$BC3D read $F840 + 2*(*ptr) words; $C233 reads $FA20 + 2*(...*$13:BB) words; decoded, not reached by the strict CFG. Table layout open.
; rs1-baserom region `event_tail_arrays_f740` (table, partial): 0x0EF740..0x0EFAC0.

event_tail_arrays_f740 [
  #04   ;00
  #10   ;01
  #20   ;02
  #34   ;03
  #08   ;04
  #14   ;05
  #28   ;06
  #3C   ;07
  #0C   ;08
  #1C   ;09
  #2C   ;0A
  #44   ;0B
  #04   ;0C
  #20   ;0D
  #14   ;0E
  #2C   ;0F
  #0C   ;10
  #3C   ;11
  #08   ;12
  #34   ;13
  #1C   ;14
  #28   ;15
  #10   ;16
  #44   ;17
  #04   ;18
  #10   ;19
  #20   ;1A
  #28   ;1B
  #14   ;1C
  #14   ;1D
  #14   ;1E
  #14   ;1F
  #44   ;20
  #44   ;21
  #44   ;22
  #44   ;23
  #04   ;24
  #10   ;25
  #08   ;26
  #14   ;27
  #2C   ;28
  #0C   ;29
  #1C   ;2A
  #34   ;2B
  #20   ;2C
  #28   ;2D
  #3C   ;2E
  #44   ;2F
  #08   ;30
  #1C   ;31
  #04   ;32
  #28   ;33
  #0C   ;34
  #20   ;35
  #34   ;36
  #10   ;37
  #3C   ;38
  #14   ;39
  #2C   ;3A
  #44   ;3B
  #08   ;3C
  #20   ;3D
  #0C   ;3E
  #2C   ;3F
  #04   ;40
  #14   ;41
  #3C   ;42
  #10   ;43
  #1C   ;44
  #28   ;45
  #34   ;46
  #44   ;47
  #04   ;48
  #14   ;49
  #2C   ;4A
  #08   ;4B
  #1C   ;4C
  #34   ;4D
  #20   ;4E
  #0C   ;4F
  #3C   ;50
  #10   ;51
  #28   ;52
  #44   ;53
  #1C   ;54
  #08   ;55
  #2C   ;56
  #0C   ;57
  #34   ;58
  #10   ;59
  #20   ;5A
  #3C   ;5B
  #04   ;5C
  #14   ;5D
  #28   ;5E
  #44   ;5F
  #04   ;60
  #10   ;61
  #20   ;62
  #34   ;63
  #08   ;64
  #14   ;65
  #28   ;66
  #3C   ;67
  #0C   ;68
  #1C   ;69
  #2C   ;6A
  #44   ;6B
  #2C   ;6C
  #04   ;6D
  #14   ;6E
  #08   ;6F
  #28   ;70
  #3C   ;71
  #0C   ;72
  #1C   ;73
  #34   ;74
  #10   ;75
  #20   ;76
  #44   ;77
  #10   ;78
  #2C   ;79
  #08   ;7A
  #1C   ;7B
  #3C   ;7C
  #0C   ;7D
  #28   ;7E
  #44   ;7F
  #04   ;80
  #14   ;81
  #20   ;82
  #34   ;83
  #04   ;84
  #10   ;85
  #0C   ;86
  #14   ;87
  #28   ;88
  #3C   ;89
  #20   ;8A
  #08   ;8B
  #1C   ;8C
  #2C   ;8D
  #44   ;8E
  #34   ;8F
  #04   ;90
  #20   ;91
  #08   ;92
  #14   ;93
  #28   ;94
  #1C   ;95
  #0C   ;96
  #2C   ;97
  #3C   ;98
  #44   ;99
  #10   ;9A
  #34   ;9B
  #34   ;9C
  #04   ;9D
  #04   ;9E
  #04   ;9F
  #04   ;A0
  #04   ;A1
  #04   ;A2
  #04   ;A3
  #04   ;A4
  #04   ;A5
  #04   ;A6
  #04   ;A7
  #04   ;A8
  #04   ;A9
  #04   ;AA
  #04   ;AB
  #04   ;AC
  #04   ;AD
  #04   ;AE
  #04   ;AF
  #04   ;B0
  #04   ;B1
  #04   ;B2
  #04   ;B3
  #04   ;B4
  #04   ;B5
  #04   ;B6
  #04   ;B7
  #04   ;B8
  #04   ;B9
  #04   ;BA
  #04   ;BB
  #04   ;BC
  #04   ;BD
  #04   ;BE
  #04   ;BF
  #04   ;C0
  #04   ;C1
  #04   ;C2
  #04   ;C3
  #04   ;C4
  #04   ;C5
  #04   ;C6
  #04   ;C7
  #04   ;C8
  #04   ;C9
  #04   ;CA
  #04   ;CB
  #04   ;CC
  #04   ;CD
  #04   ;CE
  #04   ;CF
  #04   ;D0
  #04   ;D1
  #04   ;D2
  #04   ;D3
  #04   ;D4
  #04   ;D5
  #04   ;D6
  #04   ;D7
  #04   ;D8
  #04   ;D9
  #04   ;DA
  #04   ;DB
  #04   ;DC
  #04   ;DD
  #04   ;DE
  #04   ;DF
  #04   ;E0
  #04   ;E1
  #04   ;E2
  #04   ;E3
  #04   ;E4
  #04   ;E5
  #04   ;E6
  #04   ;E7
  #04   ;E8
  #04   ;E9
  #04   ;EA
  #04   ;EB
  #04   ;EC
  #04   ;ED
  #04   ;EE
  #04   ;EF
  #04   ;F0
  #04   ;F1
  #04   ;F2
  #04   ;F3
  #04   ;F4
  #04   ;F5
  #04   ;F6
  #04   ;F7
  #04   ;F8
  #04   ;F9
  #04   ;FA
  #04   ;FB
  #04   ;FC
  #04   ;FD
  #04   ;FE
  #04   ;FF
  #5A   ;100
  #00   ;101
  #DC   ;102
  #00   ;103
  #40   ;104
  #06   ;105
  #30   ;106
  #75   ;107
  #B4   ;108
  #00   ;109
  #EA   ;10A
  #01   ;10B
  #06   ;10C
  #0E   ;10D
  #30   ;10E
  #75   ;10F
  #EA   ;110
  #01   ;111
  #32   ;112
  #05   ;113
  #DA   ;114
  #25   ;115
  #30   ;116
  #75   ;117
  #EA   ;118
  #01   ;119
  #32   ;11A
  #05   ;11B
  #DA   ;11C
  #25   ;11D
  #30   ;11E
  #75   ;11F
  #D2   ;120
  #00   ;121
  #4E   ;122
  #02   ;123
  #CC   ;124
  #10   ;125
  #30   ;126
  #75   ;127
  #04   ;128
  #01   ;129
  #BC   ;12A
  #02   ;12B
  #32   ;12C
  #14   ;12D
  #30   ;12E
  #75   ;12F
  #5A   ;130
  #00   ;131
  #DC   ;132
  #00   ;133
  #40   ;134
  #06   ;135
  #30   ;136
  #75   ;137
  #01   ;138
  #00   ;139
  #20   ;13A
  #03   ;13B
  #32   ;13C
  #05   ;13D
  #30   ;13E
  #75   ;13F
  #5A   ;140
  #00   ;141
  #E8   ;142
  #03   ;143
  #01   ;144
  #00   ;145
  #01   ;146
  #00   ;147
  #01   ;148
  #00   ;149
  #01   ;14A
  #00   ;14B
  #01   ;14C
  #00   ;14D
  #10   ;14E
  #27   ;14F
  #01   ;150
  #00   ;151
  #01   ;152
  #00   ;153
  #01   ;154
  #00   ;155
  #01   ;156
  #00   ;157
  #01   ;158
  #00   ;159
  #01   ;15A
  #00   ;15B
  #01   ;15C
  #00   ;15D
  #01   ;15E
  #00   ;15F
  #01   ;160
  #00   ;161
  #01   ;162
  #00   ;163
  #01   ;164
  #00   ;165
  #01   ;166
  #00   ;167
  #01   ;168
  #00   ;169
  #01   ;16A
  #00   ;16B
  #01   ;16C
  #00   ;16D
  #01   ;16E
  #00   ;16F
  #01   ;170
  #00   ;171
  #01   ;172
  #00   ;173
  #01   ;174
  #00   ;175
  #01   ;176
  #00   ;177
  #01   ;178
  #00   ;179
  #01   ;17A
  #00   ;17B
  #01   ;17C
  #00   ;17D
  #01   ;17E
  #00   ;17F
  #1E   ;180
  #00   ;181
  #FA   ;182
  #00   ;183
  #D0   ;184
  #07   ;185
  #F4   ;186
  #01   ;187
  #F4   ;188
  #01   ;189
  #F4   ;18A
  #01   ;18B
  #F4   ;18C
  #01   ;18D
  #F4   ;18E
  #01   ;18F
  #F4   ;190
  #01   ;191
  #F4   ;192
  #01   ;193
  #F4   ;194
  #01   ;195
  #F4   ;196
  #01   ;197
  #F4   ;198
  #01   ;199
  #64   ;19A
  #00   ;19B
  #01   ;19C
  #00   ;19D
  #01   ;19E
  #00   ;19F
  #01   ;1A0
  #00   ;1A1
  #01   ;1A2
  #00   ;1A3
  #01   ;1A4
  #00   ;1A5
  #01   ;1A6
  #00   ;1A7
  #B8   ;1A8
  #0B   ;1A9
  #88   ;1AA
  #13   ;1AB
  #F4   ;1AC
  #01   ;1AD
  #01   ;1AE
  #00   ;1AF
  #10   ;1B0
  #27   ;1B1
  #10   ;1B2
  #27   ;1B3
  #01   ;1B4
  #00   ;1B5
  #01   ;1B6
  #00   ;1B7
  #01   ;1B8
  #00   ;1B9
  #01   ;1BA
  #00   ;1BB
  #01   ;1BC
  #00   ;1BD
  #01   ;1BE
  #00   ;1BF
  #01   ;1C0
  #00   ;1C1
  #01   ;1C2
  #00   ;1C3
  #01   ;1C4
  #00   ;1C5
  #01   ;1C6
  #00   ;1C7
  #01   ;1C8
  #00   ;1C9
  #01   ;1CA
  #00   ;1CB
  #01   ;1CC
  #00   ;1CD
  #01   ;1CE
  #00   ;1CF
  #01   ;1D0
  #00   ;1D1
  #01   ;1D2
  #00   ;1D3
  #01   ;1D4
  #00   ;1D5
  #01   ;1D6
  #00   ;1D7
  #01   ;1D8
  #00   ;1D9
  #01   ;1DA
  #00   ;1DB
  #01   ;1DC
  #00   ;1DD
  #01   ;1DE
  #00   ;1DF
  #01   ;1E0
  #00   ;1E1
  #01   ;1E2
  #00   ;1E3
  #01   ;1E4
  #00   ;1E5
  #01   ;1E6
  #00   ;1E7
  #01   ;1E8
  #00   ;1E9
  #01   ;1EA
  #00   ;1EB
  #01   ;1EC
  #00   ;1ED
  #01   ;1EE
  #00   ;1EF
  #01   ;1F0
  #00   ;1F1
  #01   ;1F2
  #00   ;1F3
  #01   ;1F4
  #00   ;1F5
  #01   ;1F6
  #00   ;1F7
  #01   ;1F8
  #00   ;1F9
  #01   ;1FA
  #00   ;1FB
  #01   ;1FC
  #00   ;1FD
  #01   ;1FE
  #00   ;1FF
  #A0   ;200
  #00   ;201
  #B8   ;202
  #01   ;203
  #54   ;204
  #00   ;205
  #DC   ;206
  #05   ;207
  #FC   ;208
  #08   ;209
  #84   ;20A
  #03   ;20B
  #70   ;20C
  #17   ;20D
  #0F   ;20E
  #27   ;20F
  #A0   ;210
  #0F   ;211
  #01   ;212
  #00   ;213
  #01   ;214
  #00   ;215
  #01   ;216
  #00   ;217
  #01   ;218
  #00   ;219
  #32   ;21A
  #00   ;21B
  #FA   ;21C
  #00   ;21D
  #BC   ;21E
  #02   ;21F
  #78   ;220
  #05   ;221
  #60   ;222
  #09   ;223
  #74   ;224
  #0E   ;225
  #01   ;226
  #00   ;227
  #10   ;228
  #27   ;229
  #01   ;22A
  #00   ;22B
  #10   ;22C
  #27   ;22D
  #01   ;22E
  #00   ;22F
  #01   ;230
  #00   ;231
  #01   ;232
  #00   ;233
  #FA   ;234
  #00   ;235
  #BC   ;236
  #02   ;237
  #78   ;238
  #05   ;239
  #60   ;23A
  #09   ;23B
  #74   ;23C
  #0E   ;23D
  #B4   ;23E
  #14   ;23F
  #01   ;240
  #00   ;241
  #01   ;242
  #00   ;243
  #01   ;244
  #00   ;245
  #01   ;246
  #00   ;247
  #01   ;248
  #00   ;249
  #01   ;24A
  #00   ;24B
  #01   ;24C
  #00   ;24D
  #10   ;24E
  #27   ;24F
  #01   ;250
  #00   ;251
  #01   ;252
  #00   ;253
  #01   ;254
  #00   ;255
  #01   ;256
  #00   ;257
  #01   ;258
  #00   ;259
  #01   ;25A
  #00   ;25B
  #88   ;25C
  #13   ;25D
  #01   ;25E
  #00   ;25F
  #01   ;260
  #00   ;261
  #01   ;262
  #00   ;263
  #01   ;264
  #00   ;265
  #01   ;266
  #00   ;267
  #01   ;268
  #00   ;269
  #01   ;26A
  #00   ;26B
  #01   ;26C
  #00   ;26D
  #01   ;26E
  #00   ;26F
  #01   ;270
  #00   ;271
  #01   ;272
  #00   ;273
  #01   ;274
  #00   ;275
  #01   ;276
  #00   ;277
  #01   ;278
  #00   ;279
  #01   ;27A
  #00   ;27B
  #01   ;27C
  #00   ;27D
  #01   ;27E
  #00   ;27F
  #01   ;280
  #00   ;281
  #01   ;282
  #00   ;283
  #01   ;284
  #00   ;285
  #01   ;286
  #00   ;287
  #01   ;288
  #00   ;289
  #01   ;28A
  #00   ;28B
  #01   ;28C
  #00   ;28D
  #01   ;28E
  #00   ;28F
  #01   ;290
  #00   ;291
  #01   ;292
  #00   ;293
  #01   ;294
  #00   ;295
  #01   ;296
  #00   ;297
  #01   ;298
  #00   ;299
  #01   ;29A
  #00   ;29B
  #01   ;29C
  #00   ;29D
  #01   ;29E
  #00   ;29F
  #01   ;2A0
  #00   ;2A1
  #01   ;2A2
  #00   ;2A3
  #01   ;2A4
  #00   ;2A5
  #01   ;2A6
  #00   ;2A7
  #01   ;2A8
  #00   ;2A9
  #01   ;2AA
  #00   ;2AB
  #01   ;2AC
  #00   ;2AD
  #01   ;2AE
  #00   ;2AF
  #01   ;2B0
  #00   ;2B1
  #01   ;2B2
  #00   ;2B3
  #01   ;2B4
  #00   ;2B5
  #01   ;2B6
  #00   ;2B7
  #01   ;2B8
  #00   ;2B9
  #01   ;2BA
  #00   ;2BB
  #01   ;2BC
  #00   ;2BD
  #01   ;2BE
  #00   ;2BF
  #01   ;2C0
  #00   ;2C1
  #01   ;2C2
  #00   ;2C3
  #01   ;2C4
  #00   ;2C5
  #01   ;2C6
  #00   ;2C7
  #01   ;2C8
  #00   ;2C9
  #01   ;2CA
  #00   ;2CB
  #01   ;2CC
  #00   ;2CD
  #01   ;2CE
  #00   ;2CF
  #01   ;2D0
  #00   ;2D1
  #01   ;2D2
  #00   ;2D3
  #64   ;2D4
  #00   ;2D5
  #01   ;2D6
  #00   ;2D7
  #01   ;2D8
  #00   ;2D9
  #01   ;2DA
  #00   ;2DB
  #10   ;2DC
  #27   ;2DD
  #01   ;2DE
  #00   ;2DF
  #96   ;2E0
  #00   ;2E1
  #FA   ;2E2
  #00   ;2E3
  #58   ;2E4
  #02   ;2E5
  #58   ;2E6
  #02   ;2E7
  #FC   ;2E8
  #08   ;2E9
  #74   ;2EA
  #0E   ;2EB
  #A8   ;2EC
  #16   ;2ED
  #F0   ;2EE
  #23   ;2EF
  #96   ;2F0
  #00   ;2F1
  #96   ;2F2
  #00   ;2F3
  #FA   ;2F4
  #00   ;2F5
  #FA   ;2F6
  #00   ;2F7
  #90   ;2F8
  #01   ;2F9
  #84   ;2FA
  #03   ;2FB
  #FC   ;2FC
  #08   ;2FD
  #A8   ;2FE
  #16   ;2FF
  #96   ;300
  #00   ;301
  #96   ;302
  #00   ;303
  #58   ;304
  #02   ;305
  #DC   ;306
  #05   ;307
  #DC   ;308
  #05   ;309
  #FC   ;30A
  #08   ;30B
  #FC   ;30C
  #08   ;30D
  #A8   ;30E
  #16   ;30F
  #96   ;310
  #00   ;311
  #FA   ;312
  #00   ;313
  #58   ;314
  #02   ;315
  #FC   ;316
  #08   ;317
  #74   ;318
  #0E   ;319
  #A8   ;31A
  #16   ;31B
  #F0   ;31C
  #23   ;31D
  #AC   ;31E
  #26   ;31F
  #96   ;320
  #00   ;321
  #FA   ;322
  #00   ;323
  #90   ;324
  #01   ;325
  #DC   ;326
  #05   ;327
  #DC   ;328
  #05   ;329
  #74   ;32A
  #0E   ;32B
  #A8   ;32C
  #16   ;32D
  #F0   ;32E
  #23   ;32F
  #96   ;330
  #00   ;331
  #0E   ;332
  #01   ;333
  #EA   ;334
  #01   ;335
  #4C   ;336
  #04   ;337
  #6C   ;338
  #07   ;339
  #AC   ;33A
  #0D   ;33B
  #D4   ;33C
  #17   ;33D
  #54   ;33E
  #24   ;33F
  #96   ;340
  #00   ;341
  #0E   ;342
  #01   ;343
  #EA   ;344
  #01   ;345
  #70   ;346
  #03   ;347
  #6C   ;348
  #07   ;349
  #54   ;34A
  #0B   ;34B
  #EC   ;34C
  #13   ;34D
  #AC   ;34E
  #26   ;34F
  #96   ;350
  #00   ;351
  #96   ;352
  #00   ;353
  #96   ;354
  #00   ;355
  #96   ;356
  #00   ;357
  #58   ;358
  #02   ;359
  #84   ;35A
  #03   ;35B
  #84   ;35C
  #03   ;35D
  #F0   ;35E
  #23   ;35F
  #96   ;360
  #00   ;361
  #96   ;362
  #00   ;363
  #84   ;364
  #03   ;365
  #DC   ;366
  #05   ;367
  #DC   ;368
  #05   ;369
  #DC   ;36A
  #05   ;36B
  #FC   ;36C
  #08   ;36D
  #A8   ;36E
  #16   ;36F
  #96   ;370
  #00   ;371
  #96   ;372
  #00   ;373
  #84   ;374
  #03   ;375
  #84   ;376
  #03   ;377
  #DC   ;378
  #05   ;379
  #FC   ;37A
  #08   ;37B
  #74   ;37C
  #0E   ;37D
  #AC   ;37E
  #26   ;37F
]
---------------------------------------------

; Bank-$1D $FAC0-$FF2F (1,136 B): record and byte tables. Verified script readers under active bank $1D: core CFG reaches $B6EF/$B728 ($FBC0/$FBD8 3-byte), $B783 ($FD25), $B8BA ($FBF0+...), $B8CB/$B905/$B930 ($FC38/$FC54/$FCB6), $B97B/$B9C1 ($FCBD/$FD15) and $8103/$8113 ($FD2D/$FD4D); table graph adds $CCA4 ($FF2D) and $D30D ($FDDD); dead sites include $B948 ($FC30), $B5CD/$B62D ($FAC0), $D2FE ($FE2C), $D31E ($FD5D) and $D3C3/$D3D2/$D3E3. $13:DD is written by $90F9/$94A8/$934A/$D273/$D280/$D293 and live-confirmed consumed by native $00:B4BC; $D31E was live-confirmed at $FD95 (frame 25801), and the extended run hit $FDDB/$FD91. Record layouts beyond accessed offsets open.
; rs1-baserom region `event_tail_records_fac0` (data, partial): 0x0EFAC0..0x0EFF30.

event_tail_records_fac0 [
  #05   ;00
  #4B   ;01
  #4B   ;02
  #4B   ;03
  #04   ;04
  #06   ;05
  #03   ;06
  #07   ;07
  #02   ;08
  #08   ;09
  #32   ;0A
  #07   ;0B
  #32   ;0C
  #E1   ;0D
  #4B   ;0E
  #46   ;0F
  #1A   ;10
  #A7   ;11
  #51   ;12
  #53   ;13
  #81   ;14
  #7D   ;15
  #81   ;16
  #81   ;17
  #0D   ;18
  #11   ;19
  #05   ;1A
  #81   ;1B
  #32   ;1C
  #23   ;1D
  #28   ;1E
  #2D   ;1F
  #10   ;20
  #18   ;21
  #11   ;22
  #17   ;23
  #12   ;24
  #45   ;25
  #0F   ;26
  #19   ;27
  #EA   ;28
  #05   ;29
  #05   ;2A
  #05   ;2B
  #05   ;2C
  #05   ;2D
  #09   ;2E
  #0B   ;2F
  #08   ;30
  #0C   ;31
  #0E   ;32
  #10   ;33
  #0D   ;34
  #11   ;35
  #0F   ;36
  #22   ;37
  #24   ;38
  #21   ;39
  #25   ;3A
  #20   ;3B
  #26   ;3C
  #1F   ;3D
  #27   ;3E
  #1E   ;3F
  #28   ;40
  #1D   ;41
  #29   ;42
  #0A   ;43
  #0A   ;44
  #0A   ;45
  #23   ;46
  #23   ;47
  #32   ;48
  #32   ;49
  #32   ;4A
  #52   ;4B
  #27   ;4C
  #04   ;4D
  #06   ;4E
  #8D   ;4F
  #07   ;50
  #02   ;51
  #08   ;52
  #01   ;53
  #09   ;54
  #09   ;55
  #0B   ;56
  #08   ;57
  #0C   ;58
  #07   ;59
  #0D   ;5A
  #06   ;5B
  #0E   ;5C
  #05   ;5D
  #0F   ;5E
  #18   ;5F
  #1A   ;60
  #17   ;61
  #1B   ;62
  #16   ;63
  #1C   ;64
  #15   ;65
  #E3   ;66
  #81   ;67
  #55   ;68
  #1D   ;69
  #14   ;6A
  #1E   ;6B
  #19   ;6C
  #31   ;6D
  #33   ;6E
  #55   ;6F
  #52   ;70
  #30   ;71
  #34   ;72
  #53   ;73
  #54   ;74
  #2F   ;75
  #35   ;76
  #42   ;77
  #81   ;78
  #82   ;79
  #81   ;7A
  #82   ;7B
  #27   ;7C
  #29   ;7D
  #26   ;7E
  #2A   ;7F
  #25   ;80
  #2B   ;81
  #29   ;82
  #31   ;83
  #28   ;84
  #A9   ;85
  #45   ;86
  #2D   ;87
  #2D   ;88
  #2D   ;89
  #2D   ;8A
  #04   ;8B
  #06   ;8C
  #03   ;8D
  #07   ;8E
  #09   ;8F
  #0B   ;90
  #9A   ;91
  #0C   ;92
  #0A   ;93
  #0A   ;94
  #0A   ;95
  #0F   ;96
  #0F   ;97
  #0F   ;98
  #0F   ;99
  #0F   ;9A
  #0F   ;9B
  #0A   ;9C
  #0A   ;9D
  #0A   ;9E
  #0A   ;9F
  #0A   ;A0
  #0A   ;A1
  #0F   ;A2
  #0F   ;A3
  #0F   ;A4
  #0F   ;A5
  #0F   ;A6
  #0F   ;A7
  #19   ;A8
  #19   ;A9
  #19   ;AA
  #19   ;AB
  #19   ;AC
  #19   ;AD
  #19   ;AE
  #19   ;AF
  #19   ;B0
  #0A   ;B1
  #0A   ;B2
  #19   ;B3
  #19   ;B4
  #19   ;B5
  #19   ;B6
  #0F   ;B7
  #0F   ;B8
  #05   ;B9
  #05   ;BA
  #19   ;BB
  #47   ;BC
  #19   ;BD
  #0A   ;BE
  #43   ;BF
  #28   ;C0
  #89   ;C1
  #05   ;C2
  #0A   ;C3
  #32   ;C4
  #05   ;C5
  #05   ;C6
  #05   ;C7
  #05   ;C8
  #05   ;C9
  #4B   ;CA
  #32   ;CB
  #05   ;CC
  #05   ;CD
  #05   ;CE
  #05   ;CF
  #05   ;D0
  #05   ;D1
  #05   ;D2
  #05   ;D3
  #05   ;D4
  #05   ;D5
  #05   ;D6
  #05   ;D7
  #13   ;D8
  #07   ;D9
  #17   ;DA
  #05   ;DB
  #05   ;DC
  #05   ;DD
  #05   ;DE
  #E6   ;DF
  #32   ;E0
  #32   ;E1
  #52   ;E2
  #27   ;E3
  #A8   ;E4
  #81   ;E5
  #05   ;E6
  #05   ;E7
  #05   ;E8
  #05   ;E9
  #0A   ;EA
  #0F   ;EB
  #0F   ;EC
  #01   ;ED
  #32   ;EE
  #3C   ;EF
  #81   ;F0
  #1E   ;F1
  #81   ;F2
  #50   ;F3
  #54   ;F4
  #55   ;F5
  #94   ;F6
  #05   ;F7
  #96   ;F8
  #58   ;F9
  #4E   ;FA
  #81   ;FB
  #19   ;FC
  #19   ;FD
  #44   ;FE
  #19   ;FF
  #03   ;100
  #00   ;101
  #00   ;102
  #02   ;103
  #00   ;104
  #01   ;105
  #01   ;106
  #02   ;107
  #00   ;108
  #01   ;109
  #01   ;10A
  #01   ;10B
  #01   ;10C
  #00   ;10D
  #02   ;10E
  #00   ;10F
  #03   ;110
  #00   ;111
  #00   ;112
  #02   ;113
  #01   ;114
  #00   ;115
  #01   ;116
  #02   ;117
  #02   ;118
  #01   ;119
  #00   ;11A
  #02   ;11B
  #00   ;11C
  #01   ;11D
  #01   ;11E
  #02   ;11F
  #00   ;120
  #01   ;121
  #01   ;122
  #01   ;123
  #01   ;124
  #00   ;125
  #02   ;126
  #00   ;127
  #03   ;128
  #00   ;129
  #00   ;12A
  #01   ;12B
  #02   ;12C
  #00   ;12D
  #00   ;12E
  #03   ;12F
  #01   ;130
  #01   ;131
  #06   ;132
  #06   ;133
  #85   ;134
  #02   ;135
  #06   ;136
  #80   ;137
  #01   ;138
  #01   ;139
  #06   ;13A
  #85   ;13B
  #85   ;13C
  #06   ;13D
  #00   ;13E
  #85   ;13F
  #01   ;140
  #06   ;141
  #02   ;142
  #06   ;143
  #80   ;144
  #02   ;145
  #02   ;146
  #84   ;147
  #01   ;148
  #85   ;149
  #06   ;14A
  #80   ;14B
  #85   ;14C
  #02   ;14D
  #84   ;14E
  #84   ;14F
  #81   ;150
  #85   ;151
  #80   ;152
  #85   ;153
  #83   ;154
  #84   ;155
  #84   ;156
  #83   ;157
  #06   ;158
  #06   ;159
  #02   ;15A
  #02   ;15B
  #84   ;15C
  #02   ;15D
  #02   ;15E
  #82   ;15F
  #85   ;160
  #85   ;161
  #84   ;162
  #84   ;163
  #83   ;164
  #82   ;165
  #84   ;166
  #83   ;167
  #05   ;168
  #03   ;169
  #04   ;16A
  #83   ;16B
  #83   ;16C
  #04   ;16D
  #03   ;16E
  #83   ;16F
  #04   ;170
  #08   ;171
  #09   ;172
  #03   ;173
  #02   ;174
  #01   ;175
  #00   ;176
  #07   ;177
  #04   ;178
  #00   ;179
  #00   ;17A
  #00   ;17B
  #04   ;17C
  #00   ;17D
  #08   ;17E
  #00   ;17F
  #04   ;180
  #00   ;181
  #00   ;182
  #00   ;183
  #04   ;184
  #00   ;185
  #14   ;186
  #00   ;187
  #04   ;188
  #00   ;189
  #14   ;18A
  #00   ;18B
  #04   ;18C
  #00   ;18D
  #00   ;18E
  #00   ;18F
  #04   ;190
  #00   ;191
  #08   ;192
  #00   ;193
  #FF   ;194
  #FF   ;195
  #80   ;196
  #01   ;197
  #FF   ;198
  #FF   ;199
  #FF   ;19A
  #FF   ;19B
  #FF   ;19C
  #FF   ;19D
  #FF   ;19E
  #FF   ;19F
  #FF   ;1A0
  #FF   ;1A1
  #FF   ;1A2
  #FF   ;1A3
  #81   ;1A4
  #01   ;1A5
  #FF   ;1A6
  #FF   ;1A7
  #FF   ;1A8
  #FF   ;1A9
  #FF   ;1AA
  #FF   ;1AB
  #FF   ;1AC
  #FF   ;1AD
  #FF   ;1AE
  #FF   ;1AF
  #FF   ;1B0
  #FF   ;1B1
  #82   ;1B2
  #01   ;1B3
  #FF   ;1B4
  #FF   ;1B5
  #FF   ;1B6
  #FF   ;1B7
  #FF   ;1B8
  #FF   ;1B9
  #FF   ;1BA
  #FF   ;1BB
  #FF   ;1BC
  #FF   ;1BD
  #FF   ;1BE
  #FF   ;1BF
  #FF   ;1C0
  #FF   ;1C1
  #FF   ;1C2
  #FF   ;1C3
  #FF   ;1C4
  #FF   ;1C5
  #FF   ;1C6
  #FF   ;1C7
  #FF   ;1C8
  #FF   ;1C9
  #FF   ;1CA
  #FF   ;1CB
  #FF   ;1CC
  #FF   ;1CD
  #82   ;1CE
  #01   ;1CF
  #FF   ;1D0
  #FF   ;1D1
  #FF   ;1D2
  #FF   ;1D3
  #FF   ;1D4
  #FF   ;1D5
  #FF   ;1D6
  #FF   ;1D7
  #FF   ;1D8
  #FF   ;1D9
  #FF   ;1DA
  #FF   ;1DB
  #81   ;1DC
  #01   ;1DD
  #FF   ;1DE
  #FF   ;1DF
  #FF   ;1E0
  #FF   ;1E1
  #FF   ;1E2
  #FF   ;1E3
  #FF   ;1E4
  #FF   ;1E5
  #FF   ;1E6
  #FF   ;1E7
  #FF   ;1E8
  #FF   ;1E9
  #80   ;1EA
  #01   ;1EB
  #FF   ;1EC
  #FF   ;1ED
  #FF   ;1EE
  #FF   ;1EF
  #FF   ;1F0
  #FF   ;1F1
  #FF   ;1F2
  #FF   ;1F3
  #FF   ;1F4
  #FF   ;1F5
  #04   ;1F6
  #06   ;1F7
  #03   ;1F8
  #00   ;1F9
  #03   ;1FA
  #06   ;1FB
  #04   ;1FC
  #02   ;1FD
  #D5   ;1FE
  #FC   ;1FF
  #02   ;200
  #D9   ;201
  #FC   ;202
  #04   ;203
  #DD   ;204
  #FC   ;205
  #04   ;206
  #E5   ;207
  #FC   ;208
  #01   ;209
  #ED   ;20A
  #FC   ;20B
  #02   ;20C
  #EF   ;20D
  #FC   ;20E
  #04   ;20F
  #F3   ;210
  #FC   ;211
  #02   ;212
  #FB   ;213
  #FC   ;214
  #40   ;215
  #03   ;216
  #40   ;217
  #03   ;218
  #40   ;219
  #03   ;21A
  #40   ;21B
  #03   ;21C
  #40   ;21D
  #03   ;21E
  #40   ;21F
  #03   ;220
  #40   ;221
  #03   ;222
  #40   ;223
  #03   ;224
  #40   ;225
  #03   ;226
  #40   ;227
  #03   ;228
  #40   ;229
  #03   ;22A
  #40   ;22B
  #03   ;22C
  #40   ;22D
  #03   ;22E
  #40   ;22F
  #03   ;230
  #AF   ;231
  #01   ;232
  #40   ;233
  #03   ;234
  #40   ;235
  #03   ;236
  #40   ;237
  #03   ;238
  #40   ;239
  #03   ;23A
  #40   ;23B
  #03   ;23C
  #40   ;23D
  #03   ;23E
  #00   ;23F
  #00   ;240
  #00   ;241
  #00   ;242
  #00   ;243
  #00   ;244
  #00   ;245
  #00   ;246
  #00   ;247
  #00   ;248
  #00   ;249
  #00   ;24A
  #00   ;24B
  #00   ;24C
  #00   ;24D
  #00   ;24E
  #00   ;24F
  #00   ;250
  #00   ;251
  #00   ;252
  #00   ;253
  #00   ;254
  #C8   ;255
  #00   ;256
  #32   ;257
  #00   ;258
  #64   ;259
  #00   ;25A
  #C8   ;25B
  #00   ;25C
  #0A   ;25D
  #00   ;25E
  #0A   ;25F
  #00   ;260
  #64   ;261
  #00   ;262
  #0A   ;263
  #00   ;264
  #12   ;265
  #16   ;266
  #1A   ;267
  #1E   ;268
  #10   ;269
  #14   ;26A
  #18   ;26B
  #1C   ;26C
  #00   ;26D
  #00   ;26E
  #00   ;26F
  #00   ;270
  #00   ;271
  #40   ;272
  #40   ;273
  #80   ;274
  #00   ;275
  #08   ;276
  #08   ;277
  #00   ;278
  #40   ;279
  #40   ;27A
  #00   ;27B
  #00   ;27C
  #00   ;27D
  #00   ;27E
  #00   ;27F
  #00   ;280
  #00   ;281
  #00   ;282
  #00   ;283
  #00   ;284
  #00   ;285
  #00   ;286
  #80   ;287
  #00   ;288
  #00   ;289
  #00   ;28A
  #00   ;28B
  #00   ;28C
  #00   ;28D
  #00   ;28E
  #10   ;28F
  #00   ;290
  #00   ;291
  #08   ;292
  #00   ;293
  #00   ;294
  #40   ;295
  #08   ;296
  #00   ;297
  #80   ;298
  #40   ;299
  #40   ;29A
  #00   ;29B
  #00   ;29C
  #15   ;29D
  #15   ;29E
  #15   ;29F
  #15   ;2A0
  #13   ;2A1
  #13   ;2A2
  #13   ;2A3
  #13   ;2A4
  #17   ;2A5
  #17   ;2A6
  #17   ;2A7
  #17   ;2A8
  #16   ;2A9
  #16   ;2AA
  #16   ;2AB
  #16   ;2AC
  #18   ;2AD
  #18   ;2AE
  #18   ;2AF
  #18   ;2B0
  #26   ;2B1
  #26   ;2B2
  #26   ;2B3
  #26   ;2B4
  #25   ;2B5
  #25   ;2B6
  #25   ;2B7
  #25   ;2B8
  #00   ;2B9
  #00   ;2BA
  #00   ;2BB
  #00   ;2BC
  #25   ;2BD
  #25   ;2BE
  #00   ;2BF
  #00   ;2C0
  #46   ;2C1
  #00   ;2C2
  #16   ;2C3
  #00   ;2C4
  #16   ;2C5
  #16   ;2C6
  #00   ;2C7
  #00   ;2C8
  #C2   ;2C9
  #3E   ;2CA
  #6F   ;2CB
  #5E   ;2CC
  #C6   ;2CD
  #5F   ;2CE
  #18   ;2CF
  #D4   ;2D0
  #25   ;2D1
  #D0   ;2D2
  #D0   ;2D3
  #D0   ;2D4
  #18   ;2D5
  #2B   ;2D6
  #13   ;2D7
  #00   ;2D8
  #00   ;2D9
  #00   ;2DA
  #00   ;2DB
  #00   ;2DC
  #BB   ;2DD
  #BC   ;2DE
  #BD   ;2DF
  #00   ;2E0
  #00   ;2E1
  #00   ;2E2
  #00   ;2E3
  #00   ;2E4
  #00   ;2E5
  #00   ;2E6
  #00   ;2E7
  #00   ;2E8
  #00   ;2E9
  #00   ;2EA
  #00   ;2EB
  #00   ;2EC
  #00   ;2ED
  #00   ;2EE
  #00   ;2EF
  #00   ;2F0
  #00   ;2F1
  #00   ;2F2
  #BE   ;2F3
  #00   ;2F4
  #F3   ;2F5
  #00   ;2F6
  #00   ;2F7
  #25   ;2F8
  #25   ;2F9
  #13   ;2FA
  #18   ;2FB
  #25   ;2FC
  #15   ;2FD
  #D9   ;2FE
  #DB   ;2FF
  #DF   ;300
  #E0   ;301
  #D6   ;302
  #D7   ;303
  #00   ;304
  #F8   ;305
  #ED   ;306
  #D0   ;307
  #D0   ;308
  #00   ;309
  #DC   ;30A
  #00   ;30B
  #00   ;30C
  #00   ;30D
  #25   ;30E
  #00   ;30F
  #00   ;310
  #00   ;311
  #00   ;312
  #00   ;313
  #B3   ;314
  #B3   ;315
  #B5   ;316
  #B8   ;317
  #00   ;318
  #00   ;319
  #00   ;31A
  #00   ;31B
  #00   ;31C
  #1E   ;31D
  #23   ;31E
  #00   ;31F
  #F0   ;320
  #00   ;321
  #E8   ;322
  #00   ;323
  #22   ;324
  #28   ;325
  #29   ;326
  #F3   ;327
  #27   ;328
  #2B   ;329
  #F2   ;32A
  #00   ;32B
  #F4   ;32C
  #35   ;32D
  #00   ;32E
  #F5   ;32F
  #31   ;330
  #33   ;331
  #00   ;332
  #00   ;333
  #ED   ;334
  #38   ;335
  #3B   ;336
  #3C   ;337
  #00   ;338
  #E9   ;339
  #3E   ;33A
  #F6   ;33B
  #3D   ;33C
  #44   ;33D
  #00   ;33E
  #F7   ;33F
  #41   ;340
  #42   ;341
  #EA   ;342
  #AF   ;343
  #CD   ;344
  #4B   ;345
  #00   ;346
  #4E   ;347
  #44   ;348
  #EA   ;349
  #49   ;34A
  #AF   ;34B
  #CE   ;34C
  #5E   ;34D
  #63   ;34E
  #EE   ;34F
  #5D   ;350
  #61   ;351
  #5F   ;352
  #5C   ;353
  #62   ;354
  #00   ;355
  #00   ;356
  #00   ;357
  #00   ;358
  #58   ;359
  #57   ;35A
  #56   ;35B
  #5B   ;35C
  #6F   ;35D
  #6C   ;35E
  #74   ;35F
  #73   ;360
  #71   ;361
  #72   ;362
  #00   ;363
  #6F   ;364
  #66   ;365
  #65   ;366
  #00   ;367
  #6B   ;368
  #EC   ;369
  #00   ;36A
  #6A   ;36B
  #00   ;36C
  #00   ;36D
  #FA   ;36E
  #00   ;36F
  #B1   ;370
  #00   ;371
  #FA   ;372
  #00   ;373
  #B5   ;374
  #00   ;375
  #FA   ;376
  #15   ;377
  #19   ;378
  #00   ;379
  #ED   ;37A
  #00   ;37B
  #00   ;37C
  #13   ;37D
  #FA   ;37E
  #A9   ;37F
  #18   ;380
  #13   ;381
  #FA   ;382
  #A9   ;383
  #15   ;384
  #13   ;385
  #FA   ;386
  #39   ;387
  #B8   ;388
  #13   ;389
  #A7   ;38A
  #FA   ;38B
  #19   ;38C
  #19   ;38D
  #FA   ;38E
  #FB   ;38F
  #98   ;390
  #19   ;391
  #FA   ;392
  #FB   ;393
  #B6   ;394
  #19   ;395
  #FA   ;396
  #AD   ;397
  #13   ;398
  #19   ;399
  #16   ;39A
  #FA   ;39B
  #17   ;39C
  #25   ;39D
  #A1   ;39E
  #FA   ;39F
  #B1   ;3A0
  #25   ;3A1
  #A1   ;3A2
  #FA   ;3A3
  #14   ;3A4
  #25   ;3A5
  #A1   ;3A6
  #F9   ;3A7
  #B9   ;3A8
  #25   ;3A9
  #F8   ;3AA
  #FA   ;3AB
  #3E   ;3AC
  #FA   ;3AD
  #A2   ;3AE
  #AB   ;3AF
  #B2   ;3B0
  #FA   ;3B1
  #A2   ;3B2
  #AB   ;3B3
  #AA   ;3B4
  #FA   ;3B5
  #A2   ;3B6
  #00   ;3B7
  #F9   ;3B8
  #FA   ;3B9
  #18   ;3BA
  #B4   ;3BB
  #21   ;3BC
  #26   ;3BD
  #A4   ;3BE
  #F8   ;3BF
  #FC   ;3C0
  #26   ;3C1
  #A4   ;3C2
  #F8   ;3C3
  #26   ;3C4
  #26   ;3C5
  #A4   ;3C6
  #F9   ;3C7
  #F9   ;3C8
  #26   ;3C9
  #A6   ;3CA
  #FC   ;3CB
  #A6   ;3CC
  #25   ;3CD
  #A3   ;3CE
  #25   ;3CF
  #AE   ;3D0
  #25   ;3D1
  #A3   ;3D2
  #25   ;3D3
  #A6   ;3D4
  #25   ;3D5
  #A3   ;3D6
  #AE   ;3D7
  #AE   ;3D8
  #25   ;3D9
  #25   ;3DA
  #FA   ;3DB
  #AE   ;3DC
  #00   ;3DD
  #00   ;3DE
  #00   ;3DF
  #00   ;3E0
  #00   ;3E1
  #00   ;3E2
  #00   ;3E3
  #00   ;3E4
  #00   ;3E5
  #00   ;3E6
  #00   ;3E7
  #00   ;3E8
  #00   ;3E9
  #00   ;3EA
  #00   ;3EB
  #00   ;3EC
  #A3   ;3ED
  #25   ;3EE
  #F9   ;3EF
  #A3   ;3F0
  #25   ;3F1
  #19   ;3F2
  #25   ;3F3
  #25   ;3F4
  #00   ;3F5
  #00   ;3F6
  #00   ;3F7
  #00   ;3F8
  #00   ;3F9
  #00   ;3FA
  #00   ;3FB
  #00   ;3FC
  #28   ;3FD
  #27   ;3FE
  #29   ;3FF
  #46   ;400
  #00   ;401
  #00   ;402
  #00   ;403
  #00   ;404
  #A9   ;405
  #A9   ;406
  #A9   ;407
  #A9   ;408
  #73   ;409
  #71   ;40A
  #EC   ;40B
  #46   ;40C
  #A9   ;40D
  #A9   ;40E
  #A9   ;40F
  #A9   ;410
  #A9   ;411
  #00   ;412
  #00   ;413
  #00   ;414
  #00   ;415
  #00   ;416
  #00   ;417
  #00   ;418
  #00   ;419
  #00   ;41A
  #00   ;41B
  #00   ;41C
  #C2   ;41D
  #00   ;41E
  #00   ;41F
  #00   ;420
  #3E   ;421
  #00   ;422
  #00   ;423
  #00   ;424
  #D3   ;425
  #00   ;426
  #00   ;427
  #00   ;428
  #5E   ;429
  #00   ;42A
  #00   ;42B
  #00   ;42C
  #C6   ;42D
  #C6   ;42E
  #ED   ;42F
  #C6   ;430
  #5F   ;431
  #5F   ;432
  #00   ;433
  #00   ;434
  #ED   ;435
  #00   ;436
  #00   ;437
  #00   ;438
  #D4   ;439
  #D4   ;43A
  #D4   ;43B
  #00   ;43C
  #00   ;43D
  #00   ;43E
  #00   ;43F
  #00   ;440
  #D0   ;441
  #D0   ;442
  #00   ;443
  #00   ;444
  #D0   ;445
  #13   ;446
  #00   ;447
  #00   ;448
  #D0   ;449
  #D0   ;44A
  #D0   ;44B
  #00   ;44C
  #18   ;44D
  #18   ;44E
  #00   ;44F
  #00   ;450
  #2B   ;451
  #2B   ;452
  #00   ;453
  #00   ;454
  #13   ;455
  #13   ;456
  #00   ;457
  #00   ;458
  #00   ;459
  #00   ;45A
  #00   ;45B
  #00   ;45C
  #00   ;45D
  #00   ;45E
  #00   ;45F
  #00   ;460
  #00   ;461
  #00   ;462
  #00   ;463
  #00   ;464
  #00   ;465
  #00   ;466
  #00   ;467
  #00   ;468
  #00   ;469
  #00   ;46A
  #00   ;46B
  #00   ;46C
  #FE   ;46D
  #FE   ;46E
  #DB   ;46F
]
---------------------------------------------

; Bank-$1D $FF30-$FFEC (189 B): kana text block of stat and status names (vitality/skill/speed/intellect/spirit/charm, cannot move!, escaped!!, death, petrification, faint, marionette, temptation, panic, blind, curse, paralysis, sleep, transform, poison, meditation); 138 of 189 bytes non-$FF, delimited by $FF. Table graph reaches $CB7A ($FF8D+6*$13:BC), $D1C7 ($FF33) and $A114 ($FF39+$13:CB); dead sites are $C987, $CBE9, $A5D0 and $AEBA; six-byte copies go through $13:B4. $9E66 and #$F5FF, $8319 and #$FF32 and $C8F1 and #$FDED are immediate masks, not readers. Codec/table not registered.
; rs1-baserom region `event_tail_status_text` (text, partial): 0x0EFF30..0x0EFFED.

event_tail_status_text [
  #C8   ;00
  #FF   ;01
  #FF   ;02
  #C3   ;03
  #E3   ;04
  #CE   ;05
  #EA   ;06
  #C1   ;07
  #E4   ;08
  #B5   ;09
  #B7   ;0A
  #B1   ;0B
  #BB   ;0C
  #91   ;0D
  #FF   ;0E
  #99   ;0F
  #8B   ;10
  #B1   ;11
  #BB   ;12
  #91   ;13
  #FF   ;14
  #FE   ;15
  #90   ;16
  #AF   ;17
  #8C   ;18
  #94   ;19
  #FF   ;1A
  #FE   ;1B
  #96   ;1C
  #5D   ;1D
  #AD   ;1E
  #94   ;1F
  #FF   ;20
  #FE   ;21
  #9A   ;22
  #B1   ;23
  #BB   ;24
  #91   ;25
  #FF   ;26
  #FE   ;27
  #97   ;28
  #8B   ;29
  #95   ;2A
  #B7   ;2B
  #FF   ;2C
  #FE   ;2D
  #FE   ;2E
  #8A   ;2F
  #8B   ;30
  #FF   ;31
  #FF   ;32
  #FE   ;33
  #A9   ;34
  #B1   ;35
  #BB   ;36
  #91   ;37
  #FF   ;38
  #8C   ;39
  #52   ;3A
  #92   ;3B
  #9E   ;3C
  #8B   ;3D
  #F8   ;3E
  #FE   ;3F
  #9F   ;40
  #51   ;41
  #99   ;42
  #F8   ;43
  #F8   ;44
  #FF   ;45
  #FF   ;46
  #FF   ;47
  #FF   ;48
  #FF   ;49
  #FF   ;4A
  #FF   ;4B
  #FF   ;4C
  #FF   ;4D
  #FF   ;4E
  #FF   ;4F
  #FF   ;50
  #FF   ;51
  #FF   ;52
  #FF   ;53
  #FF   ;54
  #FF   ;55
  #FF   ;56
  #FF   ;57
  #FF   ;58
  #FF   ;59
  #FF   ;5A
  #FF   ;5B
  #FF   ;5C
  #FE   ;5D
  #FE   ;5E
  #95   ;5F
  #61   ;60
  #8C   ;61
  #FF   ;62
  #FE   ;63
  #FE   ;64
  #97   ;65
  #90   ;66
  #8F   ;67
  #FF   ;68
  #FE   ;69
  #FE   ;6A
  #90   ;6B
  #56   ;6C
  #9B   ;6D
  #FF   ;6E
  #DA   ;6F
  #E3   ;70
  #C0   ;71
  #D3   ;72
  #EE   ;73
  #CF   ;74
  #FE   ;75
  #9F   ;76
  #51   ;77
  #99   ;78
  #F8   ;79
  #F8   ;7A
  #FE   ;7B
  #A4   ;7C
  #BB   ;7D
  #8C   ;7E
  #8B   ;7F
  #FF   ;80
  #FE   ;81
  #AE   ;82
  #8C   ;83
  #B5   ;84
  #91   ;85
  #FF   ;86
  #FE   ;87
  #7B   ;88
  #D1   ;89
  #EE   ;8A
  #C3   ;8B
  #FF   ;8C
  #FE   ;8D
  #AB   ;8E
  #9B   ;8F
  #5F   ;90
  #95   ;91
  #FF   ;92
  #FE   ;93
  #FE   ;94
  #A2   ;95
  #B4   ;96
  #8B   ;97
  #FF   ;98
  #FE   ;99
  #FE   ;9A
  #DA   ;9B
  #D6   ;9C
  #FF   ;9D
  #FF   ;9E
  #FE   ;9F
  #FE   ;A0
  #A1   ;A1
  #AA   ;A2
  #B1   ;A3
  #FF   ;A4
  #FE   ;A5
  #A6   ;A6
  #B7   ;A7
  #95   ;A8
  #B7   ;A9
  #FF   ;AA
  #FE   ;AB
  #FE   ;AC
  #5C   ;AD
  #91   ;AE
  #FF   ;AF
  #FF   ;B0
  #FE   ;B1
  #AB   ;B2
  #8B   ;B3
  #98   ;B4
  #8C   ;B5
  #FF   ;B6
  #FE   ;B7
  #A8   ;B8
  #61   ;B9
  #B4   ;BA
  #95   ;BB
  #FF   ;BC
]
---------------------------------------------

; Bank-$1D $FFED-$FFFF: 19 zero bytes closing the bank; $BE94 and $D87C store the immediate #$FFFF, not region readers.
; rs1-baserom region `event_tail_zero_ffed` (padding, mapped): 0x0EFFED..0x0F0000.

event_tail_zero_ffed [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
]