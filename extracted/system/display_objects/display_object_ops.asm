; Module (Phase 9, scripts/import/code-modules.mjs): display-object opcode handlers: call frames, node stack, position records.
---------------------------------------------

?BANK 02

?INCLUDE 'audio_service'
?INCLUDE 'bank02_tail'
?INCLUDE 'display_object_actor_ops'
?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_object_sprites'
?INCLUDE 'engine_core'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_status_flags     000C
!party_record0_state_gate       0014
!party_record0_dexterity        0018
!party_record0_intelligence     001A
!party_record0_willpower        001B
!party_record0_compassion       001C
!party_record0_charisma         001D
!party_record0_stats_mirror_lo  001E
!L_TS                           00212D
!L_WRMPYA                       004202
!L_RDMPYL                       004216

---------------------------------------------

Bank02_DisplayObject_StoreNodeXYToDescriptor {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $0012, X
    LDA $party_record0_name_hi, X
    STA $party_record0_name_hi, Y
    LDA $0006, X
    STA $0006, Y
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushCallFrameAndSwitch {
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
    PHA 
    PHY 
    PHX 
    LDA $party_record0_charisma, X
    CLC 
    ADC #$03
    STA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    CLC 
    ADC $01, S
    TAY 
    LDA $party_record0_character_id, X
    STA $party_record0_willpower, Y
    LDA $03, S
    STA $party_record0_character_id, X
    SEP #$20
    LDA $party_record0_status_flags, X
    STA $party_record0_charisma, Y
    LDA $05, S
    STA $party_record0_status_flags, X
    PLX 
    PLX 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopCallFrameAndReturn {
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
    CLC 
    ADC #$03
    PHA 
    PHX 
    LDA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    CLC 
    ADC $01, S
    TAY 
    LDA $party_record0_willpower, Y
    STA $party_record0_character_id, X
    SEP #$20
    LDA $party_record0_charisma, Y
    STA $party_record0_status_flags, X
    LDA $party_record0_charisma, X
    SEC 
    SBC $03, S
    STA $party_record0_charisma, X
    LDY $party_record0_character_id, X
    TYX 
    PLY 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ReadNodeStackByte {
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
    STA $01
    STX $02
    LDA $party_record0_charisma, X
    SEC 
    SBC $01
    REP #$20
    AND #$00FF
    CLC 
    ADC $02
    TAY 
    LDA $party_record0_stats_mirror_lo, Y
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushPositionRecord {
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
    LDA $party_record0_charisma, X
    CLC 
    ADC #$04
    STA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    LDA $0006, X
    STA $party_record0_intelligence, Y
    LDA $party_record0_name_hi, X
    STA $party_record0_compassion, Y
    PLX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopPositionRecord {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDA $party_record0_charisma, X
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    LDA $party_record0_intelligence, Y
    STA $0006, X
    LDA $party_record0_compassion, Y
    STA $party_record0_name_hi, X
    SEP #$20
    LDA $party_record0_charisma, X
    SEC 
    SBC #$04
    STA $party_record0_charisma, X
    PLX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Nop1 {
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
    LDX $party_record0_character_id, Y
    INX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Nop2 {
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
    LDX $party_record0_character_id, Y
    INX 
    INX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ReturnDataPlus3 {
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
    LDX $party_record0_character_id, Y
    INX 
    INX 
    INX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ReturnDataPlus4 {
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
    LDX $party_record0_character_id, Y
    INX 
    INX 
    INX 
    INX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ReturnDataPlus5 {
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
    LDX $party_record0_character_id, Y
    INX 
    INX 
    INX 
    INX 
    INX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CallSelector {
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
    LDA $party_record0_charisma, X
    CLC 
    ADC #$02
    STA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    LDA #$0003
    CLC 
    ADC $08
    STA $party_record0_compassion, X
    LDY #$0001
    LDA [$08], Y
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ReturnFromSelector {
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
    LDA $party_record0_charisma, X
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    LDA $party_record0_compassion, X
    TAX 
    LDY $06
    SEP #$20
    LDA $party_record0_charisma, Y
    SEC 
    SBC #$02
    STA $party_record0_charisma, Y
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushNodePosition {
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
    JSR $&Bank02_DisplayObject_PushPositionRecord
    LDA #$0001
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopNodePosition {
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
    JSR $&Bank02_DisplayObject_PopPositionRecord
    LDA #$0001
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_RepeatStart {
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
    LDA $party_record0_charisma, Y
    CLC 
    ADC #$04
    STA $party_record0_charisma, Y
    REP #$20
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    LDY #$0001
    LDA [$08], Y
    STA $party_record0_compassion, X
    LDA $08
    CLC 
    ADC #$0003
    STA $party_record0_intelligence, X
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_RepeatEnd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $06
    LDA $party_record0_charisma, Y
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    DEC $party_record0_compassion, X
    BNE loc_010CFB
    SEP #$20
    LDA $party_record0_charisma, Y
    SEC 
    SBC #$04
    STA $party_record0_charisma, Y
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    BRA loc_010CFF

  loc_010CFB:
    LDA $party_record0_intelligence, X
    TAX 

  loc_010CFF:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushReturnAndContinue {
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
    LDA $party_record0_charisma, Y
    CLC 
    ADC #$02
    STA $party_record0_charisma, Y
    REP #$20
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    LDA $08
    CLC 
    ADC #$0001
    STA $party_record0_compassion, X
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_LoopToFrame1C {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $06
    LDA $party_record0_charisma, Y
    AND #$00FF
    CLC 
    ADC $06
    TAX 
    LDA $party_record0_compassion, X
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_WaitForChildren {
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
    INC $0003, X
    LDY $party_record0_character_id, X
    LDA $party_record0_state_gate, X
    BNE loc_010D6C
    DEC $0003, X
    CLC 
    TYA 
    ADC #$0001
    TAY 

  loc_010D6C:
    TYX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_WaitOnAB02 {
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
    INC $0003, X
    JSR $&display_object_actor_ops.FUN_00ab02
    LDY $08
    CMP #$00
    BNE loc_010D99
    LDX $06
    DEC $0003, X
    CLC 
    REP #$20
    TYA 
    ADC #$0001
    TAY 
    SEP #$20

  loc_010D99:
    TYX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TailJump {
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
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ClassGate {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    AND #$00FF
    CMP #$0002
    BEQ loc_010DD2
    LDY #$0001
    LDA [$08], Y
    TAX 
    BRA loc_010DD9

  loc_010DD2:
    LDA #$0003
    CLC 
    ADC $08
    TAX 

  loc_010DD9:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CallSubScript {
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
    PHA 
    LDY #$0003
    SEP #$20
    LDA [$08], Y
    PLY 
    LDX $06
    JSR $&Bank02_DisplayObject_PushCallFrameAndSwitch
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopCallFrame {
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
    LDX $06
    JSR $&Bank02_DisplayObject_PopCallFrameAndReturn
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SpawnChildAliasFE {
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
    JSR $&display_object_spawn.Bank02_DisplayObject_CopyNodeXYFromDescriptor
    LDY #$0001
    LDA [$08], Y
    PHA 
    LDX $06
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    JSR $&display_object_spawn.code_010698
    LDA #$0003
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_EndFreeNode {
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
    LDX #$0000
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ScaledBusyCounter {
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
    JSR $&display_object_engine.code_014B90
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $06
    STA $0003, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BusyArg {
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
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $06
    STA $0003, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Busy1 {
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
    LDA #$01
    STA $0003, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Busy2 {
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
    LDA #$02
    STA $0003, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ClearHideBit {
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
    LDA #$40
    STA $01
    LDA $party_record0_intelligence, X
    STA $02
    LDA $party_record0_willpower, X
    STA $03
    LDX $&engine_core.Bank00_Init_813E+42

  loc_010F1E:
    LDA $party_record0_name_hi, X
    CMP $02
    BNE loc_010F34
    LDA $0006, X
    CMP $03
    BNE loc_010F34
    LDA $0001, X
    AND #$F7
    STA $0001, X

  loc_010F34:
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010F1E
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ShowAllNodes {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    TCD 
    PLA 
    PHB 
    SEP #$20
    LDA #$40
    STA $01
    LDX $&engine_core.Bank00_Init_813E+42

  loc_010F5D:
    LDA $0001, X
    AND #$F7
    STA $0001, X
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010F5D
    REP #$20
    LDA $09
    CLC 
    ADC #$0001
    TAX 
    SEP #$20
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_HideUnlessSoleNode {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA #$40
    STA $01
    STZ $02
    LDX $&engine_core.Bank00_Init_813E+42

  loc_010F98:
    LDA $party_record0_name_lo, X
    BEQ loc_010FA6
    LDA $0001, X
    AND #$08
    BNE loc_010FA6
    INC $02

  loc_010FA6:
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010F98
    DEC $02
    BEQ loc_010FC2
    LDX $08
    LDA $0001, X
    ORA #$08
    STA $0001, X

  loc_010FC2:
    REP #$20
    LDA $0A
    CLC 
    ADC #$0001
    TAX 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ScrollCompare {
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
    LDX $party_record0_intelligence, Y
    PHX 
    LDX $0012, Y
    LDY #$0001
    LDA [$08], Y
    PLY 
    JSR $&bank02_tail.FUN_00fd75
    LDX $08
    INX 
    INX 
    LDY #$0001
    CMP [$08], Y
    BCS loc_011005
    LDX $06
    JSR $&Bank02_DisplayObject_ClearHideBit
    LDX #$0000

  loc_011005:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Spawn6Children {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    SEP #$20
    LDA #$06
    STA $01

  loc_01101C:
    LDA #$06
    SEC 
    SBC $01
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    PHX 
    JSR $&display_object_engine.Bank02_FarCall_E939
    PLY 
    CPX #$0000
    BEQ loc_011056
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA #$06
    SEC 
    SBC $01
    JSR $&display_object_spawn.code_010650
    LDY $0010, X
    BNE loc_011053
    JSR $&display_object_spawn.code_0104E2
    BRA loc_011056

  loc_011053:
    JSR $&display_object_spawn.code_010698

  loc_011056:
    DEC $01
    BNE loc_01101C
    REP #$20
    LDA #$0003
    CLC 
    ADC $0F
    TAX 
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Spawn6Or1Child {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    SEP #$20
    LDX $&engine_core.Bank00_Init_813E+44
    BNE loc_0110D6
    LDA #$06
    STA $01

  loc_011088:
    LDA #$06
    SEC 
    SBC $01
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    PHX 
    JSR $&display_object_engine.Bank02_FarCall_E939
    PLY 
    CPX #$0000
    BEQ loc_0110D0
    TYX 
    JSR $&bank02_tail.Bank02_FarCall_F53C
    REP #$20
    TXA 
    AND #$E000
    SEP #$20
    BNE loc_0110D0
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA #$06
    SEC 
    SBC $01
    JSR $&display_object_spawn.code_010650
    LDY $0010, X
    BNE loc_0110CD
    JSR $&display_object_spawn.code_0104E2
    BRA loc_0110D0

  loc_0110CD:
    JSR $&display_object_spawn.code_010698

  loc_0110D0:
    DEC $01
    BNE loc_011088
    BRA loc_0110FB

  loc_0110D6:
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA #$00
    JSR $&display_object_spawn.code_010650
    LDY $0010, X
    BNE loc_0110F8
    JSR $&display_object_spawn.code_0104E2
    BRA loc_0110FB

  loc_0110F8:
    JSR $&display_object_spawn.code_010698

  loc_0110FB:
    REP #$20
    LDA #$0003
    CLC 
    ADC $0F
    TAX 
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Spawn32Children {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    SEP #$20
    LDA #$20
    STA $01

  loc_011124:
    LDA $01
    DEC 
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    PHX 
    JSR $&bank02_tail.FUN_00ffc0
    PLY 
    CPX #$0000
    BEQ loc_01115A
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA $01
    DEC 
    JSR $&display_object_spawn.code_010650
    LDY $0010, X
    BNE loc_011157
    JSR $&display_object_spawn.code_0104E2
    BRA loc_01115A

  loc_011157:
    JSR $&display_object_spawn.code_010698

  loc_01115A:
    DEC $01
    BNE loc_011124
    REP #$20
    LDA #$0003
    CLC 
    ADC $0F
    TAX 
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Spawn16Children {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    SEP #$20
    LDA #$10
    STA $01

  loc_011187:
    LDA #$20
    SEC 
    SBC $01
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    PHX 
    JSR $&bank02_tail.FUN_00ffc0
    PLY 
    CPX #$0000
    TYX 
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BNE loc_0111C8
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA #$20
    SEC 
    SBC $01
    JSR $&display_object_spawn.code_010650
    LDY $0010, X
    BNE loc_0111C5
    JSR $&display_object_spawn.code_0104E2
    BRA loc_0111C8

  loc_0111C5:
    JSR $&display_object_spawn.code_010698

  loc_0111C8:
    DEC $01
    BNE loc_011187
    REP #$20
    LDA #$0003
    CLC 
    ADC $0F
    TAX 
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SpawnChild {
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
    PHA 
    SEP #$20
    LDX $06
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDY #$0003
    LDA [$08], Y
    STA $party_record0_intelligence, X
    INY 
    LDA [$08], Y
    STA $party_record0_willpower, X
    JSR $&display_object_spawn.code_010698
    REP #$20
    LDA #$0005
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_FlushSpawnRequests {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    SEP #$20
    LDA #$20
    STA $01

  loc_01122D:
    LDA $01
    DEC 
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    PHX 
    JSR $&bank02_tail.FUN_00ffc0
    PLY 
    CPX #$0000
    BEQ loc_01127F
    TYX 
    JSR $&bank02_tail.Bank02_FarCall_F492
    STX $04
    STY $06
    ASL $06
    ASL $06
    ASL $07
    ASL $07
    ASL $04
    ASL $04
    ASL $04
    ASL $05
    ASL $05
    ASL $05
    REP #$20
    LDY #$0001
    LDA [$0F], Y
    PHA 
    SEP #$20
    LDX $0D
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    LDA $05
    CLC 
    ADC $07
    STA $party_record0_willpower, X
    LDA $04
    CLC 
    ADC $06
    STA $party_record0_intelligence, X
    JSR $&display_object_spawn.code_010698

  loc_01127F:
    DEC $01
    BNE loc_01122D
    REP #$20
    LDA #$0003
    CLC 
    ADC $0F
    TAX 
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SpawnCenteredChild {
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
    JSR $&Bank02_DisplayObject_PushPositionRecord
    LDA $0009, X
    JSR $&display_object_engine.code_014B90
    XBA 
    LDX $06
    LDA $0009, X
    LSR 
    PHA 
    XBA 
    SEC 
    SBC $01, S
    STA $01, S
    LDA $party_record0_header_08_09, X
    JSR $&display_object_engine.code_014B90
    XBA 
    LDX $06
    LDA $party_record0_header_08_09, X
    LSR 
    PHA 
    XBA 
    SEC 
    SBC $01, S
    STA $01, S
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f6bb
    LDX $06
    JSR $&display_object_spawn.Bank02_DisplayObject_CopyNodeXYFromDescriptor
    REP #$20
    LDY #$0001
    LDA [$08], Y
    PHA 
    LDX $06
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    JSR $&display_object_spawn.code_010698
    LDX $06
    JSR $&Bank02_DisplayObject_PopPositionRecord
    LDX $06
    JSR $&Bank02_DisplayObject_StoreNodeXYToDescriptor
    LDA #$0003
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SpawnFixedOffsetChild {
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
    JSR $&Bank02_DisplayObject_PushPositionRecord
    LDA #$A0
    JSR $&display_object_engine.code_014B90
    CLC 
    ADC #$30
    PHA 
    LDX $06
    LDA $party_record0_header_08_09, X
    JSR $&display_object_engine.code_014B90
    XBA 
    LDX $06
    LDA $party_record0_header_08_09, X
    LSR 
    PHA 
    XBA 
    SEC 
    SBC $01, S
    STA $01, S
    LDY $06
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f713
    LDX $06
    JSR $&display_object_spawn.Bank02_DisplayObject_CopyNodeXYFromDescriptor
    REP #$20
    LDY #$0001
    LDA [$08], Y
    PHA 
    LDX $06
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    JSR $&display_object_spawn.code_010698
    LDX $06
    JSR $&Bank02_DisplayObject_PopPositionRecord
    LDX $06
    JSR $&Bank02_DisplayObject_StoreNodeXYToDescriptor
    LDA #$0003
    CLC 
    ADC $08
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SpawnRectangleChildren {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDX $08
    JSR $&Bank02_DisplayObject_PushPositionRecord
    LDY #$0004
    LDA [$0A], Y
    STA $01
    LDY #$0006
    LDA [$0A], Y
    SEC 
    SBC $01
    JSR $&display_object_engine.code_014B90
    CLC 
    ADC $01
    PHA 
    LDY #$0003
    LDA [$0A], Y
    STA $02
    LDY #$0005
    LDA [$0A], Y
    SEC 
    SBC $02
    JSR $&display_object_engine.code_014B90
    CLC 
    ADC $02
    PHA 
    LDY $08
    LDX $0010, Y
    LDA $party_record0_name_lo, X
    CMP #$02
    BEQ loc_0113C7
    CMP #$07
    BEQ loc_0113C7
    LDX $0012, Y
    LDA #$90
    SEC 
    SBC $party_record0_name_hi, X
    SEC 
    SBC $01, S
    BRA loc_0113D3

  loc_0113C7:
    LDX $0012, Y
    LDA $party_record0_name_hi, X
    SEC 
    SBC #$90
    SEC 
    SBC $01, S

  loc_0113D3:
    EOR #$FF
    INC 
    STA $01, S
    LDX $0012, Y
    PLY 
    JSR $&display_object_sprites.FUN_00f713
    LDX $08
    JSR $&display_object_spawn.Bank02_DisplayObject_CopyNodeXYFromDescriptor
    REP #$20
    LDY #$0001
    LDA [$0A], Y
    PHA 
    LDX $08
    LDA $party_record0_status_flags, X
    PLY 
    JSR $&display_object_spawn.code_010552
    JSR $&display_object_spawn.code_010698
    LDX $08
    JSR $&Bank02_DisplayObject_PopPositionRecord
    LDX $08
    JSR $&Bank02_DisplayObject_StoreNodeXYToDescriptor
    LDA #$0007
    CLC 
    ADC $0A
    TAX 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CallBank04_8004 {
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
    JSL $@audio_service.Bank04_Thunk_8004
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Bank-4 command (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$00-$3F`)

Bank02_DisplayObject_Bank04Command {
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
    STA $001701
    LDA #$0F
    STA $001702
    LDA #$2F
    STA $001703
    LDY $06
    LDX $0010, Y
    LDA $party_record0_name_lo, X
    CMP #$04
    BEQ loc_011458
    LDA #$6F
    STA $001703

  loc_011458:
    LDA #$01
    STA $001700
    JSR $&Bank02_DisplayObject_CallBank04_8004
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SetFixedColor {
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
    STA $&engine_core.Bank00_Init_813E+48
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_AdjustBrightness {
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
    LDA $&engine_core.Bank00_Init_813E+46
    PHA 
    LDA [$08], Y
    BIT #$80
    BNE loc_0114B5
    AND #$0F
    CLC 
    ADC $01, S
    CMP #$0F
    BEQ loc_0114BE
    BCC loc_0114BE
    LDA #$0F
    BRA loc_0114BE

  loc_0114B5:
    ORA #$F0
    CLC 
    ADC $01, S
    BCS loc_0114BE
    LDA #$00

  loc_0114BE:
    AND #$0F
    STA $&engine_core.Bank00_Init_813E+46
    PLA 
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ResetFixedColor {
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
    LDA #$E0
    STA $&engine_core.Bank00_Init_813E+48
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0114ED [
  #F6   ;00
  #8F   ;01
  #7D   ;02
  #F7   ;03
  #FF   ;04
  #F6   ;05
  #DF   ;06
  #7D   ;07
  #F7   ;08
  #FF   ;09
  #D0   ;0A
  #ED   ;0B
  #94   ;0C
  #40   ;0D
  #F2   ;0E
  #94   ;0F
  #F6   ;10
  #EF   ;11
  #7D   ;12
  #F7   ;13
  #FF   ;14
]
---------------------------------------------

; Discussed in docs/reference/rs1-bank02-display-object-opcodes.md "Detailed range map: $895C-$AA30"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $00-$3F"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $40-$FF"; docs/reference/rs1-bank02-display-object-opcodes.md "Static discrepancies and resolved checks".

Bank02_DisplayObject_TimedSpawnLoop {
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
    BNE loc_01152C
    LDY #$0001
    LDA [$08], Y
    STA $0002, X
    REP #$20
    LDA #$0002
    LDX $06
    LDY #$94F7
    JSR $&display_object_spawn.code_010552
    SEP #$20

  loc_01152C:
    LDX $06
    DEC $0002, X
    BEQ loc_01153C
    LDA #$02
    STA $0003, X
    LDX $08
    BRA loc_01154E

  loc_01153C:
    LDY $party_record0_state_gate, X
    TYX 
    JSR $&display_object_spawn.code_0104E2
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_01154E:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PaletteB {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011576
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c56f

  loc_011576:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PaletteA {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0115CD
    LDA $0002, X
    BNE loc_0115BE
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c574
    LDX $06
    LDA #$01
    STA $0003, X
    LDA #$01
    STA $0002, X
    LDX $08
    BRA loc_0115D8

  loc_0115BE:
    LDY $06
    LDA #$00
    STA $0002, Y
    LDX $0010, Y
    LDA #$10
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_0115CD:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0115D8:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_AnimationTick {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    LDX #$0000
    CMP #$02
    BNE loc_01161B
    LDY $06
    LDX $party_record0_intelligence, Y
    PHX 
    LDX $0010, Y
    LDY #$0001
    LDA [$08], Y
    PLY 
    JSR $&display_object_engine.FUN_00c5ba
    LDX $08
    INX 
    INX 
    LDY #$0001
    CMP [$08], Y
    BCS loc_01161B
    LDX $06
    JSR $&Bank02_DisplayObject_ClearHideBit
    LDX #$0000

  loc_01161B:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_MultiplyCounter {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011655
    LDY #$0001
    LDA [$08], Y
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $06
    STA $0003, X

  loc_011655:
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
; Class-2 call $C579 A=$11 (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_Class2CallC579_11 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011683
    LDA #$11
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c579

  loc_011683:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Class-2 call $C579 A=$12 (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_Class2CallC579_12 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0116B1
    LDA #$12
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c579

  loc_0116B1:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Class-2 call $C579 A=$00 (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_Class2CallC579_00 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0116DF
    LDA #$00
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c579

  loc_0116DF:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TwoPhasePaletteOp {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_01174F
    LDA $0002, X
    BNE loc_011732
    LDY #$0002
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c5bf
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c574
    LDX $06
    LDA #$01
    STA $0003, X
    LDA #$01
    STA $0002, X
    LDX $08
    BRA loc_01175A

  loc_011732:
    LDX $06
    LDY $0010, X
    LDX $0012, Y
    LDA $0015, Y
    JSR $&display_object_engine.FUN_00c53d
    LDY $06
    LDA #$00
    STA $0002, Y
    LDX $0010, Y
    LDA #$10
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_01174F:
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    SEP #$20

  loc_01175A:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TwoPhasePaletteOpB {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0117BC
    LDA $0002, X
    BNE loc_01179F
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c5c4
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c574
    LDX $06
    LDA #$01
    STA $0003, X
    LDA #$01
    STA $0002, X
    LDX $08
    BRA loc_0117C7

  loc_01179F:
    LDX $06
    LDY $0010, X
    LDX $0012, Y
    LDA $0015, Y
    JSR $&display_object_engine.FUN_00c53d
    LDY $06
    LDA #$00
    STA $0002, Y
    LDX $0010, Y
    LDA #$10
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_0117BC:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0117C7:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SetFrame {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0117F2
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.code_01441B
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_0117F2:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_MoveUp {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011825
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c592
    BRA loc_011836

  loc_011825:
    CMP #$07
    BNE loc_011836
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c3d5

  loc_011836:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_MoveDown {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011869
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c5a1
    BRA loc_01187A

  loc_011869:
    CMP #$07
    BNE loc_01187A
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c3e4

  loc_01187A:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_MoveRight {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0118AD
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c597
    BRA loc_0118BE

  loc_0118AD:
    CMP #$07
    BNE loc_0118BE
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c3da

  loc_0118BE:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_MoveLeft {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0118F1
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c59c
    BRA loc_011902

  loc_0118F1:
    CMP #$07
    BNE loc_011902
    LDY #$0001
    LDA [$08], Y
    LDY $06
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c3df

  loc_011902:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BlitSprite {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011955
    LDY #$0004
    LDA [$08], Y
    JSR $&display_object_engine.code_01441B
    XBA 
    PHY 
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011940
    XBA 
    ORA #$11
    XBA 

  loc_011940:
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

  loc_011955:
    REP #$20
    LDA $08
    CLC 
    ADC #$0005
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Wait {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0119AF
    LDA $0002, X
    BNE loc_011987
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_011987:
    AND #$01
    BNE loc_011996
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c51f
    BRA loc_01199F

  loc_011996:
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.Bank02_FarCall_DEAB

  loc_01199F:
    LDX $06
    DEC $0002, X
    BEQ loc_0119AF
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_0119BA

  loc_0119AF:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0119BA:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DrawSprite {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_0119E5
    LDY #$0001
    LDA [$08], Y
    LDX $06
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c53d

  loc_0119E5:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_QueueAnimation {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011A66
    LDA $0002, X
    BNE loc_011A1F
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c52e
    LDX $09
    LDY #$0001
    LDA [$0B], Y
    ASL 
    STA $0002, X

  loc_011A1F:
    LDX $09
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c524
    LDX $09
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    LDX $09
    DEC $0002, X
    BEQ loc_011A45
    LDA #$01
    STA $0003, X
    LDX $0B
    BRA loc_011A66

  loc_011A45:
    LDX $09
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c4fc
    LDX $09
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    REP #$20
    LDA $0B
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_011A66:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DetachChildren {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011A9A
    LDX $09
    JSR $&display_object_spawn.Bank02_DisplayObject_CopyNodeXYFromDescriptor
    LDX $09
    JSR $&display_object_spawn.Bank02_DisplayObject_SetAuxXYFromNode
    LDY $09
    LDX $0010, Y
    LDA #$0F
    JSR $&display_object_engine.Bank02_FarCall_E7A9

  loc_011A9A:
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

Bank02_DisplayObject_LinkSprite {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011B25
    LDA $0002, X
    BNE loc_011B18
    LDX $09
    LDY $0010, X
    LDX $0010, Y
    LDA #$00
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    LDX $09
    LDY $0010, X
    STA $party_record0_dexterity, Y
    LDA $0015, Y
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00c53d
    LDY $09
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00b133
    CPX #$0000
    BNE loc_011B25
    LDY $09
    LDX $0010, Y
    LDY $0010, X
    LDX $09
    JSR $&display_object_spawn.code_0105E8
    LDX $09
    JSR $&display_object_spawn.Bank02_DisplayObject_SetAuxXYFromNode
    LDY $09
    LDA #$01
    STA $0002, Y
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c57e
    LDX $0B
    BRA loc_011B30

  loc_011B18:
    LDY $09
    LDA #$00
    STA $0002, Y
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c583

  loc_011B25:
    REP #$20
    LDA $0B
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_011B30:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ToggleClass2Flag {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011B73
    LDA $0002, X
    BNE loc_011B66
    LDY $09
    LDA #$01
    STA $0002, Y
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c565
    LDX $0B
    BRA loc_011B7E

  loc_011B66:
    LDY $09
    LDA #$00
    STA $0002, Y
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00c583

  loc_011B73:
    REP #$20
    LDA $0B
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_011B7E:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Class2CallC55B {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011BA7
    LDX $06
    LDY $0010, X
    TYX 
    JSR $&display_object_engine.FUN_00c55b

  loc_011BA7:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Class2CallC560 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011BD4
    LDX $06
    LDY $0010, X
    TYX 
    JSR $&display_object_engine.FUN_00c560

  loc_011BD4:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TimedToggleA4 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$02
    BNE loc_011C31
    LDX $06
    LDA $0002, X
    BNE loc_011C04
    LDA #$02
    STA $0002, X

  loc_011C04:
    ASL 
    CMP #$02
    BEQ loc_011C17
    BCC loc_011C17
    LDY $06
    LDX $0010, Y
    LDA #$04
    JSR $&display_object_engine.FUN_00c592
    BRA loc_011C21

  loc_011C17:
    LDY $06
    LDX $0010, Y
    LDA #$04
    JSR $&display_object_engine.FUN_00c597

  loc_011C21:
    LDX $06
    DEC $0002, X
    BEQ loc_011C31
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_011C3C

  loc_011C31:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_011C3C:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_DisplayDataCall {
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
    JSR $&display_object_engine.FUN_00af20
    LDA $0015FB
    XBA 
    LDA $00119D
    XBA 
    JSR $&display_object_engine.code_012F42
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_011C67 [
  #05   ;00
  #02   ;01
  #7D   ;02
  #05   ;03
  #04   ;04
  #7D   ;05
  #05   ;06
  #06   ;07
  #7D   ;08
  #F4   ;09
  #0F   ;0A
  #00   ;0B
  #05   ;0C
  #08   ;0D
  #7D   ;0E
  #F5   ;0F
  #75   ;10
  #00   ;11
  #08   ;12
  #35   ;13
  #82   ;14
  #FF   ;15
  #D0   ;16
  #67   ;17
  #9C   ;18
  #F8   ;19
  #90   ;1A
  #92   ;1B
  #10   ;1C
  #00   ;1D
  #05   ;1E
  #04   ;1F
  #22   ;20
  #B1   ;21
  #7D   ;22
  #F4   ;23
  #0F   ;24
  #00   ;25
  #07   ;26
  #08   ;27
  #7D   ;28
  #F5   ;29
  #07   ;2A
  #06   ;2B
  #7D   ;2C
  #07   ;2D
  #04   ;2E
  #7D   ;2F
  #07   ;30
  #02   ;31
  #7D   ;32
  #92   ;33
  #00   ;34
  #00   ;35
  #FB   ;36
  #00   ;37
  #FF   ;38
  #83   ;39
  #7D   ;3A
  #F4   ;3B
  #0F   ;3C
  #00   ;3D
  #07   ;3E
  #08   ;3F
  #7D   ;40
  #F5   ;41
  #07   ;42
  #06   ;43
  #7D   ;44
  #07   ;45
  #04   ;46
  #7D   ;47
  #07   ;48
  #02   ;49
  #7D   ;4A
  #FF   ;4B
  #05   ;4C
  #02   ;4D
  #7D   ;4E
  #05   ;4F
  #04   ;50
  #7D   ;51
  #05   ;52
  #06   ;53
  #7D   ;54
  #F4   ;55
  #0F   ;56
  #00   ;57
  #05   ;58
  #08   ;59
  #7D   ;5A
  #F5   ;5B
  #91   ;5C
  #D0   ;5D
  #A0   ;5E
  #9C   ;5F
  #F8   ;60
  #FB   ;61
  #00   ;62
  #FF   ;63
]
---------------------------------------------

; Discussed in docs/reference/rs1-bank02-display-object-opcodes.md "Detailed range map: $895C-$AA30"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $40-$FF"; docs/reference/rs1-bank09-scroll-tilemap-api.md "Bank-2 caller opcode table"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $00-$3F".

Bank02_DisplayObject_CallSubScript9C7D {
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
    LDA $08
    CLC 
    ADC #$0001
    STA $party_record0_character_id, X
    SEP #$20
    LDA #$^binary_011C67
    LDY #$&binary_011C67+16
    LDX $06
    JSR $&Bank02_DisplayObject_PushCallFrameAndSwitch
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_OpenSpriteWindow {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    JSR $&bank02_tail.FUN_00ffca
    JSR $&display_object_engine.FUN_00c3c1
    STX $&engine_core.Bank00_Init_813E+44
    LDX $06
    LDA #$0000
    JSR $&display_object_spawn.code_010650
    LDX #$6000
    LDA #$0000
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_WindowLayoutParams {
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
    LDX $&engine_core.Bank00_Init_813E+44
    JSR $&display_object_engine.FUN_00c3d0
    PHX 
    PLA 
    PLA 
    LSR 
    LDY #$0002
    SEC 
    SBC #$0E
    EOR #$FF
    INC 
    CLC 
    ADC [$08], Y
    XBA 
    DEY 
    LDA #$13
    CLC 
    ADC [$08], Y
    TAY 
    LDA #$0F
    LDX $&engine_core.Bank00_Init_813E+44
    JSR $&display_object_engine.FUN_00c3cb
    REP #$20
    LDA $08
    CLC 
    ADC #$0003
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CloseSpriteWindow {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX $&engine_core.Bank00_Init_813E+44
    JSR $&display_object_engine.FUN_00c3c6
    LDX #$6000
    LDA #$0000
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    STZ $&engine_core.Bank00_Init_813E+44
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CallSubScript9CB3 {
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
    LDA $08
    CLC 
    ADC #$0001
    STA $party_record0_character_id, X
    LDA #$0002
    LDY #$9CB3
    LDX $06
    JSR $&Bank02_DisplayObject_PushCallFrameAndSwitch
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorDraw {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011DCA
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    JSR $&display_object_engine.FUN_00e7fa
    JSR $&display_object_engine.code_01628B

  loc_011DCA:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorHide {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011E03
    LDX $06
    LDY $0010, X
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$00
    JSR $&display_object_engine.code_016271
    JSR $&display_object_engine.code_01628B

  loc_011E03:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorPaletteA {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011E44
    LDY #$0001
    LDA [$08], Y
    JSR $&display_object_engine.FUN_00e5db
    LDX $06
    LDY $0010, X
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$10
    JSR $&display_object_engine.code_016271
    JSR $&display_object_engine.code_01628B

  loc_011E44:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorPaletteClear {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011E7D
    LDX $06
    LDY $0010, X
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$00
    JSR $&display_object_engine.code_016271
    JSR $&display_object_engine.code_01628B

  loc_011E7D:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorAnimC {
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
    BNE loc_011EAA
    JSR $&display_object_engine.FUN_00e67f
    LDX $06
    LDY #$0001
    LDA [$08], Y
    ASL 
    STA $0002, X

  loc_011EAA:
    JSR $&display_object_engine.FUN_00e65c
    LDX $06
    DEC $0002, X
    BEQ loc_011EBD
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_011ECB

  loc_011EBD:
    JSR $&display_object_engine.FUN_00e69c
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_011ECB:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorPaletteLoop {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011F3F
    LDA $0002, X
    BNE loc_011F0E
    LDA #$06
    STA $0002, X
    LDX $0012, Y
    LDA $0002, X
    JSR $&display_object_engine.FUN_00e5db
    LDX $06
    LDY $0010, X
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$10
    JSR $&display_object_engine.code_016271
    JSR $&display_object_engine.code_01628B

  loc_011F0E:
    AND #$01
    BNE loc_011F17
    JSR $&display_object_engine.FUN_00e622
    BRA loc_011F1A

  loc_011F17:
    JSR $&display_object_engine.FUN_00e63f

  loc_011F1A:
    LDX $06
    DEC $0002, X
    BEQ loc_011F2A
    LDA #$01
    STA $0003, X
    LDX $08
    BRA loc_011F4A

  loc_011F2A:
    LDX $06
    LDY $0010, X
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$00
    JSR $&display_object_engine.code_016271
    JSR $&display_object_engine.code_01628B

  loc_011F3F:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_011F4A:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_Class4TimedActorSequence {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDX $08
    LDA $0002, X
    BNE loc_011F7E
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_011FE4
    LDX $0012, Y
    JSR $&display_object_engine.code_0163FA
    STY $01
    LDA $02
    DEC 
    LDY $08
    LDX $0010, Y
    JSR $&display_object_engine.FUN_00bbb2
    BRA loc_011FBD

  loc_011F7E:
    CMP #$FF
    BNE loc_011FA0
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.code_0163FA
    STY $01
    LDY $08
    LDX $0010, Y
    LDA $02
    INC 
    STA $0002, Y
    DEC 
    DEC 
    DEC 
    JSR $&display_object_engine.FUN_00bbb2
    BRA loc_011FBD

  loc_011FA0:
    LDY $0010, X
    TYX 
    PHX 
    JSR $&display_object_engine.FUN_00bbf6
    PLY 
    LDX $0012, Y
    JSR $&display_object_engine.code_0163FA
    STY $01
    LDY $08
    LDX $0010, Y
    LDA $02
    DEC 
    DEC 
    JSR $&display_object_engine.FUN_00bbb2

  loc_011FBD:
    LDY #$0001
    LDA [$0A], Y
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $08
    STA $0003, X
    DEC $0002, X
    BNE loc_011FF0
    STZ $0003, X

  loc_011FE4:
    REP #$20
    LDA $0A
    CLC 
    ADC #$0002
    STA $0A
    SEP #$20

  loc_011FF0:
    LDX $0A
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CommitBuffer {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    JSR $&display_object_engine.code_01628B
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CommitBufferHelper {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHP 
    SEI 
    JSR $&display_object_engine.code_01628B
    JSR $&display_object_engine.FUN_00e435
    PLP 
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE44E {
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
    JSR $&display_object_engine.FUN_00e44e
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE4B1 {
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
    JSR $&display_object_engine.FUN_00e4b1
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE46F {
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
    JSR $&display_object_engine.FUN_00e46f
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE490 {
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
    JSR $&display_object_engine.FUN_00e490
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE4D2 {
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
    JSR $&display_object_engine.FUN_00e4d2
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE506 {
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
    JSR $&display_object_engine.FUN_00e506
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE53A {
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
    JSR $&display_object_engine.FUN_00e53a
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_BufferCallE56E {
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
    JSR $&display_object_engine.FUN_00e56e
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_FinalizeBuffer {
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
    JSR $&display_object_engine.FUN_00e85e
    JSR $&display_object_engine.code_01628B
    LDA #$00
    STA $L_TS
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Timed +/-4 adjustment (rs1-baserom rs1-bank02-display-object-opcodes.md, Opcode table: `$40-$FF`)

Bank02_DisplayObject_TimedPlusMinus4Adjustment {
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
    BNE loc_012148
    LDA #$0002
    STA $0002, X

  loc_012148:
    ASL 
    CMP #$0002
    BEQ loc_012158
    BCC loc_012158
    LDA #$0004
    JSR $&display_object_engine.FUN_00e44e
    BRA loc_01215E

  loc_012158:
    LDA #$0004
    JSR $&display_object_engine.FUN_00e46f

  loc_01215E:
    LDX $06
    DEC $0002, X
    BEQ loc_01216F
    LDA #$0001
    STA $0003, X
    LDX $08
    BRA loc_01217A

  loc_01216F:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    SEP #$20

  loc_01217A:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorCallD7AF {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_01219B
    LDX $0012, Y
    JSR $&display_object_engine.code_0157AF

  loc_01219B:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_TimedActorCallD832 {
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
    BNE loc_0121D3
    LDX $06
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_012210
    LDA #$01
    STA $0002, X
    LDA #$00
    XBA 
    LDA #$00
    JSR $&display_object_spawn.Bank02_DisplayObject_PushWord

  loc_0121D3:
    REP #$20
    JSR $&display_object_spawn.Bank02_DisplayObject_PopWord
    LDY $0010, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00d832
    LDX $06
    CMP #$0000
    BEQ loc_012210
    JSR $&display_object_spawn.Bank02_DisplayObject_PushWord
    SEP #$20
    LDY #$0001
    LDA [$08], Y
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $06
    STA $0003, X
    LDX $08
    BRA loc_01221E

  loc_012210:
    STZ $0002, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_01221E:
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorCallD8F2 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_01223F
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00d8f2

  loc_01223F:
    REP #$20
    LDA $08
    CLC 
    ADC #$0001
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_ActorCallDC04 {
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
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$04
    BNE loc_012298
    LDA $0002, X
    LDX $0012, Y
    JSR $&display_object_engine.FUN_00dc04
    LDX $06
    STA $0002, X
    CMP #$00
    BEQ loc_012298
    LDY #$0001
    LDA [$08], Y
    PHP 
    SEI 
    XBA 
    LDA #$01
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    LDX $06
    STA $0003, X
    LDX $08
    BRA loc_0122A3

  loc_012298:
    REP #$20
    LDA $08
    CLC 
    ADC #$0002
    TAX 
    SEP #$20

  loc_0122A3:
    PLP 
    PLD 
    RTS 
}