; Module (Phase 9, scripts/import/code-modules.mjs): display-object opcode handlers: actor animation, BG1 scroll.
---------------------------------------------

?BANK 02

?INCLUDE 'bank02_tail'
?INCLUDE 'bank09_head'
?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_ops'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_object_sprites'
?INCLUDE 'engine_core'
?INCLUDE 'tile_rows'
?INCLUDE 'tilemap_transfer'

!party_record0_name_lo          0000
!L_script_pageSel               001300
!party_record0_state_gate       0014
!L_INIDISP                      002100
!L_CGADSUB                      002131
!L_COLDATA                      002132

---------------------------------------------

Bank02_DisplayObject_ActorAnimA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_0122C7
    JSR $&Bank02_FarCall_CA1F
    LDX $06
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_0122C7:
    JSR $&Bank02_FarCall_C9F8
    LDX $06
    DEC $0002, X
    BEQ loc_0122DA
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_0122E8

  loc_0122DA:
    JSR $&Bank02_FarCall_CA40
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0122E8:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorAnimB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_01230C
    JSR $&Bank02_FarCall_CA8E
    LDX $06
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_01230C:
    JSR $&Bank02_FarCall_CA67
    LDX $06
    DEC $0002, X
    BEQ loc_01231F
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_01232D

  loc_01231F:
    JSR $&Bank02_FarCall_CAAF
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_01232D:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_LazyCounterInit {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_01234D
    LDY #$0001
    LDA [$08], Y
    LDX $06
    STA $0002, X

  loc_01234D:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Bank-9 Y scroll +arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollYAdd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C85F
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Bank-9 X scroll -arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollXSub {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C8CE
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Bank-9 Y scroll -arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollYSub {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C884
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Bank-9 X scroll +arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollXAdd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C8A9
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Gated Y scroll +arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollYAddGated {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C8F3
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Gated X scroll -arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollXSubGated {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C989
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Gated Y scroll -arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollYSubGated {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C925
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Gated X scroll +arg (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_BG1ScrollXAddGated {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_C957
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Timed alternation AA63/AA68 (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_TimedAlternateGatedYScroll {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX $06
    LDA $0002, X
    BNE loc_01244A

  loc_01244A:
    ASL 
    BEQ loc_012454
    BCC loc_012454
    JSR $&Bank02_FarCall_C8F3
    BRA loc_012457

  loc_012454:
    JSR $&Bank02_FarCall_C925

  loc_012457:
    LDX $06
    DEC $0002, X
    BEQ loc_012468
    LDA #$0001
    STA $0003, X
    LDX $08
    BRA loc_012473

  loc_012468:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_012473:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Timed alternation AA4F/AA54 (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_TimedAlternateYScroll {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX $06
    LDA $0002, X
    BNE loc_01248D
    LDA #$0002
    STA $0002, X

  loc_01248D:
    ASL 
    CMP #$0002
    BEQ loc_01249D
    BCC loc_01249D
    LDA #$0004
    JSR $&Bank02_FarCall_C85F
    BRA loc_0124A3

  loc_01249D:
    LDA #$0004
    JSR $&Bank02_FarCall_C884

  loc_0124A3:
    LDX $06
    DEC $0002, X
    BEQ loc_0124B4
    LDA #$0001
    STA $0003, X
    LDX $08
    BRA loc_0124BF

  loc_0124B4:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_0124BF:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Tile-record dispatch + upload (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_Bank09TwoWordCall {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    TAX 
    INY 
    INY 
    LDA [$08], Y
    JSR $&Bank02_FarCall_C6C6
    JSR $&Bank02_FarCall_C736
    LDA $08
    CLC 
    ADC #$0004
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_FadeOut {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_012502
    LDA #$81
    STA $L_CGADSUB
    LDA $0002, X

  loc_012502:
    INC 
    STA $0002, X
    ORA #$E0
    STA $&engine_core.Bank00_Init_813E+48
    LDA #$02
    STA $0003, X
    LDA $0002, X
    CMP #$1F
    BNE loc_012526
    STZ $0002, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    STA $08
    SEP #$20

  loc_012526:
    LDX $08
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_FadeIn {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_012543
    LDA #$1F
    STA $0002, X

  loc_012543:
    ORA #$E0
    STA $&engine_core.Bank00_Init_813E+48
    LDA #$02
    STA $0003, X
    LDA $0002, X
    DEC 
    STA $0002, X
    BNE loc_012568
    LDA #$43
    STA $L_CGADSUB
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    STA $08
    SEP #$20

  loc_012568:
    LDX $08
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Tile-row upload on $819A (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_TileRowUpload_819A {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_CAD6
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Tile-row upload on $819C (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_TileRowUpload_819C {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0001
    LDA [$08], Y
    JSR $&Bank02_FarCall_CAF4
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_VramTilemapUpload {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0002
    LDA [$08], Y
    XBA 
    DEY 
    LDA [$08], Y
    JSR $&display_object_sprites.FUN_00f24b
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorHide {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY $06
    LDX $0012, Y
    JSR $&display_object_sprites.FUN_00f48a
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorRelease {
    PHD 
    PHP 
    REP #$20
    PHB 
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDX $09
    JSR $&display_object_spawn.Bank02_DisplayObject_SetNodeXYFromAux
    LDX $09
    JSR $&display_object_ops.Bank02_DisplayObject_StoreNodeXYToDescriptor
    LDY $09
    LDX $0012, Y
    LDA #$0E
    JSR $&display_object_sprites.FUN_00f4af
    REP #$20
    LDA $0B
    CLC 
    ADC #$0001
    TAX 
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorLoadB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0002
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    PLX 
    JSR $&display_object_sprites.FUN_00f1e2
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorLoadA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0002
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    PLX 
    JSR $&display_object_sprites.FUN_00f1ae
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorClearAndLoad {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    JSR $&display_object_sprites.code_0172E9
    LDY #$0002
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    PLX 
    JSR $&display_object_sprites.FUN_00f1ae
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorCopy {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0002
    LDA [$08], Y
    DEY 
    XBA 
    LDA [$08], Y
    XBA 
    LDY $06
    LDX $0012, Y
    JSR $&bank02_tail.FUN_00fd20
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DescriptorRefresh {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0001
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    LDY $06
    LDX $0012, Y
    JSR $&display_object_sprites.FUN_00f4af
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorCallF510 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    JSR $&display_object_sprites.FUN_00f510
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_01272E
    XBA 
    ORA #$11
    XBA 

  loc_01272E:
    PLY 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f53f
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_012775
    XBA 
    ORA #$11
    XBA 

  loc_012775:
    PLY 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f5a7
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitD {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_0127BC
    XBA 
    ORA #$11
    XBA 

  loc_0127BC:
    PLY 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f60e
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_012803
    XBA 
    ORA #$11
    XBA 

  loc_012803:
    PLY 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f665
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitACentered {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_01284A
    XBA 
    ORA #$11
    XBA 

  loc_01284A:
    PLY 
    LDX $06
    CLC 
    ADC $0009, X
    LSR 
    DEY 
    CLC 
    ADC [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f53f
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitBCentered {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_012899
    XBA 
    ORA #$11
    XBA 

  loc_012899:
    PLY 
    LDX $06
    CLC 
    ADC $0009, X
    LSR 
    DEY 
    CLC 
    ADC [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f60e
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitAMirrored {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_0128E8
    XBA 
    ORA #$11
    XBA 

  loc_0128E8:
    PLY 
    LDX $06
    CLC 
    ADC $0009, X
    LSR 
    DEY 
    SEC 
    SBC [$08], Y
    EOR #$FF
    INC 
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f53f
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitBMirrored {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_01293A
    XBA 
    ORA #$11
    XBA 

  loc_01293A:
    PLY 
    LDX $06
    CLC 
    ADC $0009, X
    LSR 
    DEY 
    SEC 
    SBC [$08], Y
    EOR #$FF
    INC 
    PHA 
    DEY 
    LDA [$08], Y
    PHA 
    DEY 
    LDA [$08], Y
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f60e
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TimedEffectA6 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_012989
    LDA #$06
    JSR $&bank02_tail.FUN_00ff37
    LDX $06
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_012989:
    LDA #$06
    JSR $&bank02_tail.FUN_00ff0e
    LDX $06
    DEC $0002, X
    BEQ loc_01299E
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_0129AE

  loc_01299E:
    LDA #$06
    JSR $&bank02_tail.FUN_00ff5b
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0129AE:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TimedEffectA7 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDX $06
    LDA $0002, X
    BNE loc_0129D4
    LDA #$07
    JSR $&bank02_tail.FUN_00ff37
    LDX $06
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_0129D4:
    LDA #$07
    JSR $&bank02_tail.FUN_00ff0e
    LDX $06
    DEC $0002, X
    BEQ loc_0129E9
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_0129F9

  loc_0129E9:
    LDA #$07
    JSR $&bank02_tail.FUN_00ff5b
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0129F9:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CommitDisplayShadows {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA $&engine_core.Bank00_Init_813E+46
    CMP $&engine_core.Bank00_Init_813E+47
    BEQ loc_012A1E
    STA $&engine_core.Bank00_Init_813E+47
    STA $L_INIDISP

  loc_012A1E:
    LDA $&engine_core.Bank00_Init_813E+48
    CMP $&engine_core.Bank00_Init_813E+49
    BEQ loc_012A2D
    STA $&engine_core.Bank00_Init_813E+49
    STA $L_COLDATA

  loc_012A2D:
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Indexed stub. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank02_FarCall_C000 {
    JSL $@bank09_head.Bank09_Thunk_C000
    RTS 
}

Bank02_FarCall_C6C6 {
    JSL $@tile_rows.Bank09_Thunk_C6C6
    RTS 
}

Bank02_FarCall_C736 {
    JSL $@tile_rows.Bank09_Thunk_C736
    RTS 
}

Bank02_FarCall_C77D {
    JSL $@tile_rows.Bank09_Thunk_C77D
    RTS 
}

Bank02_FarCall_C7C4 {
    JSL $@tile_rows.Bank09_Thunk_C7C4
    RTS 
}

Bank02_FarCall_C7E2 {
    JSL $@tile_rows.Bank09_Thunk_C7E2
    RTS 
}

Bank02_FarCall_C85F {
    JSL $@tile_rows.Bank09_Thunk_C85F
    RTS 
}

Bank02_FarCall_C884 {
    JSL $@tile_rows.Bank09_Thunk_C884
    RTS 
}

Bank02_FarCall_C8A9 {
    JSL $@tile_rows.Bank09_Thunk_C8A9
    RTS 
}

Bank02_FarCall_C8CE {
    JSL $@tile_rows.Bank09_Thunk_C8CE
    RTS 
}

Bank02_FarCall_C8F3 {
    JSL $@tile_rows.Bank09_Thunk_C8F3
    RTS 
}

Bank02_FarCall_C925 {
    JSL $@tile_rows.Bank09_Thunk_C925
    RTS 
}

Bank02_FarCall_C957 {
    JSL $@tile_rows.Bank09_Thunk_C957
    RTS 
}

Bank02_FarCall_C989 {
    JSL $@tile_rows.Bank09_Thunk_C989
    RTS 
}

Bank02_FarCall_C9BB {
    JSL $@tile_rows.Bank09_Thunk_C9BB
    RTS 
}

Bank02_FarCall_C9F8 {
    JSL $@tile_rows.Bank09_Thunk_C9F8
    RTS 
}

Bank02_FarCall_CA1F {
    JSL $@tile_rows.Bank09_Thunk_CA1F
    RTS 
}

Bank02_FarCall_CA40 {
    JSL $@tile_rows.Bank09_Thunk_CA40
    RTS 
}

Bank02_FarCall_CA67 {
    JSL $@tile_rows.Bank09_Thunk_CA67
    RTS 
}

Bank02_FarCall_CA8E {
    JSL $@tile_rows.Bank09_Thunk_CA8E
    RTS 
}

Bank02_FarCall_CAAF {
    JSL $@tile_rows.Bank09_Thunk_CAAF
    RTS 
}

Bank02_FarCall_CAD6 {
    JSL $@tile_rows.Bank09_Thunk_CAD6
    RTS 
}

Bank02_FarCall_CAF4 {
    JSL $@tile_rows.Bank09_Thunk_CAF4
    RTS 
}

Bank02_FarCall_CB14 {
    JSL $@tile_rows.Bank09_Thunk_CB14
    RTS 
}
---------------------------------------------

binary_012AA9 {
    JSL $@tile_rows.Bank09_Thunk_CB4E
    RTS 
}
---------------------------------------------

Bank02_FarCall_CD9E {
    JSL $@tilemap_transfer.Bank09_Thunk_CD9E
    RTS 
}

Bank02_FarCall_CE8E {
    JSL $@tilemap_transfer.Bank09_Thunk_CE8E
    RTS 
}

Bank02_FarCall_CEC1 {
    JSL $@tilemap_transfer.Bank09_Thunk_CEC1
    RTS 
}

Bank02_FarCall_CFC1 {
    JSL $@tilemap_transfer.Bank09_Thunk_CFC1
    RTS 
}

code_012AC2 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    LDA #$00
    STA $0015F3
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_FarCall_CFE7 {
    JSL $@tilemap_transfer.Bank09_Thunk_CFE7
    RTS 
}
---------------------------------------------

binary_012AE4 {
    JSL $@tilemap_transfer.Bank09_Thunk_D02D
    RTS 
}
---------------------------------------------

Bank02_FarCall_D056 {
    JSL $@tilemap_transfer.Bank09_Thunk_D056
    RTS 
}
---------------------------------------------

binary_012AEE {
    JSL $@tilemap_transfer.Bank09_Thunk_D09A
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

Bank02_FarCall_D0B8 {
    JSL $@tilemap_transfer.Bank09_Thunk_D0B8
    RTS 
}

Bank02_FarCall_D1D5 {
    JSL $@tilemap_transfer.Bank09_Thunk_D1D5
    RTS 
}

Bank02_FarCall_D351 {
    JSL $@tilemap_transfer.Bank09_Thunk_D351
    RTS 
}

FUN_00ab02 {
    JSL $@tilemap_transfer.Bank09_Thunk_D3E5
    RTS 
}

code_012B07 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    JSR $&display_object_engine.code_013C1C
    LDA $L_script_pageSel
    AND #$0007
    ASL 
    CLC 
    ADC #$81D2
    TAY 
    LDX $0000, Y
    BEQ loc_012B52
    LDA $0001, X
    BIT #$0008
    BNE loc_012B52
    LDA #$0100
    JSR $&display_object_engine.FUN_00c547
    SEP #$20
    LDA $L_script_pageSel
    INC 
    STA $802C
    DEC 
    REP #$20
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_engine.code_013D02

  loc_012B52:
    JSR $&display_object_engine.code_013C51
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_012B59 [
  #00   ;00
  #01   ;01
  #02   ;02
  #01   ;03
  #00   ;04
  #FF   ;05
  #FE   ;06
  #FF   ;07
  #0B   ;08
  #08   ;09
  #C2   ;0A
  #20   ;0B
  #48   ;0C
  #3B   ;0D
  #1A   ;0E
  #5B   ;0F
  #68   ;10
  #8B   ;11
  #E2   ;12
  #20   ;13
  #85   ;14
  #01   ;15
  #BD   ;16
  #02   ;17
  #00   ;18
  #9B   ;19
  #C2   ;1A
  #20   ;1B
  #29   ;1C
  #0F   ;1D
  #00   ;1E
  #AA   ;1F
  #DA   ;20
  #E2   ;21
  #20   ;22
  #BF   ;23
  #59   ;24
  #AB   ;25
  #02   ;26
  #18   ;27
  #79   ;28
  #04   ;29
  #00   ;2A
  #99   ;2B
  #04   ;2C
  #00   ;2D
  #5A   ;2E
  #BB   ;2F
  #A5   ;30
  #01   ;31
  #20   ;32
  #4C   ;33
  #C5   ;34
  #7A   ;35
  #FA   ;36
  #BF   ;37
  #59   ;38
  #AB   ;39
  #02   ;3A
  #38   ;3B
  #F9   ;3C
  #04   ;3D
  #00   ;3E
  #49   ;3F
  #FF   ;40
  #1A   ;41
  #99   ;42
  #04   ;43
  #00   ;44
  #B9   ;45
  #02   ;46
  #00   ;47
  #1A   ;48
  #C9   ;49
  #08   ;4A
  #D0   ;4B
  #02   ;4C
  #A9   ;4D
  #00   ;4E
  #99   ;4F
  #02   ;50
  #00   ;51
  #83   ;52
  #01   ;53
  #68   ;54
  #28   ;55
  #2B   ;56
  #60   ;57
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD".

code_012BB1 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA $&engine_core.code_0001CB+17
    INC 
    STA $&engine_core.code_0001CB+17
    BIT #$01
    BNE loc_012BFD
    LSR 
    AND #$07
    CMP #$06
    BCS loc_012BFD
    INC 
    CMP $&engine_core.code_00002A+2
    BEQ loc_012BFD
    DEC 
    ASL 
    REP #$20
    AND #$00FF
    CLC 
    ADC #$81D2
    TAX 
    SEP #$20
    LDY $party_record0_name_lo, X
    BEQ loc_012BFD
    LDA $0001, Y
    BIT #$08
    BNE loc_012BFD
    LDA $party_record0_state_gate, Y
    BEQ loc_012BFD
    CMP #$83
    BCC loc_012BFD
    TYX 
    LDA #$40
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_012BFD:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012C04 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA $8020
    CMP #$01
    BNE loc_012C5A
    JSR $&code_012BB1
    LDA $802C
    BEQ loc_012C52
    DEC 
    REP #$20
    AND #$000F
    ASL 
    CLC 
    ADC #$81D2
    TAY 
    SEP #$20
    LDX $0000, Y
    LDA $0001, X
    BIT #$08
    BNE loc_012C5A
    JSR $&display_object_engine.code_0144A1
    CMP #$00
    BNE loc_012C52
    LDA #$10
    STA $0003, X
    LDA #$02
    JSR $&display_object_engine.code_01441B
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_012C52:
    LDA $8028
    BNE loc_012C5A
    JSR $&display_object_engine.Bank02_FarCall_DC15

  loc_012C5A:
    PLB 
    PLP 
    PLD 
    RTS 
}

code_012C5E {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    JSR $&display_object_engine.code_013C1C
    LDA $802C
    BEQ loc_012C9C
    DEC 
    REP #$20
    AND #$000F
    ASL 
    CLC 
    ADC #$81D2
    TAY 
    SEP #$20
    LDX $0000, Y
    LDA $0001, X
    BIT #$08
    BNE loc_012C9C
    LDA #$01
    JSR $&display_object_engine.code_01441B
    JSR $&display_object_engine.Bank02_FarCall_E7A9
    STZ $802C

  loc_012C9C:
    JSR $&display_object_engine.code_013C51
    PLB 
    PLP 
    PLD 
    RTS 
}