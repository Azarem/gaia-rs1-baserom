; Module (Phase 9, scripts/import/code-modules.mjs): the display-object engine and the IRQ frame handler (141 outside users).
---------------------------------------------

?BANK 02

?INCLUDE 'bank02_tail'
?INCLUDE 'display_object_actor_ops'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_object_sprites'
?INCLUDE 'display_objects'
?INCLUDE 'engine_core'
?INCLUDE 'sprite_windows'
?INCLUDE 'tilemap_transfer'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_sex_hand         000B
!party_record0_status_flags     000C
!party_roster_hp                000E
!L_event_rank                   001125
!party_record0_state_gate       0014
!party_record0_dexterity        0018
!party_record0_agility          0019
!L_INIDISP                      002100
!L_BGMODE                       002105
!L_BG1SC                        002107
!L_BG2SC                        002108
!L_BG1HOFS                      00210D
!L_BG1VOFS                      00210E
!L_BG2HOFS                      00210F
!L_BG2VOFS                      002110
!L_M7A                          00211B
!L_M7B                          00211C
!L_TM                           00212C
!L_TS                           00212D
!L_CGWSEL                       002130
!L_CGADSUB                      002131
!L_COLDATA                      002132
!L_MPYL                         002134
!L_NMITIMEN                     004200
!L_WRMPYA                       004202
!L_WRDIVL                       004204
!L_WRDIVH                       004205
!L_WRDIVB                       004206
!L_VTIMEL                       004209
!L_HDMAEN                       00420C
!L_TIMEUP                       004211
!L_RDDIVL                       004214
!L_RDMPYL                       004216
!WRDIVL                         4204
!WRDIVB                         4206
!RDDIVL                         4214

---------------------------------------------

code_012CA3 {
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
    STA $01
    XBA 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA #$03
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    LDA $01
    CMP #$01
    BEQ loc_012CE5
    CMP #$02
    BEQ loc_012CF2
    CMP #$03
    BEQ loc_012CF8
    LDA $L_RDMPYL
    BRA loc_012D03

  loc_012CE5:
    LDA $L_RDDIVL
    STA $01
    LDA #$02
    SEC 
    SBC $01
    BRA loc_012D03

  loc_012CF2:
    LDA $L_RDDIVL
    BRA loc_012D03

  loc_012CF8:
    LDA $L_RDMPYL
    STA $01
    LDA #$02
    SEC 
    SBC $01

  loc_012D03:
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012D09 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STA $01
    XBA 
    PHP 
    SEI 
    XBA 
    LDA #$03
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    CLC 
    ADC #$07
    STA $02
    LDA $01
    PHP 
    SEI 
    XBA 
    LDA #$04
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    CLC 
    ADC #$13
    XBA 
    LDA $02
    XBA 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012D56 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    STA $01
    AND #$00FF
    ASL 
    ASL 
    ASL 
    STA $03
    LDA $02
    AND #$00FF
    ASL 
    ASL 
    ASL 
    DEC 
    STA $05
    LDA $01
    LDX $03
    LDY $05
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012D8B {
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
    STA $01
    XBA 
    STA $06
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$81D2
    TAY 
    SEP #$20
    LDX $party_record0_name_lo, Y
    BNE loc_012E02
    LDA $06
    JSR $&bank02_tail.Bank02_FarCall_F449
    XBA 
    LDA $01
    JSR $&code_012CA3
    LDX $01
    STA $07
    XBA 
    LDA $06
    XBA 
    JSR $&code_012D09
    REP #$20
    STA $04
    TAY 
    SEP #$20
    LDA $06
    XBA 
    LDA #$00
    JSR $&bank02_tail.Bank02_FarCall_F3C2
    STX $02
    CPX #$0000
    BEQ loc_012E02
    JSR $&bank02_tail.Bank02_FarCall_F40C
    PHA 
    XBA 
    LDA #$01
    XBA 
    JSR $&Bank02_FarCall_E406
    PLA 
    CPX #$0000
    BEQ loc_012E02
    LDA $06
    STA $party_record0_agility, X
    LDA $07
    STA $party_record0_dexterity, X
    REP #$20
    LDA $02
    STA $0010, X
    SEP #$20

  loc_012E02:
    REP #$20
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

code_012E10 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    STA $01
    LDX #$81D2
    LDA $party_record0_status_flags, X
    STA $04
    BEQ loc_012E4F
    STX $02

  loc_012E2E:
    LDX #$81D2
    LDA $party_record0_status_flags, X
    SEC 
    SBC $04
    XBA 
    LDA $01
    JSR $&code_012D8B
    LDY $02
    REP #$20
    TXA 
    STA $party_record0_name_lo, Y
    SEP #$20
    INY 
    INY 
    STY $02
    DEC $04
    BNE loc_012E2E

  loc_012E4F:
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012E58 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDY #$81D2
    LDA $party_record0_status_flags, Y
    STA $01
    BEQ loc_012E85
    LDA #$FF
    STA $02

  loc_012E71:
    LDX $party_record0_name_lo, Y
    LDA $party_record0_dexterity, X
    CMP $02
    BCS loc_012E7D
    STA $02

  loc_012E7D:
    INY 
    INY 
    DEC $01
    BNE loc_012E71
    LDA $02

  loc_012E85:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012E8C {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STA $02
    LDY #$81D2
    LDA $party_record0_status_flags, Y
    STA $01
    BEQ loc_012EB5

  loc_012EA3:
    LDX $party_record0_name_lo, Y
    LDA $party_record0_dexterity, X
    SEC 
    SBC $02
    STA $party_record0_dexterity, X
    INY 
    INY 
    DEC $01
    BNE loc_012EA3

  loc_012EB5:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_012EBC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    LDY #$81D2
    LDA $party_record0_status_flags, Y
    STA $01
    BEQ loc_012F12

  loc_012ED6:
    STY $02
    LDX $party_record0_name_lo, Y
    STX $04
    REP #$20
    LDA $party_record0_dexterity, X
    JSR $&code_012D09
    JSR $&code_012D56
    TXA 
    LDX $04
    STA $party_record0_name_hi, X
    TYA 
    STA $0006, X
    LDA #$0000
    JSR $&Bank02_FarCall_E7A9
    LDY $04
    LDA $party_record0_dexterity, Y
    JSR $&code_012D09
    LDY $04
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_EFD4
    SEP #$20
    LDY $02
    INY 
    INY 
    DEC $01
    BNE loc_012ED6

  loc_012F12:
    REP #$20
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00af20 {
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
    LDX #$81D2
    LDY #$000C
    LDA #$00
    JSR $&code_014789
    PLB 
    PLP 
    PLD 
    RTS 
}

code_012F42 {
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
    LDX #$81D2
    STA $000D, X
    XBA 
    STA $000C, X
    XBA 
    JSR $&code_012E10
    JSR $&code_012E58
    CMP #$00
    BEQ loc_012F6D
    JSR $&code_012E8C

  loc_012F6D:
    JSR $&code_012EBC
    PLB 
    PLP 
    PLD 
    RTS 
}

code_012F74 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA #$06
    STA $01
    STZ $02
    LDX #$81D2

  loc_012F88:
    LDY $party_record0_name_lo, X
    BEQ loc_012F94
    LDA $party_record0_dexterity, Y
    BNE loc_012F94
    INC $02

  loc_012F94:
    INX 
    INX 
    DEC $01
    BNE loc_012F88
    LDA $02
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_012FA3 [
  #$10F4   ;00
  #$0700   ;01
  #$7D02   ;02
  #$FFF5   ;03
  #$10F4   ;04
  #$D700   ;05
  #$7D02   ;06
  #$FFF5   ;07
  #$20F4   ;08
  #$0700   ;09
  #$7D02   ;0A
  #$FFF5   ;0B
  #$20F4   ;0C
  #$D700   ;0D
  #$7D02   ;0E
  #$FFF5   ;0F
  #$AFA3   ;10
  #$AFB3   ;11
  #$AFAB   ;12
  #$AFBB   ;13
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Entry modes of the harvest".

code_012FCB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    SEP #$20
    DEC 
    CMP #$02
    BCS loc_013046
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@binary_012FA3+20, X
    STA $06
    LDA $@binary_012FA3+24, X
    STA $08
    SEP #$20
    LDX #$81D2
    LDA #$06
    STA $01

  loc_012FFC:
    STX $02
    LDY $party_record0_name_lo, X
    BEQ loc_013030
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BEQ loc_013030
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_F53C
    REP #$20
    TXA 
    AND #$E800
    SEP #$20
    BNE loc_013030
    LDA #$06
    SEC 
    SBC $01
    XBA 
    LDA #$02
    LDX $06
    JSR $&display_object_spawn.code_0106DF

  loc_013030:
    LDX $02
    INX 
    INX 
    DEC $01
    BNE loc_012FFC
    XBA 
    LDA #$00
    XBA 
    LDA #$02
    LDX $08
    JSR $&display_object_spawn.code_0106DF
    JSR $&display_object_spawn.code_0108A0

  loc_013046:
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013054 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    SEP #$20
    LDX #$81D2
    LDA #$06
    STA $01

  loc_01306B:
    STX $02
    LDY $party_record0_name_lo, X
    BEQ loc_0130C4
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BEQ loc_0130C4
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_F53C
    REP #$20
    TXA 
    AND #$E800
    SEP #$20
    BNE loc_0130C4
    LDY $02
    LDX $party_record0_name_lo, Y
    LDA #$01
    JSR $&Bank02_FarCall_EAF1
    LDX $02
    LDY $party_record0_name_lo, X
    LDA $party_record0_dexterity, Y
    XBA 
    LDA $party_record0_agility, Y
    XBA 
    JSR $&code_012D09
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_EFD4
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    LDA #$FF
    JSR $&bank02_tail.Bank02_FarCall_F4ED

  loc_0130C4:
    LDX $02
    INX 
    INX 
    DEC $01
    BNE loc_01306B
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00b0da {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    LDA #$0006
    STA $03
    TXA 
    LDX #$81D2

  loc_0130F1:
    CMP $party_record0_name_lo, X
    BEQ loc_0130FC
    INX 
    INX 
    DEC $03
    BNE loc_0130F1

  loc_0130FC:
    LDA #$0006
    SEC 
    SBC $03
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_01310D [
  #$04F4   ;00
  #$0500   ;01
  #$7D08   ;02
  #$F4F5   ;03
  #$0004   ;04
  #$0805   ;05
  #$F57D   ;06
  #$02F4   ;07
  #$0700   ;08
  #$7D02   ;09
  #$F4F5   ;0A
  #$0002   ;0B
  #$0205   ;0C
  #$F57D   ;0D
  #$FF0E   ;0E
  #$B10D   ;0F
  #$B114   ;10
  #$B11B   ;11
  #$FF5F   ;12
]
---------------------------------------------

FUN_00b133 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STX $01
    LDY $0010, X
    TYX 
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BNE loc_0131B0
    LDX $01
    LDA $0017, X
    CMP #$10
    BEQ loc_0131B0
    CMP #$0E
    BEQ loc_0131B0
    LDA $0018, X
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@binary_01310D+1E, X
    TAX 
    SEP #$20
    PHX 
    LDX $01
    JSR $&FUN_00b0da
    PLX 
    XBA 
    LDA #$02
    JSR $&display_object_spawn.code_0106DF
    LDY $01
    LDX $0010, Y
    LDA #$02
    SEC 
    SBC $0018, Y
    PHA 
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    LDX $01
    PLA 
    JSR $&Bank02_FarCall_EB19
    LDX $01
    LDA #$02
    XBA 
    LDA $0019, X
    XBA 
    JSR $&code_012D09
    LDY $01
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_EFD4
    LDX $01
    LDA #$10
    STA $0017, X
    BRA loc_0131B3

  loc_0131B0:
    LDX #$0000

  loc_0131B3:
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0131BB {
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
    STX $02
    STA $01
    LDY $party_record0_name_lo, X
    LDA $party_record0_dexterity, Y
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@binary_01310D+1E, X
    TAX 
    SEP #$20
    LDA #$06
    SEC 
    SBC $01
    XBA 
    LDA #$02
    JSR $&display_object_spawn.code_0106DF
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    LDA #$02
    SEC 
    SBC $party_record0_dexterity, Y
    PHA 
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    LDY $02
    LDX $party_record0_name_lo, Y
    PLA 
    JSR $&Bank02_FarCall_EB19
    LDY $02
    LDX $party_record0_name_lo, Y
    LDA #$02
    XBA 
    LDA $party_record0_agility, X
    XBA 
    JSR $&code_012D09
    LDX $02
    LDY $party_record0_name_lo, X
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_EFD4
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013227 {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA #$03
    STA $01

  loc_01323E:
    JSR $&code_012F74
    CMP #$00
    BNE loc_01324C
    JSR $&code_013054
    DEC $01
    BNE loc_01323E

  loc_01324C:
    LDA #$03
    SEC 
    SBC $01
    JSR $&code_012FCB
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01325B {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX #$81D2
    LDA #$06
    STA $01
    STZ $04

  loc_01327B:
    STX $02
    LDY $0000, X
    BEQ loc_0132C8
    LDA $0001, Y
    BIT #$08
    BNE loc_0132C8
    LDX $0010, Y
    BEQ loc_0132C8
    INC $04
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BEQ loc_0132AD
    LDX $02
    LDY $0000, X
    LDX $0010, Y
    JSR $&bank02_tail.Bank02_FarCall_F53C
    REP #$20
    TXA 
    SEP #$20
    XBA 
    AND #$E0
    BEQ loc_0132C8

  loc_0132AD:
    LDX $02
    LDY $0000, X
    LDA $0017, Y
    CMP #$10
    BEQ loc_0132C8
    CMP #$0F
    BEQ loc_0132C8
    CMP #$0E
    BEQ loc_0132C8
    LDX $02
    LDA $01
    JSR $&code_0131BB

  loc_0132C8:
    LDX $02
    INX 
    INX 
    DEC $01
    BNE loc_01327B
    LDA $04
    BNE loc_0132EB
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BNE loc_0132F1
    LDX #$&binary_01310D+24
    LDA #$^binary_01310D
    XBA 
    LDA #$00
    XBA 
    JSR $&display_object_spawn.code_0106DF

  loc_0132EB:
    JSR $&display_object_spawn.code_0108A0
    JSR $&code_013227

  loc_0132F1:
    PLB 
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0132FB {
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
    LDX #$0180
    JSR $&display_object_spawn.code_010186
    STX $81E4
    LDY #$0180
    LDA #$00
    JSR $&code_014789
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013323 {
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
    LDX $81E4
    JSR $&display_object_spawn.code_0101B2
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Entry modes of the harvest".

code_013340 {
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
    STA $01
    CMP #$00
    BEQ loc_013385
    CMP #$01
    BEQ loc_01336C
    CMP #$02
    BEQ loc_013379
    PHY 
    LDA #$05
    SEC 
    SBC $01, S
    STA $01, S
    LDA #$05
    SEC 
    SBC $02, S
    STA $02, S
    PLY 
    BRA loc_013385

  loc_01336C:
    PHY 
    LDA #$05
    SEC 
    SBC $01, S
    XBA 
    LDA $02, S
    PLY 
    TAY 
    BRA loc_013385

  loc_013379:
    PHY 
    LDA #$05
    SEC 
    SBC $02, S
    XBA 
    LDA $01, S
    XBA 
    PLY 
    TAY 

  loc_013385:
    PHY 
    LDA $02, S
    DEC 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    DEC 
    XBA 
    LDA #$00
    XBA 
    PHX 
    REP #$20
    CLC 
    ADC $01, S
    PLX 
    PLX 
    TAX 
    SEP #$20
    LDA $1E0000, X
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0133A8 {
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
    STA $01
    CMP #$00
    BEQ loc_0133ED
    CMP #$01
    BEQ loc_0133D4
    CMP #$02
    BEQ loc_0133E1
    PHY 
    LDA #$05
    SEC 
    SBC $01, S
    STA $01, S
    LDA #$05
    SEC 
    SBC $02, S
    STA $02, S
    PLY 
    BRA loc_0133ED

  loc_0133D4:
    PHY 
    LDA #$05
    SEC 
    SBC $01, S
    XBA 
    LDA $02, S
    PLY 
    TAY 
    BRA loc_0133ED

  loc_0133E1:
    PHY 
    LDA #$05
    SEC 
    SBC $02, S
    XBA 
    LDA $01, S
    XBA 
    PLY 
    TAY 

  loc_0133ED:
    PHY 
    LDA $02, S
    DEC 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    DEC 
    LSR 
    XBA 
    LDA #$00
    XBA 
    PHX 
    REP #$20
    CLC 
    ADC $01, S
    PLX 
    TAX 
    PLA 
    SEP #$20
    XBA 
    LDA $1E0000, X
    XBA 
    AND #$01
    BEQ loc_013417
    XBA 
    LSR 
    LSR 
    LSR 
    LSR 
    XBA 

  loc_013417:
    XBA 
    AND #$0F
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013420 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    STA $01
    XBA 
    PHA 
    STY $04
    LDA $05
    DEC 
    ASL 
    ASL 
    DEC $04
    ORA $04
    PHP 
    SEI 
    XBA 
    LDA #$18
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC $&engine_core.code_0001CB+19
    STA $02
    SEP #$20
    PLA 
    XBA 
    LDA #$43
    XBA 
    JSR $&code_015D0B
    REP #$20
    TXA 
    LDX $02
    STA $0012, X
    CMP #$0000
    BEQ loc_01347C
    SEP #$20
    LDA #$04
    STA $party_record0_name_lo, X
    REP #$20

  loc_01347C:
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013488 {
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
    STA $01
    REP #$20
    TXA 
    PHA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$8408
    STA $06
    PLA 
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$8808
    STA $04
    SEP #$20
    LDA #$04
    STA $03

  loc_0134BF:
    LDA #$04
    STA $02

  loc_0134C3:
    LDA $01
    LDY $02
    LDX $04
    JSR $&code_0133A8
    PHA 
    LDA #$0F
    JSR $&code_014B90
    CMP $01, S
    BCS loc_0134E7
    LDA $01
    LDY $02
    LDX $06
    JSR $&code_013340
    XBA 
    LDA $01
    LDY $02
    JSR $&code_013420

  loc_0134E7:
    PLA 
    DEC $02
    BNE loc_0134C3
    DEC $03
    BNE loc_0134BF
    REP #$20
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

code_0134FE {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    AND #$0003
    STA $01
    LDA #$0003
    SEC 
    SBC $01
    BEQ loc_013568
    BCC loc_013568
    STA $03
    LDA $01
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$18
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $&engine_core.code_0001CB+19
    STA $07
    TAX 

  loc_01353A:
    LDA #$0004
    STA $05

  loc_01353F:
    TXY 
    CLC 
    TXA 
    ADC #$0018
    TAX 
    LDA #$0018
    JSR $&code_0147EC
    LDX $07
    CLC 
    TXA 
    ADC #$0060
    TAX 
    STX $07
    DEC $05
    BNE loc_01353F
    LDX $07
    SEC 
    TXA 
    SBC #$0168
    TAX 
    STX $07
    DEC $03
    BNE loc_01353A

  loc_013568:
    LDA #$0004
    STA $05
    LDA $&engine_core.code_0001CB+19
    CLC 
    ADC #$0048
    STA $07
    TAX 

  loc_013577:
    LDY #$0018
    LDA #$0000
    JSR $&code_014789
    LDX $07
    CLC 
    TXA 
    ADC #$0060
    TAX 
    STX $07
    DEC $05
    BNE loc_013577
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01359A {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    LDA #$0004
    STA $01
    LDX $&engine_core.code_0001CB+19

  loc_0135AB:
    LDA $party_record0_name_lo, X
    AND #$00FF
    BNE loc_0135E4
    CLC 
    TXA 
    ADC #$0018
    TAX 
    DEC $01
    BNE loc_0135AB
    LDX $&engine_core.code_0001CB+19
    CLC 
    TXA 
    ADC #$0060
    TAX 
    LDA #$0120
    LDY $&engine_core.code_0001CB+19
    JSR $&code_0147EC
    LDX $&engine_core.code_0001CB+19
    CLC 
    TXA 
    ADC #$0120
    TAX 
    LDY #$0060
    LDA #$0000
    JSR $&code_014789
    LDA #$0000

  loc_0135E4:
    PHA 
    XBA 
    ORA $01, S
    PLX 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0135F2 {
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
    LDA #$04
    STA $01

  loc_013602:
    JSR $&code_01359A
    CMP #$00
    BNE loc_01360D
    DEC $01
    BNE loc_013602

  loc_01360D:
    LDA $01
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013615 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    LDA #$04
    STA $02
    LDX $&engine_core.code_0001CB+19
    STX $03
    STZ $05

  loc_013630:
    LDA #$04
    STA $01

  loc_013634:
    LDA $party_record0_name_lo, X
    BNE loc_013650
    CLC 
    REP #$20
    TXA 
    ADC #$0060
    TAX 
    SEP #$20
    DEC $01
    BNE loc_013634
    LDA $05
    JSR $&code_0134FE
    LDX $03
    BRA loc_013660

  loc_013650:
    INC $05
    LDX $03
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20
    STX $03

  loc_013660:
    DEC $02
    BNE loc_013630
    LDA $05
    REP #$20
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013674 {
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
    JSR $&code_0135F2
    PHA 
    JSR $&code_013615
    XBA 
    PLA 
    XBA 
    PLP 
    PLD 
    RTS 
}

code_01368D {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0008
    TCD 
    TCS 
    LDA $09, S
    SEP #$20
    STA $02
    XBA 
    STA $01
    STX $03
    LDY $0012, X
    TYX 
    JSR $&code_0163FA
    STY $07
    STX $09
    LDA #$12
    SEC 
    SBC $02
    SEC 
    SBC $02
    SEC 
    SBC $02
    SEC 
    SBC $02
    SEC 
    SBC $07
    SEC 
    SBC $09
    STA $05
    LDA $08
    LSR 
    PHA 
    LDA $01
    SEC 
    SBC $01, S
    SEC 
    SBC $0A
    STA $06
    PLA 
    LDX $03
    LDA $07
    ASL 
    ASL 
    PHA 
    LDA $05
    STA $party_record0_state_gate, X
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    ASL 
    STA $party_record0_header_08_09, X
    LDA $08
    ASL 
    ASL 
    PHA 
    LDA $06
    STA $0015, X
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    ASL 
    STA $0009, X
    LDY $0012, X
    TYX 
    LDY $05
    LDA #$00
    JSR $&code_016271
    LDY $03
    LDX $party_record0_state_gate, Y
    PHX 
    LDX $0012, Y
    PLY 
    LDA #$01
    JSR $&bank02_tail.Bank02_FarCall_F3C2
    REP #$20
    TXA 
    LDX $03
    STA $0010, X
    XBA 
    STA $09, S
    TSC 
    CLC 
    ADC #$0008
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013735 [
  #0E   ;00
  #0E   ;01
  #0E   ;02
  #0E   ;03
  #08   ;04
  #15   ;05
  #08   ;06
  #15   ;07
  #08   ;08
  #10   ;09
  #18   ;0A
  #08   ;0B
  #08   ;0C
  #0D   ;0D
  #13   ;0E
  #18   ;0F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.33 Bank $1E display-object scripts"; rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD".

code_013745 {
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
    STY $02
    STA $01
    LDA $02
    DEC 
    ASL 
    ASL 
    REP #$20
    AND #$00FF
    STA $04
    SEP #$20
    STZ $07

  loc_013769:
    STZ $06

  loc_01376B:
    LDA $07
    ASL 
    ASL 
    CLC 
    ADC $06
    PHP 
    SEI 
    XBA 
    LDA #$18
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC $&engine_core.code_0001CB+19
    TAY 
    LDA $06
    AND #$00FF
    CLC 
    ADC $04
    TAX 
    SEP #$20
    LDA $@binary_013735, X
    XBA 
    LDA $07
    TYX 
    LDY $0012, X
    BEQ loc_0137BD
    PHX 
    JSR $&code_01368D
    PLX 
    XBA 
    LDA $0015F3
    INC 
    STA $0015F3
    XBA 
    CMP #$00
    BNE loc_0137BD
    JSR $&code_013A4F

  loc_0137BD:
    LDA $06
    INC 
    STA $06
    CMP $02
    BCC loc_01376B
    LDA $07
    INC 
    STA $07
    CMP $03
    BCC loc_013769
    JSR $&code_01628B
    REP #$20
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

code_0137E0 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    TXA 
    LDX #$0020
    LDY #$0010

  loc_0137F1:
    DEX 
    DEX 
    CMP $@display_objects.display_object_lookup_buckets, X
    BCS loc_0137FC
    DEY 
    BNE loc_0137F1

  loc_0137FC:
    TXA 
    LSR 
    PLP 
    PLD 
    RTS 
}

code_013801 {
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
    LDA #$00
    JSR $&code_014B90
    LDX #$0000
    LDY #$0008

  loc_013818:
    CMP $@display_objects.display_object_lookup, X
    BEQ loc_013824
    BCC loc_013824
    INX 
    DEY 
    BNE loc_013818

  loc_013824:
    TXA 
    AND #$07
    PLP 
    PLD 
    RTS 
}

code_01382A {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    CMP #$80
    BCS loc_013879
    AND #$0F
    STA $01
    JSR $&code_0137E0
    STA $02
    JSR $&code_013801
    CLC 
    ADC $02
    STA $&engine_core.code_000030
    ASL 
    REP #$20
    AND #$00FF
    PHA 
    LDA $01
    AND #$00FF
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$2E
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $01, S
    TAX 
    LDA $@display_objects.display_object_lookup_blocks, X
    PLX 
    TAX 
    SEP #$20
    BRA loc_013887

  loc_013879:
    ASL 
    REP #$20
    AND #$00FF
    TAX 
    LDA $@display_objects.display_object_lookup_words, X
    TAX 
    SEP #$20

  loc_013887:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01388E {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    XBA 
    JSR $&code_01382A
    LDA $01
    JSR $&code_013488
    JSR $&code_013674
    XBA 
    PHA 
    XBA 
    PHA 
    PLY 
    LDA $01
    JSR $&code_013745
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0138C0 {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDY #$0101
    JSR $&code_013420
    JSR $&code_013674
    XBA 
    PHA 
    XBA 
    PHA 
    PLY 
    LDA $01
    JSR $&code_013745
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0138ED {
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
    LDA #$10
    STA $01
    LDX $&engine_core.code_0001CB+19

  loc_013900:
    STX $02
    LDA $party_record0_name_lo, X
    BEQ loc_013932
    LDA $party_record0_name_hi, X
    CLC 
    ADC #$20
    STA $party_record0_name_hi, X
    LDA $party_record0_state_gate, X
    CLC 
    ADC #$04
    STA $party_record0_state_gate, X
    XBA 
    LDA $0015, X
    XBA 
    LDY $0010, X
    PHY 
    LDY $0012, X
    PLX 
    PHX 
    JSR $&bank02_tail.Bank02_FarCall_F2DF
    PLX 
    LDA #$FF
    JSR $&bank02_tail.Bank02_FarCall_F4ED
    LDX $02

  loc_013932:
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20
    DEC $01
    BNE loc_013900
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013948 [
  #7E   ;00
  #02   ;01
  #F4   ;02
  #10   ;03
  #00   ;04
  #E5   ;05
  #02   ;06
  #7D   ;07
  #F5   ;08
  #E9   ;09
  #04   ;0A
  #7F   ;0B
  #FC   ;0C
  #7F   ;0D
  #7F   ;0E
  #E3   ;0F
  #7F   ;10
  #FF   ;11
  #7E   ;12
  #02   ;13
  #F4   ;14
  #20   ;15
  #00   ;16
  #E5   ;17
  #02   ;18
  #7D   ;19
  #F5   ;1A
  #E9   ;1B
  #08   ;1C
  #7F   ;1D
  #FC   ;1E
  #7F   ;1F
  #7F   ;20
  #E3   ;21
  #7F   ;22
  #FF   ;23
  #7E   ;24
  #02   ;25
  #F4   ;26
  #30   ;27
  #00   ;28
  #E5   ;29
  #02   ;2A
  #7D   ;2B
  #F5   ;2C
  #E9   ;2D
  #0C   ;2E
  #7F   ;2F
  #FC   ;30
  #7F   ;31
  #7F   ;32
  #E3   ;33
  #7F   ;34
  #FF   ;35
  #7E   ;36
  #02   ;37
  #F4   ;38
  #10   ;39
  #00   ;3A
  #D5   ;3B
  #02   ;3C
  #7D   ;3D
  #F5   ;3E
  #FF   ;3F
  #7E   ;40
  #02   ;41
  #F4   ;42
  #20   ;43
  #00   ;44
  #D5   ;45
  #02   ;46
  #7D   ;47
  #F5   ;48
  #FF   ;49
  #7E   ;4A
  #02   ;4B
  #F4   ;4C
  #30   ;4D
  #00   ;4E
  #D5   ;4F
  #02   ;50
  #7D   ;51
  #F5   ;52
  #FF   ;53
  #F4   ;54
  #04   ;55
  #00   ;56
  #7D   ;57
  #08   ;58
  #02   ;59
  #7E   ;5A
  #02   ;5B
  #08   ;5C
  #02   ;5D
  #7D   ;5E
  #F5   ;5F
  #F1   ;60
  #00   ;61
  #01   ;62
  #00   ;63
  #00   ;64
  #F0   ;65
  #9C   ;66
  #B9   ;67
  #0E   ;68
  #7D   ;69
  #FF   ;6A
  #00   ;6B
  #01   ;6C
  #00   ;6D
  #00   ;6E
  #F0   ;6F
  #9C   ;70
  #B9   ;71
  #F0   ;72
  #9C   ;73
  #B9   ;74
  #0E   ;75
  #7D   ;76
  #FF   ;77
  #00   ;78
  #01   ;79
  #00   ;7A
  #00   ;7B
  #F0   ;7C
  #9C   ;7D
  #B9   ;7E
  #F0   ;7F
  #9C   ;80
  #B9   ;81
  #F0   ;82
  #9C   ;83
  #B9   ;84
  #0E   ;85
  #7D   ;86
  #FF   ;87
  #40   ;88
  #48   ;89
  #B9   ;8A
  #40   ;8B
  #7E   ;8C
  #B9   ;8D
  #D2   ;8E
  #A9   ;8F
  #B9   ;90
  #F8   ;91
  #FF   ;92
  #40   ;93
  #5A   ;94
  #B9   ;95
  #40   ;96
  #88   ;97
  #B9   ;98
  #D2   ;99
  #B3   ;9A
  #B9   ;9B
  #F8   ;9C
  #FF   ;9D
  #40   ;9E
  #6C   ;9F
  #B9   ;A0
  #40   ;A1
  #92   ;A2
  #B9   ;A3
  #D2   ;A4
  #C0   ;A5
  #B9   ;A6
  #F8   ;A7
  #FF   ;A8
  #00   ;A9
  #00   ;AA
  #D0   ;AB
  #B9   ;AC
  #DB   ;AD
  #B9   ;AE
  #E6   ;AF
  #B9   ;B0
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class"; rs1-baserom RUNBOOK.md "5.33 Bank $1E display-object scripts".

code_0139F9 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA $0015F3
    BEQ loc_013A3D
    LDA #$03
    STA $01
    STZ $02

  loc_013A10:
    JSR $&code_01359A
    CMP #$00
    BNE loc_013A20
    INC $02
    JSR $&code_0138ED
    DEC $01
    BNE loc_013A10

  loc_013A20:
    LDA $02
    BEQ loc_013A48
    ASL 
    REP #$20
    AND #$00FF
    TAX 
    LDA $@binary_013948+A9, X
    TAX 
    LDA #$0002
    SEP #$20
    JSR $&display_object_spawn.code_0106DF
    JSR $&display_object_spawn.code_0108A0
    BRA loc_013A48

  loc_013A3D:
    LDA #$00
    XBA 
    LDA #$00
    JSR $&display_object_spawn.code_010712
    JSR $&display_object_spawn.code_0108A0

  loc_013A48:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013A4F {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STX $01
    LDA $party_record0_name_lo, X
    BIT #$00FF
    BEQ loc_013A94
    AND #$FF00
    STA $party_record0_name_lo, X
    LDA $0012, X
    BEQ loc_013A94
    LDY $party_record0_state_gate, X
    TAX 
    JSR $&code_015D86
    SEP #$20
    LDA $0015F3
    DEC 
    STA $0015F3
    REP #$20
    LDX $01
    STZ $0012, X
    LDA $0010, X
    BEQ loc_013A94
    TAX 
    JSR $&bank02_tail.Bank02_FarCall_F3E9
    LDX $01
    STZ $0010, X

  loc_013A94:
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013A9D [
  #40   ;00
  #A5   ;01
  #BA   ;02
  #40   ;03
  #B0   ;04
  #BA   ;05
  #3E   ;06
  #FF   ;07
  #D3   ;08
  #AB   ;09
  #BA   ;0A
  #F8   ;0B
  #3C   ;0C
  #FF   ;0D
  #E0   ;0E
  #04   ;0F
  #7E   ;10
  #04   ;11
  #FF   ;12
  #7E   ;13
  #02   ;14
  #22   ;15
  #FA   ;16
  #F6   ;17
  #E2   ;18
  #7E   ;19
  #04   ;1A
  #F7   ;1B
  #7E   ;1C
  #04   ;1D
  #FF   ;1E
  #D3   ;1F
  #C3   ;20
  #BA   ;21
  #F8   ;22
  #7E   ;23
  #04   ;24
  #FF   ;25
  #D0   ;26
  #D8   ;27
  #BA   ;28
  #F8   ;29
  #FC   ;2A
  #7F   ;2B
  #40   ;2C
  #F5   ;2D
  #BA   ;2E
  #40   ;2F
  #DA   ;30
  #BA   ;31
  #B8   ;32
  #22   ;33
  #2C   ;34
  #B9   ;35
  #04   ;36
  #7E   ;37
  #04   ;38
  #BA   ;39
  #FF   ;3A
  #0E   ;3B
  #FF   ;3C
  #7E   ;3D
  #C2   ;3E
  #76   ;3F
  #FF   ;40
  #7E   ;41
  #04   ;42
  #76   ;43
  #E0   ;44
  #77   ;45
  #F4   ;46
  #7E   ;47
  #04   ;48
  #77   ;49
  #03   ;4A
  #7E   ;4B
  #04   ;4C
  #77   ;4D
  #03   ;4E
  #7E   ;4F
  #04   ;50
  #77   ;51
  #03   ;52
  #7E   ;53
  #04   ;54
  #77   ;55
  #03   ;56
  #FF   ;57
  #7E   ;58
  #02   ;59
  #BB   ;5A
  #04   ;5B
  #FF   ;5C
]
---------------------------------------------

code_013AFA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX $81E4
    LDY $0012, X
    LDX #$&binary_013A9D
    CPY #$0000
    BEQ loc_013B29
    LDA $0002, Y
    CMP #$FE
    BCC loc_013B29
    LDX #$&binary_013A9D+1F

  loc_013B29:
    LDA #$^binary_013A9D
    XBA 
    LDA #$00
    XBA 
    JSR $&display_object_spawn.code_0106DF
    JSR $&display_object_spawn.code_0108A0
    LDA #$10
    STA $01
    STZ $04
    LDY $81E4

  loc_013B3E:
    STY $02
    LDX $0010, Y
    BEQ loc_013B54
    JSR $&bank02_tail.Bank02_FarCall_F42A
    CPX #$0000
    BNE loc_013B54
    INC $04
    LDX $02
    JSR $&code_013A4F

  loc_013B54:
    LDY $02
    CLC 
    REP #$20
    TYA 
    ADC #$0018
    TAY 
    SEP #$20
    DEC $01
    BNE loc_013B3E
    LDA $04
    BEQ loc_013B6E
    JSR $&code_01628B
    JSR $&code_0139F9

  loc_013B6E:
    PLB 
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_013B78 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    LDA #$0010
    STA $01
    TXY 
    LDX $81E4

  loc_013B95:
    TYA 
    CMP $0010, X
    BEQ loc_013BA8
    CLC 
    TXA 
    ADC #$0018
    TAX 
    DEC $01
    BNE loc_013B95
    LDX #$0000

  loc_013BA8:
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00bbb2 {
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
    LDY $0012, X
    PHY 
    LDY $0014, X
    PLX 
    JSR $&FUN_00e6eb
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013BD4 {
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
    LDY $0012, X
    PHY 
    LDY $0014, X
    PLX 
    JSR $&binary_01673B
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

FUN_00bbf6 {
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
    LDY $0012, X
    PHY 
    LDY $0014, X
    PLX 
    JSR $&FUN_00e790
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013C18 {
    JSR $&code_013C1C
    RTL 
}
---------------------------------------------

code_013C1C {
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
    LDA #$00B4
    STA $L_VTIMEL
    SEP #$20
    INC $8026
    LDA $802A
    ORA #$20
    STA $802A
    STA $L_NMITIMEN
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013C4D {
    JSR $&code_013C51
    RTL 
}
---------------------------------------------

code_013C51 {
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
    LDA $8026
    BEQ loc_013C6E
    DEC $8026
    BNE loc_013C81

  loc_013C6E:
    REP #$20
    STZ $8024
    SEP #$20
    LDA $802A
    AND #$DF
    STA $802A
    STA $L_NMITIMEN

  loc_013C81:
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013C85 {
    JSR $&code_013C89
    RTL 
}

code_013C89 {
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
    STZ $8024
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Controlled one-shot probes"; rs1-baserom RUNBOOK.md "5.22.4 Upper-half opcodes and the bank-9 scroll/tile-row API"; docs/reference/rs1-bank09-scroll-tilemap-api.md "Indexed context endpoints called by $D8".

code_013CA5 {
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
    JSL $@engine_core.code_000003
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_IrqFrameHandler {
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
    PHA 
    PHX 
    PHY 
    SEP #$20
    LDA $8028
    BNE loc_013CE5
    JSR $&display_object_actor_ops.Bank02_FarCall_D1D5
    JSR $&Bank02_FarCall_DC15

  loc_013CE5:
    INC $8024
    JSR $&code_013CA5
    JSR $&FUN_00c390
    JSR $&display_object_actor_ops.Bank02_FarCall_D351
    LDA $L_TIMEUP
    REP #$20
    PLY 
    PLX 
    PLA 
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_BCFE {
    JSR $&code_013D02
    RTL 
}

code_013D02 {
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
    INC $8028
    JSR $&Bank02_FarCall_DCEE
    DEC $8028
    LDA $0019A0
    BEQ loc_013D32
    STZ $8024
    JSR $&Bank02_FarCall_DC15
    JSR $&display_object_actor_ops.Bank02_FarCall_D1D5
    JSR $&display_object_actor_ops.Bank02_FarCall_D351
    BRA loc_013D3A

  loc_013D32:
    LDA $8024
    BEQ loc_013D32
    DEC $8024

  loc_013D3A:
    PLB 
    PLP 
    PLD 
    RTS 
}

code_013D3E {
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
    JSR $&code_0141E0
    LDA #$01
    STA $8020
    JSR $&Bank02_EventRankReader
    JSR $&code_014066
    PLB 
    PLP 
    PLD 
    RTS 
}

code_013D63 {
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
    JSR $&code_0141E0
    LDA #$01
    STA $8020
    JSR $&Bank02_EventRankReader
    JSR $&code_014140
    PLB 
    PLP 
    PLD 
    RTS 
}

code_013D88 {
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
    JSR $&code_0141E0
    LDA #$01
    STA $8020
    JSR $&code_013F5F
    JSR $&code_014066
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_013DAD [
  #EE   ;00
  #D9   ;01
  #D8   ;02
  #F0   ;03
  #2C   ;04
  #1E   ;05
  #7E   ;06
  #3C   ;07
  #DA   ;08
  #FF   ;09
  #7D   ;0A
  #DB   ;0B
  #2E   ;0C
  #DC   ;0D
  #2F   ;0E
  #7D   ;0F
  #FF   ;10
  #7D   ;11
  #DB   ;12
  #30   ;13
  #DC   ;14
  #31   ;15
  #7D   ;16
  #FF   ;17
  #7D   ;18
  #DB   ;19
  #32   ;1A
  #DC   ;1B
  #33   ;1C
  #7D   ;1D
  #FF   ;1E
  #7D   ;1F
  #DB   ;20
  #34   ;21
  #DC   ;22
  #35   ;23
  #7D   ;24
  #FF   ;25
  #7D   ;26
  #DB   ;27
  #36   ;28
  #DC   ;29
  #37   ;2A
  #7D   ;2B
  #FF   ;2C
  #7D   ;2D
  #DB   ;2E
  #38   ;2F
  #DC   ;30
  #39   ;31
  #7D   ;32
  #FF   ;33
  #7D   ;34
  #DB   ;35
  #3A   ;36
  #DC   ;37
  #3B   ;38
  #7D   ;39
  #FF   ;3A
  #7D   ;3B
  #DB   ;3C
  #3C   ;3D
  #DC   ;3E
  #3D   ;3F
  #7D   ;40
  #FF   ;41
  #7D   ;42
  #DB   ;43
  #3E   ;44
  #DC   ;45
  #3F   ;46
  #7D   ;47
  #FF   ;48
  #7D   ;49
  #DB   ;4A
  #40   ;4B
  #DC   ;4C
  #41   ;4D
  #7D   ;4E
  #FF   ;4F
  #7D   ;50
  #DB   ;51
  #42   ;52
  #DC   ;53
  #43   ;54
  #7D   ;55
  #FF   ;56
  #7D   ;57
  #DB   ;58
  #44   ;59
  #DC   ;5A
  #45   ;5B
  #7D   ;5C
  #FF   ;5D
  #7D   ;5E
  #DB   ;5F
  #46   ;60
  #DC   ;61
  #47   ;62
  #7D   ;63
  #FF   ;64
  #7D   ;65
  #DB   ;66
  #48   ;67
  #DC   ;68
  #49   ;69
  #7D   ;6A
  #FF   ;6B
  #7D   ;6C
  #DB   ;6D
  #50   ;6E
  #DC   ;6F
  #51   ;70
  #7D   ;71
  #FF   ;72
  #7D   ;73
  #DB   ;74
  #52   ;75
  #DC   ;76
  #53   ;77
  #7D   ;78
  #FF   ;79
  #7D   ;7A
  #DB   ;7B
  #54   ;7C
  #DC   ;7D
  #55   ;7E
  #7D   ;7F
  #FF   ;80
  #7D   ;81
  #DB   ;82
  #56   ;83
  #DC   ;84
  #57   ;85
  #7D   ;86
  #FF   ;87
  #7D   ;88
  #DB   ;89
  #58   ;8A
  #DC   ;8B
  #59   ;8C
  #7D   ;8D
  #FF   ;8E
  #7D   ;8F
  #DB   ;90
  #5A   ;91
  #DC   ;92
  #5B   ;93
  #7D   ;94
  #FF   ;95
  #43   ;96
  #BE   ;97
  #B7   ;98
  #BD   ;99
  #BE   ;9A
  #BD   ;9B
  #C5   ;9C
  #BD   ;9D
  #CC   ;9E
  #BD   ;9F
  #D3   ;A0
  #BD   ;A1
  #DA   ;A2
  #BD   ;A3
  #E1   ;A4
  #BD   ;A5
  #E8   ;A6
  #BD   ;A7
  #EF   ;A8
  #BD   ;A9
  #F6   ;AA
  #BD   ;AB
  #FD   ;AC
  #BD   ;AD
  #04   ;AE
  #BE   ;AF
  #0B   ;B0
  #BE   ;B1
  #12   ;B2
  #BE   ;B3
  #19   ;B4
  #BE   ;B5
  #20   ;B6
  #BE   ;B7
  #27   ;B8
  #BE   ;B9
  #2E   ;BA
  #BE   ;BB
  #35   ;BC
  #BE   ;BD
  #3C   ;BE
  #BE   ;BF
]

code_013E6D {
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
    LDA #$02
    TSB $8020
    LDA #$02
    STA $0016CD
    JSR $&code_013C1C
    JSR $&code_016895
    LDA $81E6
    BNE loc_013EA3
    LDX #$&binary_013DAD
    LDA #$10
    XBA 
    LDA #$^binary_013DAD
    JSR $&display_object_spawn.code_0106DF
    BRA loc_013EB7

  loc_013EA3:
    ASL 
    REP #$20
    AND #$00FF
    TAX 
    LDA $@binary_013DAD+96, X
    TAX 
    LDA #$0002
    JSR $&display_object_spawn.code_0106DF
    SEP #$20

  loc_013EB7:
    JSR $&display_object_spawn.code_0108A0
    JSR $&code_013D02
    JSR $&code_013D02
    INC $81E6
    JSR $&display_object_sprites.code_01691C
    JSR $&code_013C51
    LDA #$01
    STA $0016CD
    LDA #$02
    TRB $8020
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The event rank at $7E:1125"; rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

Bank02_EventRankReader {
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
    JSR $&display_object_actor_ops.code_012AC2
    LDX #$8264
    SEC 
    REP #$20
    TXA 
    SBC #$8000
    TAX 
    SEP #$20
    JSR $&display_object_spawn.code_010060
    JSR $&display_object_actor_ops.Bank02_FarCall_CFE7
    JSR $&Bank02_FarCall_DDA1
    JSR $&display_object_actor_ops.Bank02_FarCall_CB14
    JSR $&Bank02_FarCall_D95E
    JSR $&display_object_actor_ops.Bank02_FarCall_C000
    JSR $&display_object_spawn.code_0101CC
    JSR $&code_0132FB
    JSR $&Bank02_FarCall_E071
    JSR $&code_014C02
    JSR $&Bank02_FarCall_D40A
    JSR $&bank02_tail.Bank02_FarCall_EF4E
    LDA $0015FF
    XBA 
    LDA $0015FE
    TAX 
    LDA $0015FD
    AND #$1F
    JSR $&display_object_actor_ops.Bank02_FarCall_C6C6
    JSR $&display_object_actor_ops.Bank02_FarCall_C736
    REP #$20
    LDA $L_event_rank
    TAX 
    SEP #$20
    XBA 
    LDA $0015F0
    XBA 
    LDA $0015FC
    JSR $&code_01388E
    LDA $0015FB
    XBA 
    LDA $00119D
    XBA 
    JSR $&code_012F42
    JSR $&code_01325B
    PLB 
    PLP 
    PLD 
    RTS 
}

code_013F5F {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    JSR $&display_object_actor_ops.code_012AC2
    LDX #$8264
    SEC 
    REP #$20
    TXA 
    SBC #$8000
    TAX 
    SEP #$20
    JSR $&display_object_spawn.code_010060
    JSR $&display_object_actor_ops.Bank02_FarCall_CFE7
    JSR $&Bank02_FarCall_DDA1
    JSR $&display_object_actor_ops.Bank02_FarCall_CB14
    JSR $&Bank02_FarCall_D95E
    JSR $&display_object_actor_ops.Bank02_FarCall_C000
    JSR $&display_object_spawn.code_0101CC
    JSR $&code_0132FB
    JSR $&Bank02_FarCall_E071
    JSR $&code_014C02
    JSR $&Bank02_FarCall_D40A
    JSR $&bank02_tail.Bank02_FarCall_EF4E
    LDA $0015FF
    XBA 
    LDA $0015FE
    TAX 
    LDA $0015FD
    AND #$1F
    JSR $&display_object_actor_ops.Bank02_FarCall_C6C6
    JSR $&display_object_actor_ops.Bank02_FarCall_C736
    LDA $L_event_rank
    XBA 
    LDA $0015FC
    JSR $&code_0138C0
    LDA $0015FB
    XBA 
    LDA $00119D
    XBA 
    JSR $&code_012F42
    LDA #$06
    STA $01
    LDX #$6016
    STX $02

  loc_013FDE:
    LDY #$0010
    LDA #$63
    JSR $&code_014789
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0100
    TAX 
    SEP #$20
    STX $02
    DEC $01
    BNE loc_013FDE
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014001 {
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
    LDA #$00
    STA $0016CD
    JSR $&code_013C51
    STZ $8020
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014024 [
  #D0   ;00
  #50   ;01
  #C0   ;02
  #E7   ;03
  #A0   ;04
  #F8   ;05
  #77   ;06
  #F0   ;07
  #7D   ;08
  #D0   ;09
  #55   ;0A
  #C0   ;0B
  #F4   ;0C
  #0E   ;0D
  #00   ;0E
  #E5   ;0F
  #0A   ;10
  #77   ;11
  #02   ;12
  #7D   ;13
  #F5   ;14
  #E5   ;15
  #08   ;16
  #77   ;17
  #01   ;18
  #7D   ;19
  #E5   ;1A
  #06   ;1B
  #77   ;1C
  #01   ;1D
  #7D   ;1E
  #E5   ;1F
  #04   ;20
  #77   ;21
  #01   ;22
  #7D   ;23
  #E5   ;24
  #02   ;25
  #77   ;26
  #01   ;27
  #F8   ;28
  #7E   ;29
  #04   ;2A
  #FF   ;2B
  #0E   ;2C
  #05   ;2D
  #84   ;2E
  #7D   ;2F
  #FF   ;30
  #F4   ;31
  #0F   ;32
  #00   ;33
  #07   ;34
  #08   ;35
  #7D   ;36
  #F5   ;37
  #07   ;38
  #06   ;39
  #7D   ;3A
  #07   ;3B
  #04   ;3C
  #7D   ;3D
  #07   ;3E
  #02   ;3F
  #7D   ;40
  #FF   ;41
]
---------------------------------------------

code_014066 {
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
    JSR $&code_013D02
    LDA #$00
    STA $0019A0
    LDA #$81
    STA $L_NMITIMEN
    STA $802A
    LDA #$00
    STA $L_INIDISP
    JSR $&code_013C1C
    JSR $&code_016895
    LDA #$00
    STA $0016CD
    LDA #$02
    TSB $8020
    LDA #$03
    JSR $&display_object_actor_ops.Bank02_FarCall_D056
    LDA #$01
    STA $0000, X
    LDA #$^battle_obj_tiles_c000
    STA $0004, X
    REP #$20
    LDA #$&battle_obj_tiles_c000
    STA $0002, X
    LDA #$0500
    STA $0005, X
    LDA #$6800
    STA $000C, X
    SEP #$20
    JSR $&display_object_actor_ops.Bank02_FarCall_D0B8
    LDX #$&binary_014024
    LDA #$^binary_014024
    XBA 
    LDA #$00
    XBA 
    JSR $&display_object_spawn.code_0106DF
    JSR $&display_object_spawn.code_0108A0
    JSR $&code_013D02
    JSR $&code_013D02
    JSR $&code_013D02
    LDA #$01
    STA $0016CD
    LDA #$02
    TRB $8020
    JSR $&display_object_sprites.code_01691C
    JSR $&code_013C51
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0140EF [
  #D0   ;00
  #1B   ;01
  #C1   ;02
  #C7   ;03
  #80   ;04
  #C7   ;05
  #80   ;06
  #E7   ;07
  #80   ;08
  #E7   ;09
  #80   ;0A
  #F8   ;0B
  #77   ;0C
  #F0   ;0D
  #7D   ;0E
  #D0   ;0F
  #20   ;10
  #C1   ;11
  #F4   ;12
  #10   ;13
  #00   ;14
  #77   ;15
  #01   ;16
  #7D   ;17
  #F5   ;18
  #F8   ;19
  #7E   ;1A
  #3C   ;1B
  #D0   ;1C
  #31   ;1D
  #C1   ;1E
  #F4   ;1F
  #00   ;20
  #01   ;21
  #7D   ;22
  #C5   ;23
  #01   ;24
  #E5   ;25
  #01   ;26
  #7D   ;27
  #F5   ;28
  #7D   ;29
  #7D   ;2A
  #FF   ;2B
  #0E   ;2C
  #05   ;2D
  #84   ;2E
  #7D   ;2F
  #FF   ;30
  #F4   ;31
  #0F   ;32
  #00   ;33
  #07   ;34
  #08   ;35
  #7D   ;36
  #F5   ;37
  #07   ;38
  #06   ;39
  #7D   ;3A
  #07   ;3B
  #04   ;3C
  #7D   ;3D
  #07   ;3E
  #02   ;3F
  #7D   ;40
  #FF   ;41
  #F4   ;42
  #20   ;43
  #00   ;44
  #7E   ;45
  #04   ;46
  #08   ;47
  #02   ;48
  #7E   ;49
  #08   ;4A
  #08   ;4B
  #02   ;4C
  #7E   ;4D
  #04   ;4E
  #F5   ;4F
  #FF   ;50
]
---------------------------------------------

code_014140 {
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
    LDA #$41
    STA $L_BG1SC
    JSR $&display_object_actor_ops.Bank02_FarCall_C77D
    LDX #$2BE0
    LDA #$1F
    JSR $&display_object_actor_ops.Bank02_FarCall_C6C6
    JSR $&display_object_actor_ops.Bank02_FarCall_C736
    JSR $&code_013D02
    LDA #$00
    STA $0019A0
    LDA #$81
    STA $L_NMITIMEN
    STA $802A
    LDA #$00
    STA $L_INIDISP
    JSR $&code_013C1C
    JSR $&code_016895
    LDA #$00
    STA $0016CD
    LDA #$02
    TSB $8020
    LDA #$03
    JSR $&display_object_actor_ops.Bank02_FarCall_D056
    LDA #$01
    STA $0000, X
    LDA #$^battle_obj_tiles_c000
    STA $0004, X
    REP #$20
    LDA #$&battle_obj_tiles_c000
    STA $0002, X
    LDA #$0500
    STA $0005, X
    LDA #$6800
    STA $000C, X
    SEP #$20
    JSR $&display_object_actor_ops.Bank02_FarCall_D0B8
    LDX #$&binary_0140EF
    LDA #$^binary_0140EF
    XBA 
    LDA #$00
    XBA 
    JSR $&display_object_spawn.code_0106DF
    JSR $&display_object_spawn.code_0108A0
    JSR $&code_013D02
    JSR $&code_013D02
    JSR $&code_013D02
    LDA #$01
    STA $0016CD
    LDA #$02
    TRB $8020
    JSR $&display_object_sprites.code_01691C
    JSR $&code_013C51
    STZ $81E6
    PLP 
    PLD 
    RTS 
}

code_0141E0 {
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
    JSR $&code_013CA5
    LDA #$01
    STA $L_NMITIMEN
    STA $802A
    LDA #$80
    STA $L_INIDISP
    LDA #$FF
    STA $0019A0
    LDA #$00
    STA $L_HDMAEN
    JSR $&code_014262
    LDA #$00
    STA $L_HDMAEN
    LDA #$17
    STA $L_TM
    LDA #$02
    STA $L_TS
    LDA #$02
    STA $L_CGWSEL
    LDA #$43
    STA $L_CGADSUB
    LDA #$E0
    STA $L_COLDATA
    LDA #$01
    STA $L_BGMODE
    LDA #$49
    STA $L_BG2SC
    LDA #$00
    STA $L_BG1HOFS
    STA $L_BG1HOFS
    STA $L_BG1VOFS
    STA $L_BG1VOFS
    STA $L_BG2HOFS
    STA $L_BG2HOFS
    STA $L_BG2VOFS
    STA $L_BG2VOFS
    PLP 
    PLD 
    RTS 
}

code_014262 {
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
    JSL $@engine_core.code_001827
    PLB 
    PLP 
    PLD 
    RTS 
}

code_01427D {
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
    LDA #$02
    TSB $8020
    JSR $&code_013C1C
    JSR $&code_016895
    JSR $&code_013AFA
    JSR $&code_01325B
    JSR $&code_013D02
    JSR $&display_object_sprites.code_01691C
    JSR $&code_013C51
    LDA #$02
    TRB $8020
    PLB 
    PLP 
    PLD 
    RTS 
}

code_0142B3 {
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
    JSR $&display_object_actor_ops.code_012C04
    LDA #$00
    JSR $&code_014B90
    PLB 
    PLP 
    PLD 
    RTS 
}

code_0142D2 {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX #$8264
    SEC 
    REP #$20
    TXA 
    SBC #$8000
    TAX 
    SEP #$20
    JSR $&display_object_spawn.code_010060
    JSR $&display_object_actor_ops.Bank02_FarCall_CFE7
    LDA #$81
    STA $802A
    JSR $&code_013C1C
    JSR $&Bank02_FarCall_D95E
    JSR $&display_object_actor_ops.Bank02_FarCall_CB14
    JSR $&Bank02_FarCall_DDA1
    JSR $&Bank02_FarCall_E071
    JSR $&code_013D02
    JSR $&code_013C51
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01431B {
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
    PHA 
    JSR $&code_013C1C
    PLA 
    JSR $&Bank02_FarCall_E406
    PHX 
    JSR $&code_013D02
    JSR $&code_013D02
    JSR $&code_013C51
    PLX 
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014347 {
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
    PHX 
    JSR $&code_013C1C
    PLX 
    JSR $&FUN_00c55b
    JSR $&code_013C51
    PLB 
    PLP 
    PLD 
    RTS 
}

code_01436B {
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
    JSR $&code_013C1C
    JSR $&code_013D02
    JSR $&code_013D02
    JSR $&code_013C51
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

FUN_00c390 {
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
    AND #$02
    BEQ loc_0143B3
    JSR $&FUN_00e5a2
    JSR $&display_object_actor_ops.Bank02_FarCall_C9BB
    JSR $&display_object_actor_ops.Bank02_DisplayObject_CommitDisplayShadows

  loc_0143B3:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_FarCall_D40A {
    JSL $@tilemap_transfer.Bank09_Thunk_D40A
    RTS 
}
---------------------------------------------

binary_0143BC {
    JSL $@tilemap_transfer.Bank09_Thunk_D46C
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)"; rs1-baserom RUNBOOK.md "Banks 4 and 9".

FUN_00c3c1 {
    JSL $@sprite_windows.Bank09_Thunk_D650
    RTS 
}

FUN_00c3c6 {
    JSL $@sprite_windows.Bank09_Thunk_D6F7
    RTS 
}

FUN_00c3cb {
    JSL $@sprite_windows.Bank09_Thunk_D828
    RTS 
}

FUN_00c3d0 {
    JSL $@sprite_windows.Bank09_Thunk_D8A1
    RTS 
}

FUN_00c3d5 {
    JSL $@sprite_windows.Bank09_Thunk_D8C2
    RTS 
}

FUN_00c3da {
    JSL $@sprite_windows.Bank09_Thunk_D8E9
    RTS 
}

FUN_00c3df {
    JSL $@sprite_windows.Bank09_Thunk_D910
    RTS 
}

FUN_00c3e4 {
    JSL $@sprite_windows.Bank09_Thunk_D937
    RTS 
}

Bank02_FarCall_D95E {
    JSL $@sprite_windows.Bank09_Thunk_D95E
    RTS 
}

Bank02_FarCall_DCEE {
    JSL $@sprite_windows.Bank09_Thunk_DCEE
    RTS 
}

Bank02_FarCall_DC71 {
    JSL $@sprite_windows.Bank09_Thunk_DC71
    RTS 
}

Bank02_FarCall_DC15 {
    JSL $@sprite_windows.Bank09_Thunk_DC15
    RTS 
}

FUN_00c3fd {
    JSL $@sprite_windows.Bank09_Thunk_DBED
    RTS 
}

FUN_00c402 {
    JSL $@sprite_windows.Bank09_Thunk_DBCF
    RTS 
}

Bank02_FarCall_DB90 {
    JSL $@sprite_windows.Bank09_Thunk_DB90
    RTS 
}
---------------------------------------------

binary_01440C {
    JSL $@sprite_windows.Bank09_Thunk_DB54
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

FUN_00c411 {
    JSL $@sprite_windows.Bank09_Thunk_DB2C
    RTS 
}
---------------------------------------------

binary_014416 {
    JSL $@sprite_windows.Bank09_Thunk_D9D4
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 4 and 9".

code_01441B {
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
    ASL 
    ROL $01
    ASL 
    ROL $01
    ASL 
    ROL $02
    ASL 
    ROL $02
    ASL 
    ROL $01
    ASL 
    ROL $02
    ASL 
    ROL $01
    ASL 
    ROL $02
    LDA $01
    ASL 
    ASL 
    ASL 
    ASL 
    STA $01
    LDA $02
    AND #$0F
    ORA $01
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C455 {
    JSR $&code_014459
    RTL 
}

code_014459 {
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
    ASL 
    ASL 
    ASL 
    ASL 
    AND $01
    STA $02
    LDA $01
    ASL 
    ASL 
    ASL 
    ASL 
    EOR #$F0
    AND $01
    STA $03
    LDA $01
    ASL 
    ASL 
    ASL 
    ASL 
    EOR #$FF
    AND $0001, X
    EOR $03
    ORA $02
    STA $03
    EOR $0001, X
    XBA 
    LDA $03
    STA $0001, X
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_01449D {
    JSR $&code_0144A1
    RTL 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Nested helpers (9)"; docs/reference/rs1-bank09-display-object-farcalls.md "Reverse bank-2 targets"; rs1-baserom RUNBOOK.md "The event rank at $7E:1125"; rs1-baserom RUNBOOK.md "5.22 The $7F display-object pool and its spawn/free routines".

code_0144A1 {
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
    LDA $0003, X
    BEQ loc_0144BC
    DEC $0003, X

  loc_0144BC:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C4C0 {
    JSR $&code_0144C4
    RTL 
}

code_0144C4 {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $02
    STZ $03
    XBA 
    STA $01

  loc_0144DE:
    LDA $0000, X
    BEQ loc_0144F3
    CLC 
    REP #$20
    TXA 
    ADC $02
    TAX 
    SEP #$20
    DEC $01
    BNE loc_0144DE
    LDX #$0000

  loc_0144F3:
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00c4fc {
    JSL $@sprite_windows.Bank09_Thunk_E046
    RTS 
}

Bank02_FarCall_DDA1 {
    JSL $@sprite_windows.Bank09_Thunk_DDA1
    RTS 
}
---------------------------------------------

binary_014506 {
    JSL $@sprite_windows.Bank09_Thunk_DDE7
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

Bank02_FarCall_DE09 {
    JSL $@sprite_windows.Bank09_Thunk_DE09
    RTS 
}

Bank02_FarCall_DE88 {
    JSL $@sprite_windows.Bank09_Thunk_DE88
    RTS 
}

Bank02_FarCall_DEAB {
    JSL $@sprite_windows.Bank09_Thunk_DEAB
    RTS 
}

Bank02_FarCall_DF00 {
    JSL $@sprite_windows.Bank09_Thunk_DF00
    RTS 
}

FUN_00c51f {
    JSL $@sprite_windows.Bank09_Thunk_DF63
    RTS 
}

FUN_00c524 {
    JSL $@sprite_windows.Bank09_Thunk_DFB5
    RTS 
}

Bank02_FarCall_DFF2 {
    JSL $@sprite_windows.Bank09_Thunk_DFF2
    RTS 
}

FUN_00c52e {
    JSL $@sprite_windows.Bank09_Thunk_E01C
    RTS 
}

Bank02_FarCall_E071 {
    JSL $@sprite_windows.Bank09_Thunk_E071
    RTS 
}
---------------------------------------------

binary_014538 {
    JSL $@sprite_windows.Bank09_Thunk_E0A2
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 4 and 9"; docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

FUN_00c53d {
    JSL $@sprite_windows.Bank09_Thunk_E373
    RTS 
}

Bank02_FarCall_E406 {
    JSL $@sprite_windows.Bank09_Thunk_E406
    RTS 
}

FUN_00c547 {
    JSL $@sprite_windows.Bank09_Thunk_E72A
    RTS 
}

Bank02_FarCall_E7A9 {
    JSL $@sprite_windows.Bank09_Thunk_E7A9
    RTS 
}
---------------------------------------------

binary_014551 {
    JSL $@sprite_windows.Bank09_Thunk_E818
    RTS 
}

code_014556 {
    JSL $@sprite_windows.Bank09_Thunk_E83E
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

FUN_00c55b {
    JSL $@sprite_windows.Bank09_Thunk_E863
    RTS 
}

FUN_00c560 {
    JSL $@sprite_windows.Bank09_Thunk_E8C4
    RTS 
}

FUN_00c565 {
    JSL $@sprite_windows.Bank09_Thunk_E47C
    RTS 
}

Bank02_FarCall_E939 {
    JSL $@sprite_windows.Bank09_Thunk_E939
    RTS 
}

FUN_00c56f {
    JSL $@sprite_windows.Bank09_Thunk_E976
    RTS 
}

FUN_00c574 {
    JSL $@sprite_windows.Bank09_Thunk_E9BE
    RTS 
}

FUN_00c579 {
    JSL $@sprite_windows.Bank09_Thunk_E9FF
    RTS 
}

FUN_00c57e {
    JSL $@sprite_windows.Bank09_Thunk_EA62
    RTS 
}

FUN_00c583 {
    JSL $@sprite_windows.Bank09_Thunk_EAB3
    RTS 
}

Bank02_FarCall_EAF1 {
    JSL $@sprite_windows.Bank09_Thunk_EAF1
    RTS 
}

Bank02_FarCall_EB19 {
    JSL $@sprite_windows.Bank09_Thunk_EB19
    RTS 
}

FUN_00c592 {
    JSL $@sprite_windows.Bank09_Thunk_EB41
    RTS 
}

FUN_00c597 {
    JSL $@sprite_windows.Bank09_Thunk_EB6B
    RTS 
}

FUN_00c59c {
    JSL $@sprite_windows.Bank09_Thunk_EB95
    RTS 
}

FUN_00c5a1 {
    JSL $@sprite_windows.Bank09_Thunk_EBBF
    RTS 
}
---------------------------------------------

binary_0145A6 {
    JSL $@sprite_windows.Bank09_Thunk_EC02
    RTS 
}

code_0145AB {
    JSL $@sprite_windows.Bank09_Thunk_EC37
    RTS 
}

code_0145B0 {
    JSL $@sprite_windows.Bank09_Thunk_EC6A
    RTS 
}

code_0145B5 {
    JSL $@sprite_windows.Bank09_Thunk_EC9E
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

FUN_00c5ba {
    JSL $@sprite_windows.Bank09_Thunk_ECD1
    RTS 
}

FUN_00c5bf {
    JSL $@sprite_windows.Bank09_Thunk_EE62
    RTS 
}

FUN_00c5c4 {
    JSL $@sprite_windows.Bank09_Thunk_EE9C
    RTS 
}
---------------------------------------------

binary_0145C9 {
    JSR $&code_0145CD
    RTL 
}
---------------------------------------------

code_0145CD {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    STX $01
    LDX #$0010

  loc_0145E0:
    ASL $01
    ROR $03
    DEX 
    BNE loc_0145E0
    LDX $03
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0145F4 {
    JSR $&code_0145F8
    RTL 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Reverse bank-2 targets"; rs1-baserom RUNBOOK.md "The event rank at $7E:1125"; rs1-baserom RUNBOOK.md "5.22.4 Upper-half opcodes and the bank-9 scroll/tile-row API"; docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

code_0145F8 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    LDX #$0000
    STA $01
    STZ $02
    XBA 
    SEC 
    SBC $01
    BEQ loc_014632
    STA $03
    STZ $04
    REP #$20
    LDA #$0000

  loc_01461E:
    SEC 
    ROL 
    DEC $03
    BNE loc_01461E
    INC $01
    DEC $01
    BEQ loc_01462F

  loc_01462A:
    ASL 
    DEC $01
    BNE loc_01462A

  loc_01462F:
    TAX 
    SEP #$20

  loc_014632:
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C63B {
    JSR $&Bank02_IntegerSqrt16
    RTL 
}

Bank02_IntegerSqrt16 {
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
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    REP #$20
    SEI 
    TXA 
    BEQ loc_014682
    LSR 
    BNE loc_014660
    LDA #$0001
    BRA loc_014682

  loc_014660:
    STA $WRDIVL
    SEP #$20
    LDA #$FF
    STA $WRDIVB
    STA $01
    NOP 
    NOP 
    NOP 

  loc_01466F:
    NOP 
    NOP 
    NOP 
    STA $01
    LSR 
    CLC 
    ADC $RDDIVL
    STA $WRDIVB
    CMP $01
    BCC loc_01466F
    REP #$20

  loc_014682:
    PHA 
    LDA $7F8028
    INC 
    STA $7F8028
    PLA 
    PLB 
    SEP #$20
    STA $01, S
    PLA 
    PLP 
    PLD 
    PHA 
    LDA $7F8028
    DEC 
    STA $7F8028
    PLA 
    RTS 
}

Bank02_Thunk_C6A1 {
    JSR $&code_0146A5
    RTL 
}

code_0146A5 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$000F
    TAX 
    LDA #$0001
    CPX #$0000
    BEQ loc_0146BF

  loc_0146BB:
    ASL 
    DEX 
    BNE loc_0146BB

  loc_0146BF:
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C6C3 {
    JSR $&Bank02_HighBitIndex16
    RTL 
}

Bank02_HighBitIndex16 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    TXA 
    LDX #$0010

  loc_0146D5:
    ASL 
    BCS loc_0146E0
    DEX 
    BNE loc_0146D5
    LDA #$00FF
    BRA loc_0146E2

  loc_0146E0:
    TXA 
    DEC 

  loc_0146E2:
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0146E5 [
  #00   ;00
  #20   ;01
  #EA   ;02
  #C6   ;03
  #6B   ;04
  #0B   ;05
  #08   ;06
  #C2   ;07
  #20   ;08
  #48   ;09
  #3B   ;0A
  #38   ;0B
  #E9   ;0C
  #03   ;0D
  #00   ;0E
  #5B   ;0F
  #1B   ;10
  #A3   ;11
  #04   ;12
  #E2   ;13
  #20   ;14
  #86   ;15
  #02   ;16
  #84   ;17
  #04   ;18
  #A5   ;19
  #05   ;1A
  #4A   ;1B
  #4A   ;1C
  #4A   ;1D
  #4A   ;1E
  #F0   ;1F
  #43   ;20
  #85   ;21
  #01   ;22
  #A9   ;23
  #05   ;24
  #20   ;25
  #E9   ;26
  #AA   ;27
  #A9   ;28
  #08   ;29
  #9D   ;2A
  #00   ;2B
  #00   ;2C
  #A9   ;2D
  #7F   ;2E
  #9D   ;2F
  #04   ;30
  #00   ;31
  #A9   ;32
  #02   ;33
  #9D   ;34
  #0E   ;35
  #00   ;36
  #C2   ;37
  #20   ;38
  #A9   ;39
  #00   ;3A
  #10   ;3B
  #9D   ;3C
  #05   ;3D
  #00   ;3E
  #A5   ;3F
  #02   ;40
  #9D   ;41
  #02   ;42
  #00   ;43
  #A9   ;44
  #E5   ;45
  #C6   ;46
  #9D   ;47
  #0C   ;48
  #00   ;49
  #20   ;4A
  #F3   ;4B
  #AA   ;4C
  #A5   ;4D
  #02   ;4E
  #18   ;4F
  #69   ;50
  #00   ;51
  #10   ;52
  #AA   ;53
  #86   ;54
  #02   ;55
  #E2   ;56
  #20   ;57
  #C6   ;58
  #01   ;59
  #D0   ;5A
  #C7   ;5B
  #A5   ;5C
  #05   ;5D
  #29   ;5E
  #0F   ;5F
  #F0   ;60
  #2D   ;61
  #85   ;62
  #05   ;63
  #A9   ;64
  #05   ;65
  #20   ;66
  #E9   ;67
  #AA   ;68
  #A9   ;69
  #08   ;6A
  #9D   ;6B
  #00   ;6C
  #00   ;6D
  #A9   ;6E
  #7F   ;6F
  #9D   ;70
  #04   ;71
  #00   ;72
  #A9   ;73
  #02   ;74
  #9D   ;75
  #0E   ;76
  #00   ;77
  #C2   ;78
  #20   ;79
  #A5   ;7A
  #04   ;7B
  #9D   ;7C
  #05   ;7D
  #00   ;7E
  #A5   ;7F
  #02   ;80
  #9D   ;81
  #02   ;82
  #00   ;83
  #A9   ;84
  #E5   ;85
  #C6   ;86
  #9D   ;87
  #0E   ;88
  #00   ;89
  #20   ;8A
  #F3   ;8B
  #AA   ;8C
  #E2   ;8D
  #20   ;8E
  #20   ;8F
  #02   ;90
  #BD   ;91
  #C2   ;92
  #20   ;93
  #83   ;94
  #04   ;95
  #3B   ;96
  #18   ;97
  #69   ;98
  #03   ;99
  #00   ;9A
  #1B   ;9B
  #68   ;9C
  #28   ;9D
  #2B   ;9E
  #60   ;9F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The event rank at $7E:1125"; rs1-baserom RUNBOOK.md "5.22 The $7F display-object pool and its spawn/free routines"; rs1-baserom RUNBOOK.md "5.22.4 Upper-half opcodes and the bank-9 scroll/tile-row API"; docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

Bank02_Thunk_C785 {
    JSR $&code_014789
    RTL 
}

code_014789 {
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
    STA $0000, X
    REP #$20
    TYA 
    TXY 
    INY 
    DEC 
    BEQ loc_0147A3
    JSR $&code_0147EC

  loc_0147A3:
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C7A6 {
    JSR $&code_0147AA
    RTL 
}

code_0147AA {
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
    CPY #$0000
    BEQ loc_0147C4

  loc_0147BB:
    CMP $0000, X
    BEQ loc_0147C4
    INX 
    DEY 
    BNE loc_0147BB

  loc_0147C4:
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C7C7 {
    JSR $&code_0147CB
    RTL 
}

code_0147CB {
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
    CPY #$0000
    BEQ loc_0147E5

  loc_0147DC:
    CMP $0000, X
    BNE loc_0147E5
    INX 
    DEY 
    BNE loc_0147DC

  loc_0147E5:
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C7E8 {
    JSR $&code_0147EC
    RTL 
}

code_0147EC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    REP #$20
    CMP #$0000
    BEQ code_014854
    DEC 
    STA $05
    SEP #$20
    LDA #$54
    STA $01
    LDA $01, S
    STA $02
    LDA $01, S
    STA $03
    LDA #$60
    STA $04
    INC $06
    PHP 
    REP #$20
    LDA #$C836
    PHA 
    TDC 
    CLC 
    ADC #$0000
    PHA 
    SEP #$20
    LDA #$00
    XBA 
    LDA $05
    SEI 
    RTS 
}
---------------------------------------------

binary_014837 [
  #EB   ;00
  #AF   ;01
  #28   ;02
  #80   ;03
  #7F   ;04
  #1A   ;05
  #8F   ;06
  #28   ;07
  #80   ;08
  #7F   ;09
  #28   ;0A
  #AF   ;0B
  #28   ;0C
  #80   ;0D
  #7F   ;0E
  #3A   ;0F
  #8F   ;10
  #28   ;11
  #80   ;12
  #7F   ;13
  #EB   ;14
  #85   ;15
  #05   ;16
  #C6   ;17
  #06   ;18
  #D0   ;19
  #CF   ;1A
  #C2   ;1B
  #20   ;1C
]
---------------------------------------------

code_014854 {
    PLB 
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014861 {
    JSR $&FUN_00c865
    RTL 
}
---------------------------------------------

FUN_00c865 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    REP #$20
    CMP #$0000
    BEQ code_0148DF
    DEC 
    STA $05
    SEP #$20
    LDA #$44
    STA $01
    LDA $01, S
    STA $02
    LDA $01, S
    STA $03
    LDA #$60
    STA $04
    CLC 
    REP #$20
    TXA 
    ADC $05
    TAX 
    SEP #$20
    CLC 
    REP #$20
    TYA 
    ADC $05
    TAY 
    SEP #$20
    INC $06
    PHP 
    REP #$20
    LDA #$C8C1
    PHA 
    TDC 
    CLC 
    ADC #$0000
    PHA 
    SEP #$20
    LDA #$00
    XBA 
    LDA $05
    SEI 
    RTS 
}
---------------------------------------------

binary_0148C2 [
  #EB   ;00
  #AF   ;01
  #28   ;02
  #80   ;03
  #7F   ;04
  #1A   ;05
  #8F   ;06
  #28   ;07
  #80   ;08
  #7F   ;09
  #28   ;0A
  #AF   ;0B
  #28   ;0C
  #80   ;0D
  #7F   ;0E
  #3A   ;0F
  #8F   ;10
  #28   ;11
  #80   ;12
  #7F   ;13
  #EB   ;14
  #85   ;15
  #05   ;16
  #C6   ;17
  #06   ;18
  #D0   ;19
  #CF   ;1A
  #C2   ;1B
  #20   ;1C
]
---------------------------------------------

code_0148DF {
    PLB 
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0148EC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    REP #$20
    LDA $10
    CMP #$0000
    BEQ code_01495A
    DEC 
    STA $10
    SEP #$20
    LDA #$54
    STA $01
    LDA $0C
    STA $02
    LDA $0F
    STA $03
    LDA #$60
    STA $04
    LDY $0A
    LDX $0D
    INC $11
    PHP 
    REP #$20
    LDA #$C93C
    PHA 
    TDC 
    CLC 
    ADC #$0000
    PHA 
    SEP #$20
    LDA #$00
    XBA 
    LDA $10
    SEI 
    RTS 
}
---------------------------------------------

binary_01493D [
  #EB   ;00
  #AF   ;01
  #28   ;02
  #80   ;03
  #7F   ;04
  #1A   ;05
  #8F   ;06
  #28   ;07
  #80   ;08
  #7F   ;09
  #28   ;0A
  #AF   ;0B
  #28   ;0C
  #80   ;0D
  #7F   ;0E
  #3A   ;0F
  #8F   ;10
  #28   ;11
  #80   ;12
  #7F   ;13
  #EB   ;14
  #85   ;15
  #10   ;16
  #C6   ;17
  #11   ;18
  #D0   ;19
  #CF   ;1A
  #C2   ;1B
  #20   ;1C
]
---------------------------------------------

code_01495A {
    PLB 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_C966 {
    JSR $&code_01496A
    RTL 
}

code_01496A {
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
    CPY #$0000
    BEQ loc_014989

  loc_01497B:
    CMP $party_record0_name_lo, X
    BNE loc_014985
    XBA 
    STA $party_record0_name_lo, X
    XBA 

  loc_014985:
    INX 
    DEY 
    BNE loc_01497B

  loc_014989:
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_01498C [
  #19   ;00
  #5E   ;01
  #0B   ;02
  #BC   ;03
  #AC   ;04
  #AD   ;05
  #95   ;06
  #57   ;07
  #F0   ;08
  #52   ;09
  #ED   ;0A
  #99   ;0B
  #81   ;0C
  #EA   ;0D
  #E1   ;0E
  #2F   ;0F
  #67   ;10
  #21   ;11
  #B2   ;12
  #25   ;13
  #29   ;14
  #91   ;15
  #41   ;16
  #EE   ;17
  #13   ;18
  #DD   ;19
  #48   ;1A
  #C2   ;1B
  #93   ;1C
  #CC   ;1D
  #7C   ;1E
  #36   ;1F
  #B5   ;20
  #D1   ;21
  #C4   ;22
  #14   ;23
  #FA   ;24
  #20   ;25
  #DA   ;26
  #3B   ;27
  #D2   ;28
  #CE   ;29
  #74   ;2A
  #B4   ;2B
  #D4   ;2C
  #C6   ;2D
  #92   ;2E
  #EF   ;2F
  #B0   ;30
  #43   ;31
  #FE   ;32
  #55   ;33
  #B3   ;34
  #76   ;35
  #F4   ;36
  #2E   ;37
  #09   ;38
  #70   ;39
  #E0   ;3A
  #34   ;3B
  #BD   ;3C
  #11   ;3D
  #4B   ;3E
  #8B   ;3F
  #5B   ;40
  #1A   ;41
  #8A   ;42
  #CD   ;43
  #27   ;44
  #DB   ;45
  #5D   ;46
  #FC   ;47
  #0A   ;48
  #A7   ;49
  #2C   ;4A
  #1D   ;4B
  #4A   ;4C
  #7D   ;4D
  #9E   ;4E
  #58   ;4F
  #D6   ;50
  #B9   ;51
  #75   ;52
  #8F   ;53
  #E2   ;54
  #A3   ;55
  #D8   ;56
  #A8   ;57
  #1F   ;58
  #C7   ;59
  #3E   ;5A
  #1B   ;5B
  #0F   ;5C
  #1C   ;5D
  #85   ;5E
  #94   ;5F
  #37   ;60
  #06   ;61
  #54   ;62
  #97   ;63
  #96   ;64
  #FF   ;65
  #79   ;66
  #89   ;67
  #5A   ;68
  #AF   ;69
  #4F   ;6A
  #A0   ;6B
  #CA   ;6C
  #6D   ;6D
  #9A   ;6E
  #07   ;6F
  #6F   ;70
  #C5   ;71
  #56   ;72
  #AE   ;73
  #C9   ;74
  #A5   ;75
  #42   ;76
  #D0   ;77
  #7F   ;78
  #6B   ;79
  #EC   ;7A
  #2A   ;7B
  #40   ;7C
  #BA   ;7D
  #3D   ;7E
  #02   ;7F
  #7B   ;80
  #8E   ;81
  #78   ;82
  #D7   ;83
  #3C   ;84
  #2D   ;85
  #B8   ;86
  #51   ;87
  #5C   ;88
  #72   ;89
  #B7   ;8A
  #87   ;8B
  #26   ;8C
  #EB   ;8D
  #82   ;8E
  #FB   ;8F
  #E5   ;90
  #F1   ;91
  #F9   ;92
  #4D   ;93
  #62   ;94
  #F8   ;95
  #03   ;96
  #AA   ;97
  #AB   ;98
  #84   ;99
  #46   ;9A
  #01   ;9B
  #D9   ;9C
  #BB   ;9D
  #E3   ;9E
  #71   ;9F
  #E8   ;A0
  #88   ;A1
  #44   ;A2
  #98   ;A3
  #F5   ;A4
  #65   ;A5
  #0E   ;A6
  #6C   ;A7
  #B6   ;A8
  #0D   ;A9
  #C3   ;AA
  #8D   ;AB
  #CF   ;AC
  #86   ;AD
  #7E   ;AE
  #1E   ;AF
  #F3   ;B0
  #F6   ;B1
  #16   ;B2
  #A9   ;B3
  #9C   ;B4
  #18   ;B5
  #35   ;B6
  #15   ;B7
  #12   ;B8
  #28   ;B9
  #8C   ;BA
  #9F   ;BB
  #33   ;BC
  #00   ;BD
  #77   ;BE
  #0C   ;BF
  #F2   ;C0
  #66   ;C1
  #BF   ;C2
  #64   ;C3
  #22   ;C4
  #E6   ;C5
  #59   ;C6
  #7A   ;C7
  #4E   ;C8
  #E7   ;C9
  #A4   ;CA
  #45   ;CB
  #6E   ;CC
  #C8   ;CD
  #49   ;CE
  #04   ;CF
  #3A   ;D0
  #A6   ;D1
  #F7   ;D2
  #2B   ;D3
  #53   ;D4
  #90   ;D5
  #80   ;D6
  #23   ;D7
  #DE   ;D8
  #BE   ;D9
  #FD   ;DA
  #05   ;DB
  #83   ;DC
  #60   ;DD
  #6A   ;DE
  #D3   ;DF
  #39   ;E0
  #CB   ;E1
  #DC   ;E2
  #5F   ;E3
  #69   ;E4
  #68   ;E5
  #D5   ;E6
  #A2   ;E7
  #32   ;E8
  #9B   ;E9
  #E9   ;EA
  #08   ;EB
  #50   ;EC
  #9D   ;ED
  #31   ;EE
  #C1   ;EF
  #4C   ;F0
  #47   ;F1
  #A1   ;F2
  #E4   ;F3
  #30   ;F4
  #B1   ;F5
  #63   ;F6
  #DF   ;F7
  #10   ;F8
  #61   ;F9
  #24   ;FA
  #C0   ;FB
  #3F   ;FC
  #38   ;FD
  #73   ;FE
  #17   ;FF
  #3D   ;100
  #0A   ;101
  #00   ;102
  #8E   ;103
  #4C   ;104
  #F2   ;105
  #BA   ;106
  #23   ;107
  #D3   ;108
  #EF   ;109
  #67   ;10A
  #03   ;10B
  #17   ;10C
  #73   ;10D
  #D9   ;10E
  #07   ;10F
  #DF   ;110
  #CE   ;111
  #78   ;112
  #15   ;113
  #DD   ;114
  #FB   ;115
  #52   ;116
  #91   ;117
  #8A   ;118
  #87   ;119
  #7D   ;11A
  #1D   ;11B
  #89   ;11C
  #DA   ;11D
  #6B   ;11E
  #F4   ;11F
  #77   ;120
  #79   ;121
  #10   ;122
  #C3   ;123
  #4D   ;124
  #F8   ;125
  #CA   ;126
  #C8   ;127
  #AC   ;128
  #B9   ;129
  #FD   ;12A
  #05   ;12B
  #7F   ;12C
  #B7   ;12D
  #9C   ;12E
  #EA   ;12F
  #85   ;130
  #71   ;131
  #A1   ;132
  #22   ;133
  #41   ;134
  #42   ;135
  #E3   ;136
  #C6   ;137
  #F7   ;138
  #C0   ;139
  #C2   ;13A
  #9E   ;13B
  #96   ;13C
  #83   ;13D
  #F9   ;13E
  #61   ;13F
  #8D   ;140
  #4F   ;141
  #4A   ;142
  #14   ;143
  #9B   ;144
  #ED   ;145
  #70   ;146
  #A8   ;147
  #12   ;148
  #11   ;149
  #84   ;14A
  #BC   ;14B
  #AF   ;14C
  #CF   ;14D
  #90   ;14E
  #65   ;14F
  #F6   ;150
  #02   ;151
  #69   ;152
  #A4   ;153
  #18   ;154
  #F1   ;155
  #13   ;156
  #6C   ;157
  #6A   ;158
  #E1   ;159
  #08   ;15A
  #C7   ;15B
  #7C   ;15C
  #E2   ;15D
  #76   ;15E
  #6D   ;15F
  #27   ;160
  #6F   ;161
  #57   ;162
  #0F   ;163
  #5B   ;164
  #E7   ;165
  #9D   ;166
  #8C   ;167
  #26   ;168
  #46   ;169
  #B5   ;16A
  #5E   ;16B
  #E6   ;16C
  #1E   ;16D
  #3F   ;16E
  #F0   ;16F
  #BB   ;170
  #31   ;171
  #3C   ;172
  #2C   ;173
  #2B   ;174
  #48   ;175
  #4E   ;176
  #FA   ;177
  #E9   ;178
  #64   ;179
  #5C   ;17A
  #2A   ;17B
  #21   ;17C
  #EC   ;17D
  #D8   ;17E
  #82   ;17F
  #CD   ;180
  #F5   ;181
  #36   ;182
  #C4   ;183
  #A3   ;184
  #28   ;185
  #8F   ;186
  #DC   ;187
  #EB   ;188
  #0C   ;189
  #7A   ;18A
  #6E   ;18B
  #94   ;18C
  #B1   ;18D
  #C9   ;18E
  #98   ;18F
  #3A   ;190
  #CB   ;191
  #50   ;192
  #54   ;193
  #72   ;194
  #AD   ;195
  #F3   ;196
  #B0   ;197
  #75   ;198
  #45   ;199
  #37   ;19A
  #0D   ;19B
  #D5   ;19C
  #63   ;19D
  #04   ;19E
  #5D   ;19F
  #20   ;1A0
  #33   ;1A1
  #1A   ;1A2
  #44   ;1A3
  #0B   ;1A4
  #92   ;1A5
  #D0   ;1A6
  #EE   ;1A7
  #35   ;1A8
  #D2   ;1A9
  #5A   ;1AA
  #99   ;1AB
  #D7   ;1AC
  #80   ;1AD
  #A6   ;1AE
  #C1   ;1AF
  #3B   ;1B0
  #E0   ;1B1
  #40   ;1B2
  #60   ;1B3
  #95   ;1B4
  #32   ;1B5
  #09   ;1B6
  #1C   ;1B7
  #19   ;1B8
  #59   ;1B9
  #8B   ;1BA
  #0E   ;1BB
  #D4   ;1BC
  #3E   ;1BD
  #01   ;1BE
  #34   ;1BF
  #9F   ;1C0
  #47   ;1C1
  #AE   ;1C2
  #A7   ;1C3
  #A5   ;1C4
  #A0   ;1C5
  #2D   ;1C6
  #16   ;1C7
  #68   ;1C8
  #88   ;1C9
  #B3   ;1CA
  #A9   ;1CB
  #29   ;1CC
  #81   ;1CD
  #9A   ;1CE
  #38   ;1CF
  #56   ;1D0
  #74   ;1D1
  #B6   ;1D2
  #66   ;1D3
  #AB   ;1D4
  #86   ;1D5
  #24   ;1D6
  #62   ;1D7
  #AA   ;1D8
  #2E   ;1D9
  #A2   ;1DA
  #7B   ;1DB
  #C5   ;1DC
  #58   ;1DD
  #DB   ;1DE
  #BE   ;1DF
  #2F   ;1E0
  #FC   ;1E1
  #55   ;1E2
  #FE   ;1E3
  #DE   ;1E4
  #30   ;1E5
  #7E   ;1E6
  #1B   ;1E7
  #49   ;1E8
  #CC   ;1E9
  #97   ;1EA
  #BF   ;1EB
  #B8   ;1EC
  #E8   ;1ED
  #4B   ;1EE
  #FF   ;1EF
  #06   ;1F0
  #53   ;1F1
  #5F   ;1F2
  #BD   ;1F3
  #E4   ;1F4
  #B2   ;1F5
  #39   ;1F6
  #93   ;1F7
  #1F   ;1F8
  #25   ;1F9
  #D6   ;1FA
  #43   ;1FB
  #51   ;1FC
  #E5   ;1FD
  #D1   ;1FE
  #B4   ;1FF
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The event rank at $7E:1125".

Bank02_Thunk_CB8C {
    JSR $&code_014B90
    RTL 
}

code_014B90 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    DEC 
    STA $01

  loc_014BA5:
    LDA $8022
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $@binary_01498C, X
    STA $02
    LDA $8023
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $@binary_01498C+100, X
    CLC 
    ADC $02
    INC $8022
    BNE loc_014BD0
    DEC $8023

  loc_014BD0:
    CMP $01
    BEQ loc_014BD6
    BCS loc_014BA5

  loc_014BD6:
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014BDE [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #FF   ;06
  #7F   ;07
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
]
---------------------------------------------

code_014C02 {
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
    LDX #$0800
    JSR $&display_object_spawn.code_010186
    STX $81F8
    LDY #$0800
    LDA #$00
    JSR $&code_014789
    LDX #$0050
    JSR $&display_object_spawn.code_010186
    STX $81FA
    LDY #$0050
    LDA #$00
    JSR $&code_014789
    LDA #$03
    JSR $&display_object_actor_ops.Bank02_FarCall_D056
    LDA #$^binary_014BDE
    STA $0004, X
    LDA #$09
    STA $0000, X
    REP #$20
    LDA #$0000
    STA $000C, X
    LDA #$&binary_014BDE+2
    STA $0002, X
    LDA #$0020
    STA $0005, X
    SEP #$20
    JSR $&display_object_actor_ops.Bank02_FarCall_D0B8
    LDA #$03
    JSR $&display_object_actor_ops.Bank02_FarCall_D056
    LDA #$^binary_014BDE
    STA $0004, X
    LDA #$09
    STA $0000, X
    REP #$20
    LDA #$4800
    STA $000C, X
    LDA #$&binary_014BDE
    STA $0002, X
    LDA #$1000
    STA $0005, X
    SEP #$20
    JSR $&display_object_actor_ops.Bank02_FarCall_D0B8
    LDA #$03
    JSR $&Bank02_FarCall_DE09
    STX $820C
    PEA $0020
    LDA #$02
    PHA 
    PEA $#$CBE2
    LDA #$7F
    PHA 
    PHX 
    JSR $&code_0148EC
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $820C
    JSR $&Bank02_FarCall_DEAB
    STA $820E
    STZ $820F
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_014CB9 {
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
    LDX $81F8
    JSR $&display_object_spawn.code_0101B2
    LDX $81FA
    JSR $&display_object_spawn.code_0101B2
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

code_014CDC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STA $01
    LDA #$08

  loc_014CEB:
    ROR $01
    ROL $02
    DEC 
    BNE loc_014CEB
    LDA $02
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_014CFB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    XBA 
    STA $02
    XBA 
    STA $01
    STZ $05
    LSR 
    LSR 
    LSR 
    LSR 
    STA $03
    CMP $party_record0_character_id, X
    BCS loc_014D29
    SEC 
    SBC $party_record0_character_id, X
    EOR #$FF
    INC 
    STA $05
    LDA $03

  loc_014D29:
    CLC 
    ADC $02
    STA $07
    LDA $party_record0_character_id, X
    CLC 
    ADC $party_record0_header_08_09, X
    CMP $07
    BCS loc_014D3E
    SEC 
    SBC $03
    STA $07

  loc_014D3E:
    LDA $07
    XBA 
    LDA $05
    PHX 
    JSR $&code_0145F8
    JSR $&code_0145CD
    STX $03
    PLX 
    LDA $01
    AND #$0F
    STA $01
    STZ $06
    CMP $party_record0_sex_hand, X
    BCS loc_014D65
    SEC 
    SBC $party_record0_sex_hand, X
    EOR #$FF
    INC 
    STA $06
    LDA $01

  loc_014D65:
    CLC 
    ADC $02
    STA $08
    LDA $party_record0_sex_hand, X
    CLC 
    ADC $0009, X
    CMP $08
    BCS loc_014D7A
    SEC 
    SBC $01
    STA $08

  loc_014D7A:
    LDA $08
    CMP $02
    BEQ loc_014D84
    BCC loc_014D84
    LDA $02

  loc_014D84:
    XBA 
    LDA $06
    LDX $03
    REP #$20
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_014D97 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0011
    TCD 
    TCS 
    LDA $12, S
    SEP #$20
    AND #$40
    STA $0C
    XBA 
    STA $0F
    XBA 
    STY $06
    STX $08
    LDX $19
    LDA $party_record0_header_08_09, X
    INC 
    AND #$FE
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $0A
    STZ $04
    SEP #$20
    LDA $0F
    XBA 
    LDA #$08
    XBA 
    JSR $&code_014CFB
    STA $0F
    PHX 
    PLA 
    PLA 
    STA $0E
    XBA 
    STA $03
    SEC 
    SBC $0F
    STA $0F
    LDA $0C
    BEQ code_014E05
    LDA $0E
    JSR $&code_014CDC
    STA $0E
    REP #$20
    LDA $08
    CLC 
    ADC $0A
    STA $08
    SEP #$20

  code_014E05:
    LDX $06
    LDA $1E0000, X
    STA $01
    AND $0E
    STA $10
    INX 
    STX $06
    LDA #$08
    STA $02
    LDA $0E
    STA $11
    LDX $08
    STX $12
    LDA $0C
    BNE loc_014E7F

  loc_014E24:
    ASL $10
    BCC loc_014E53
    LDA $0F
    CMP $03
    BCC loc_014E53
    PEA $0020
    LDA $1D
    PHA 
    LDY $04
    CLC 
    REP #$20
    TYA 
    ADC $1B
    TAY 
    SEP #$20
    PHY 
    LDA #$7F
    PHA 
    PHX 
    JSR $&code_0148EC
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $12

  loc_014E53:
    ASL $01
    BCC loc_014E63
    REP #$20
    LDA $04
    CLC 
    ADC #$0020
    STA $04
    SEP #$20

  loc_014E63:
    LDA $0F
    CMP $03
    BCC loc_014E79
    ASL $11
    BCC loc_014E79
    CLC 
    REP #$20
    TXA 
    ADC #$0020
    TAX 
    SEP #$20
    STX $12

  loc_014E79:
    DEC $02
    BNE loc_014E24
    BRA loc_014EC9

  loc_014E7F:
    ASL $11
    BCC loc_014E95
    LDA $0F
    CMP $03
    BCC loc_014E95
    SEC 
    REP #$20
    TXA 
    SBC #$0020
    TAX 
    SEP #$20
    STX $12

  loc_014E95:
    ASL $10
    BCC loc_014EB5
    LDA $0F
    CMP $03
    BCC loc_014EB5
    LDY $04
    LDA #$20
    STA $0D

  loc_014EA5:
    LDA [$1B], Y
    JSR $&code_014CDC
    STA $party_record0_name_lo, X
    INX 
    INY 
    DEC $0D
    BNE loc_014EA5
    LDX $12

  loc_014EB5:
    ASL $01
    BCC loc_014EC5
    REP #$20
    LDA $04
    CLC 
    ADC #$0020
    STA $04
    SEP #$20

  loc_014EC5:
    DEC $02
    BNE loc_014E7F

  loc_014EC9:
    LDA $0F
    CMP $03
    BCC loc_014EDC
    LDX $08
    CLC 
    REP #$20
    TXA 
    ADC $0A
    TAX 
    SEP #$20
    STX $08

  loc_014EDC:
    DEC $03
    BEQ loc_014EE3
    JMP $&code_014E05

  loc_014EE3:
    REP #$20
    STA $12, S
    TSC 
    CLC 
    ADC #$0011
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_014EF1 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0017
    TCD 
    TCS 
    LDA $18, S
    SEP #$20
    XBA 
    STA $10
    XBA 
    STZ $11
    REP #$20
    AND #$0040
    STA $0C
    STY $06
    STX $08
    LDX $21
    LDA $party_record0_header_08_09, X
    INC 
    AND #$00FE
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $0A
    STZ $04
    SEP #$20
    LDA $10
    XBA 
    LDA $1F
    XBA 
    JSR $&code_014CFB
    STA $10
    STX $0E
    XBA 
    STA $1F
    SEC 
    SBC $10
    STA $10
    REP #$20
    LDA $0C
    BEQ code_014F5E
    LDX $0E
    JSR $&code_0145CD
    STX $0E
    LDA $08
    CLC 
    ADC $0A
    STA $08

  code_014F5E:
    LDX $06
    LDA $1E0000, X
    XBA 
    STA $14
    AND $0E
    STA $12
    INX 
    INX 
    STX $06
    LDA #$0010
    STA $02
    LDA $0E
    STA $16
    LDX $08
    STX $18
    LDA $0C
    BNE loc_014FD7

  loc_014F80:
    ASL $12
    BCC loc_014FB3
    LDA $10
    CMP $1F
    BCC loc_014FB3
    SEP #$20
    PEA $0020
    LDA $25
    PHA 
    LDY $04
    CLC 
    REP #$20
    TYA 
    ADC $23
    TAY 
    SEP #$20
    PHY 
    LDA #$7F
    PHA 
    PHX 
    JSR $&code_0148EC
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    REP #$20
    LDX $18

  loc_014FB3:
    ASL $14
    BCC loc_014FBF
    LDA $04
    CLC 
    ADC #$0020
    STA $04

  loc_014FBF:
    ASL $16
    BCC loc_014FD1
    LDA $10
    CMP $1F
    BCC loc_014FD1
    CLC 
    TXA 
    ADC #$0020
    TAX 
    STX $18

  loc_014FD1:
    DEC $02
    BNE loc_014F80
    BRA loc_01501D

  loc_014FD7:
    ASL $12
    BCC loc_014FE9
    LDA $10
    CMP $1F
    BCC loc_014FE9
    SEC 
    TXA 
    SBC #$0020
    TAX 
    STX $18

  loc_014FE9:
    ASL $12
    BCC loc_01500D
    LDA $10
    CMP $1F
    BCC loc_01500D
    LDY $04
    SEP #$20
    LDA #$20
    STA $01

  loc_014FFB:
    LDA [$21], Y
    JSR $&code_014CDC
    STA $party_record0_name_lo, X
    INX 
    INY 
    DEC $01
    BNE loc_014FFB
    LDX $18
    REP #$20

  loc_01500D:
    ASL $14
    BCC loc_015019
    LDA $04
    CLC 
    ADC #$0020
    STA $04

  loc_015019:
    DEC $02
    BNE loc_014FD7

  loc_01501D:
    LDA $10
    CMP $1F
    BCC loc_01502C
    LDX $08
    CLC 
    TXA 
    ADC $0A
    TAX 
    STX $08

  loc_01502C:
    DEC $1F
    BEQ loc_015033
    JMP $&code_014F5E

  loc_015033:
    STA $18, S
    TSC 
    CLC 
    ADC #$0017
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01503F {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0011
    TCD 
    TCS 
    LDA $12, S
    SEP #$20
    AND #$40
    STA $0C
    XBA 
    STA $0F
    XBA 
    STY $06
    STX $08
    LDX $19
    LDA $party_record0_header_08_09, X
    INC 
    AND #$FE
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $0A
    SEP #$20
    LDA $0F
    XBA 
    LDA #$08
    XBA 
    JSR $&code_014CFB
    STA $0F
    PHX 
    PLA 
    PLA 
    STA $0E
    XBA 
    STA $03
    SEC 
    SBC $0F
    STA $0F
    LDA $0C
    BEQ code_0150A4
    REP #$20
    LDA $08
    CLC 
    ADC $0A
    STA $08
    SEP #$20

  code_0150A4:
    LDX $06
    LDA $1E0000, X
    STA $01
    AND $0E
    STA $10
    INX 
    STX $06
    LDA #$08
    STA $02
    LDA $0E
    STA $11
    LDX $08
    STX $12
    LDA $0C
    BNE loc_0150F7

  loc_0150C3:
    ASL $10
    BCC loc_0150D7
    LDA $0F
    CMP $03
    BCC loc_0150D7
    LDY #$0020
    LDA #$00
    JSR $&code_014789
    LDX $12

  loc_0150D7:
    ASL $01
    BCC loc_0150DB

  loc_0150DB:
    LDA $0F
    CMP $03
    BCC loc_0150F1
    ASL $11
    BCC loc_0150F1
    CLC 
    REP #$20
    TXA 
    ADC #$0020
    TAX 
    SEP #$20
    STX $12

  loc_0150F1:
    DEC $02
    BNE loc_0150C3
    BRA loc_01512B

  loc_0150F7:
    ASL $11
    BCC loc_01510D
    LDA $0F
    CMP $03
    BCC loc_01510D
    SEC 
    REP #$20
    TXA 
    SBC #$0020
    TAX 
    SEP #$20
    STX $12

  loc_01510D:
    ASL $10
    BCC loc_015123
    LDA $0F
    CMP $03
    BCC loc_015123
    LDY #$0020
    LDA #$00
    JSR $&code_014789
    LDX $12
    BRA loc_015127

  loc_015123:
    ASL $01
    BCC loc_015127

  loc_015127:
    DEC $02
    BNE loc_0150F7

  loc_01512B:
    LDA $0F
    CMP $03
    BCC loc_01513E
    LDX $08
    CLC 
    REP #$20
    TXA 
    ADC $0A
    TAX 
    SEP #$20
    STX $08

  loc_01513E:
    DEC $03
    BEQ loc_015145
    JMP $&code_0150A4

  loc_015145:
    REP #$20
    STA $12, S
    TSC 
    CLC 
    ADC #$0011
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015153 {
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
    STX $04
    LDY $party_roster_hp, X
    STY $02
    TXY 
    LDX $party_record0_name_lo, Y
    LDA $1E000C, X
    TAX 
    SEP #$20
    LDA $1E0000, X
    BEQ loc_0151F8
    STA $01

  loc_01517B:
    LDA $1E0001, X
    INX 
    STX $06
    CMP #$80
    BCS loc_0151C5
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$0B
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$B968
    TAX 
    SEP #$20
    LDA $1E0002, X
    PHA 
    REP #$20
    LDA $1E0000, X
    PHA 
    LDY $04
    PHY 
    INX 
    INX 
    INX 
    LDA #$0000
    TXY 
    LDX $02
    JSR $&code_014D97
    SEP #$20
    PLX 
    PLX 
    PLA 
    BRA loc_0151F2

  loc_0151C5:
    SEC 
    SBC #$80
    PHP 
    SEI 
    XBA 
    LDA #$08
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$BD28
    TAY 
    LDX $04
    PHX 
    LDX $02
    LDA #$0000
    JSR $&code_01503F
    PLX 
    SEP #$20

  loc_0151F2:
    LDX $06
    DEC $01
    BNE loc_01517B

  loc_0151F8:
    REP #$20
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

code_015206 {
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
    PHA 
    AND #$F0
    LSR 
    LSR 
    LSR 
    LSR 
    CMP $party_record0_character_id, X
    BCS loc_015225
    LDA $party_record0_character_id, X

  loc_015225:
    STA $02
    PLA 
    AND #$0F
    CMP $party_record0_sex_hand, X
    BCS loc_015232
    LDA $party_record0_sex_hand, X

  loc_015232:
    STA $03
    LDA $party_record0_header_08_09, X
    INC 
    AND #$FE
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $03
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $06
    LDA $02
    AND #$00FF
    CLC 
    ADC $06
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $party_roster_hp, X
    STA $06
    LDA $party_record0_header_08_09, X
    INC 
    AND #$00FE
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $party_record0_sex_hand, X
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $04
    LDA $party_record0_character_id, X
    AND #$00FF
    CLC 
    ADC $04
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $04
    LDA $06
    SEC 
    SBC $04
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

code_0152C3 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STX $04
    LDY $party_roster_hp, X
    STY $02
    TXY 
    LDX $party_record0_name_lo, Y
    LDA $1E000C, X
    TAX 
    SEP #$20
    LDA $1E0000, X
    STA $01
    BNE code_0152EE
    JMP $&code_015384

  code_0152EE:
    LDA $1E0001, X
    INX 
    PHA 
    LDA $1E0001, X
    STA $08
    INX 
    STX $06
    LDX $04
    JSR $&code_015206
    PLA 
    STX $02
    CMP #$80
    BCS loc_01534B
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$0B
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$B968
    TAX 
    SEP #$20
    LDA $1E0002, X
    PHA 
    REP #$20
    LDA $1E0000, X
    PHA 
    LDY $04
    PHY 
    INX 
    INX 
    INX 
    LDA $08
    AND #$00FF
    XBA 
    TXY 
    LDX $02
    JSR $&code_014D97
    SEP #$20
    PLX 
    PLX 
    PLA 
    BRA loc_01537B

  loc_01534B:
    SEC 
    SBC #$80
    PHP 
    SEI 
    XBA 
    LDA #$08
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$BD28
    TAY 
    LDX $04
    PHX 
    LDA $08
    AND #$00FF
    XBA 
    LDX $02
    JSR $&code_01503F
    PLX 
    SEP #$20

  loc_01537B:
    LDX $06
    DEC $01
    BEQ code_015384
    JMP $&code_0152EE
}

code_015384 {
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015392 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0008
    TCD 
    TCS 
    LDA $09, S
    SEP #$20
    STX $01
    JSR $&code_01574A
    STX $05
    LDA $1E0002, X
    PHA 
    REP #$20
    LDA $1E0000, X
    PHA 
    STZ $07
    SEP #$20
    LDX $01
    PHX 
    LDY $party_roster_hp, X
    STY $03
    LDA $0003, X
    BIT #$08
    BEQ loc_0153D1
    LDA $07
    EOR #$40
    STA $07
    LDA $0003, X

  loc_0153D1:
    STZ $0A
    STZ $09
    BIT #$C0
    BEQ loc_0153E7
    BIT #$80
    BNE loc_0153E3
    LDA #$10
    STA $09
    BRA loc_0153E7

  loc_0153E3:
    LDA #$18
    STA $09

  loc_0153E7:
    REP #$20
    LDY $05
    INY 
    INY 
    INY 
    LDX $09
    BNE loc_0153FB
    LDX $03
    LDA $07
    JSR $&code_014D97
    BRA loc_015404

  loc_0153FB:
    PHX 
    LDX $03
    LDA $07
    JSR $&code_014EF1
    PLX 

  loc_015404:
    SEP #$20
    LDY $01
    LDX $party_record0_name_lo, Y
    LDA $1E000E, X
    BIT #$80
    REP #$20
    BEQ loc_01542D
    LDA $09
    BNE loc_015424
    LDA $07
    LDX $01
    LDY $03
    JSR $&code_015153
    BRA loc_01542D

  loc_015424:
    LDA $07
    LDX $01
    LDY $03
    JSR $&code_0152C3

  loc_01542D:
    PLX 
    PLX 
    SEP #$20
    PLA 
    REP #$20
    STA $09, S
    TSC 
    CLC 
    ADC #$0008
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015440 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STA $04
    STX $06
    STY $08
    SEP #$20
    LDA #$08
    STA $03

  loc_01545A:
    LDX $06
    LDA $1E0000, X
    STA $01
    INX 
    STX $06
    LDX $08
    LDA #$08
    STA $02
    LDA #$40

  loc_01546D:
    BIT $05
    BEQ loc_015473
    DEX 
    DEX 

  loc_015473:
    ASL $01
    BCC loc_01548F
    REP #$20
    LDA $04
    CPX $&engine_core.loc_0001F1+23
    BCS loc_015483
    ORA #$2000

  loc_015483:
    STA $party_record0_name_lo, X
    LDA $04
    INC 
    STA $04
    SEP #$20
    LDA #$40

  loc_01548F:
    BIT $05
    BNE loc_015495
    INX 
    INX 

  loc_015495:
    DEC $02
    BNE loc_01546D
    BIT $05
    BNE loc_0154AA
    REP #$20
    TXA 
    CLC 
    ADC #$0030
    STA $08
    SEP #$20
    BRA loc_0154B5

  loc_0154AA:
    REP #$20
    TXA 
    CLC 
    ADC #$0050
    STA $08
    SEP #$20

  loc_0154B5:
    DEC $03
    BNE loc_01545A
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0154C7 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0008
    TCD 
    TCS 
    LDA $09, S
    STA $05
    STX $07
    STY $09

  loc_0154DB:
    LDX $07
    LDA $1E0000, X
    XBA 
    STA $01
    INX 
    INX 
    STX $07
    LDX $09
    LDA #$0010
    STA $03
    LDA #$4000

  loc_0154F2:
    BIT $05
    BEQ loc_0154F8
    DEX 
    DEX 

  loc_0154F8:
    ASL $01
    BCC loc_015511
    LDA $05
    CPX $&engine_core.loc_0001F1+23
    BCS loc_015506
    ORA #$2000

  loc_015506:
    STA $party_record0_name_lo, X
    LDA $05
    INC 
    STA $05
    LDA #$4000

  loc_015511:
    BIT $05
    BNE loc_015517
    INX 
    INX 

  loc_015517:
    DEC $03
    BNE loc_0154F2
    BIT $05
    BNE loc_015528
    TXA 
    CLC 
    ADC #$0020
    STA $09
    BRA loc_01552F

  loc_015528:
    TXA 
    CLC 
    ADC #$0060
    STA $09

  loc_01552F:
    DEC $10
    BNE loc_0154DB
    STA $09, S
    TSC 
    CLC 
    ADC #$0008
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01553F {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STA $04
    STX $06
    STY $08
    SEP #$20
    LDA #$08
    STA $03

  loc_015559:
    LDX $06
    LDA $1E0000, X
    STA $01
    INX 
    STX $06
    LDX $08
    LDA #$08
    STA $02
    LDA #$40

  loc_01556C:
    BIT $05
    BEQ loc_015572
    DEX 
    DEX 

  loc_015572:
    ASL $01
    BCC loc_015581
    REP #$20
    LDA $04
    STA $party_record0_name_lo, X
    SEP #$20
    LDA #$40

  loc_015581:
    BIT $05
    BNE loc_015587
    INX 
    INX 

  loc_015587:
    DEC $02
    BNE loc_01556C
    BIT $05
    BNE loc_01559C
    REP #$20
    TXA 
    CLC 
    ADC #$0030
    STA $08
    SEP #$20
    BRA loc_0155A7

  loc_01559C:
    REP #$20
    TXA 
    CLC 
    ADC #$0050
    STA $08
    SEP #$20

  loc_0155A7:
    DEC $03
    BNE loc_015559
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0155B9 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    XBA 
    LDA #$08
    XBA 
    AND #$C0
    BEQ loc_0155D8
    XBA 
    LDA #$20
    XBA 
    CMP #$40
    BEQ loc_0155D8
    XBA 
    LDA #$30
    XBA 

  loc_0155D8:
    STZ $02
    XBA 
    STA $01
    XBA 

  loc_0155DE:
    LDA $1E0000, X
    BEQ loc_0155ED
    BRA loc_0155E8

  loc_0155E6:
    INC $02

  loc_0155E8:
    ASL 
    BCS loc_0155E6
    BNE loc_0155E8

  loc_0155ED:
    INX 
    DEC $01
    BNE loc_0155DE
    LDA $02
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0155FB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    STA $03
    STX $01
    CLC 
    TXA 
    ADC #$0003
    TAX 
    LDA $03
    JSR $&binary_0155B9
    AND #$00FF
    TAX 
    SEP #$20
    LDA $04
    AND #$C0
    JSR $&display_object_actor_ops.Bank02_FarCall_CD9E
    CPX #$0000
    BEQ loc_015645
    PHX 
    LDX $01
    REP #$20
    LDA $1E0000, X
    TAY 
    LDA $1E0002, X
    AND #$00FF
    ORA #$0800
    PLX 
    PHX 
    JSR $&display_object_actor_ops.Bank02_FarCall_CEC1
    TXY 
    PLX 

  loc_015645:
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.33 Bank $1E display-object scripts"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_015650 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$8000
    TAX 
    PLY 
    PEA $0020
    SEP #$20
    LDA #$15
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&code_0148EC
    PLX 
    REP #$20
    TSC 
    CLC 
    ADC #$0006
    TCS 
    SEP #$20
    JSR $&Bank02_FarCall_DEAB
    PLP 
    PLD 
    RTS 
}

code_01568A {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    CMP #$FE
    BCC loc_0156CF
    BEQ loc_0156A4
    LDA #$D4
    BRA loc_0156A6

  loc_0156A4:
    LDA #$D0

  loc_0156A6:
    STA $04
    STZ $02
    STZ $03
    LDA #$04
    STA $01
    XBA 
    AND #$0F
    STA $05

  loc_0156B5:
    LDA $05
    JSR $&Bank02_FarCall_DE09
    LDY $02
    BNE loc_0156C0
    STX $02

  loc_0156C0:
    LDA $04
    JSR $&code_015650
    INC $04
    DEC $01
    BNE loc_0156B5
    LDX $02
    BRA loc_0156DC

  loc_0156CF:
    PHA 
    XBA 
    AND #$0F
    JSR $&Bank02_FarCall_DE09
    PLA 
    PHX 
    JSR $&code_015650
    PLX 

  loc_0156DC:
    REP #$20
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0156EA {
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
    XBA 
    STA $03
    XBA 
    LDX $&engine_core.loc_0001F1+9
    LDA #$05
    STA $02

  loc_015703:
    LDY $party_record0_name_lo, X
    BEQ loc_01572A
    LDA $03
    CMP #$88
    BEQ loc_015715
    LDA $0002, X
    CMP $01
    BEQ loc_015726

  loc_015715:
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $02
    BNE loc_015703
    LDX #$0000

  loc_015726:
    LDA #$00
    BRA loc_015742

  loc_01572A:
    LDA $01
    STA $0002, X
    TXY 
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $@display_objects.display_object_aux_views+E0, X
    STA $0003, Y
    TYX 
    LDA #$01

  loc_015742:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01574A {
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
    LDA $0002, X
    CMP #$FE
    BCC loc_015762
    LDX #$B108
    BRA loc_0157AC

  loc_015762:
    REP #$20
    LDA $party_record0_name_lo, X
    TAX 
    LDA $1E000E, X
    BIT #$0040
    BNE loc_01578A
    AND #$003F
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$0B
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    BRA loc_0157A5

  loc_01578A:
    AND #$003F
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$23
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$02C0

  loc_0157A5:
    CLC 
    ADC #$B3E8
    TAX 
    SEP #$20

  loc_0157AC:
    PLP 
    PLD 
    RTS 
}

code_0157AF {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $01
    LDA $0008, X
    CLC 
    ADC #$0101
    AND #$FEFE
    STA $03
    XBA 
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $03
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHP 
    SEI 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA #$20
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    TAX 
    PHA 
    JSR $&display_object_spawn.code_010186
    TXA 
    LDX $01
    STA $000E, X
    TAX 
    PLY 
    LDA #$0000
    JSR $&code_014789
    LDX $01
    JSR $&code_015392
    LDY $01
    LDX $000E, Y
    PLB 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00d832 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000D
    TCD 
    TCS 
    LDA $0E, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $04
    STA $08
    LDA $0008, X
    CLC 
    ADC #$0101
    AND #$FEFE
    ASL 
    ASL 
    ASL 
    STA $02
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $03
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $0C
    LDA $000E, X
    STA $06

  loc_015879:
    LDA $08
    TAX 
    AND #$0007
    STA $0E
    TXA 
    LSR 
    TAX 
    LSR 
    AND #$000E
    PHA 
    TXA 
    AND #$3FE0
    ORA $01, S
    PLX 
    CLC 
    ADC $06
    PHA 
    SEP #$20
    LDA $0E
    JSR $&code_0146A5
    TXA 
    EOR #$FF
    STA $0E
    PLX 
    LDA $0000, X
    AND $0E
    STA $0000, X
    LDA $0001, X
    AND $0E
    STA $0001, X
    LDA $0010, X
    AND $0E
    STA $0010, X
    LDA $0011, X
    AND $0E
    STA $0011, X
    REP #$20
    LDA $08
    CLC 
    ADC #$0097
    STA $08
    CMP $0C
    BCC loc_015879
    SEC 
    SBC $0C
    STA $08
    LDX $04
    LDY $000E, X
    LDA $0006, X
    TAX 
    LDA #$007F
    JSR $&display_object_actor_ops.Bank02_FarCall_CEC1
    LDA $08
    PLB 
    STA $0E, S
    TSC 
    CLC 
    ADC #$000D
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00d8f2 {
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
    LDY $000E, X
    TYX 
    JSR $&display_object_spawn.code_0101B2
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_015910 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #01   ;04
  #FF   ;05
  #00   ;06
  #02   ;07
  #FE   ;08
  #00   ;09
  #03   ;0A
  #FD   ;0B
  #00   ;0C
  #04   ;0D
  #FC   ;0E
  #00   ;0F
  #05   ;10
  #FB   ;11
  #00   ;12
  #06   ;13
  #FA   ;14
  #00   ;15
  #07   ;16
  #F9   ;17
  #00   ;18
  #08   ;19
  #F8   ;1A
  #00   ;1B
  #09   ;1C
  #F7   ;1D
  #00   ;1E
  #0A   ;1F
  #F6   ;20
  #00   ;21
  #0B   ;22
  #F5   ;23
  #00   ;24
  #0C   ;25
  #F4   ;26
  #00   ;27
  #0D   ;28
  #F3   ;29
  #00   ;2A
  #0E   ;2B
  #F2   ;2C
  #00   ;2D
  #0F   ;2E
  #F1   ;2F
  #00   ;30
  #10   ;31
  #E0   ;32
  #00   ;33
  #11   ;34
  #EF   ;35
  #00   ;36
  #12   ;37
  #EE   ;38
  #00   ;39
  #13   ;3A
  #ED   ;3B
  #00   ;3C
  #14   ;3D
  #EC   ;3E
  #00   ;3F
  #15   ;40
  #EB   ;41
  #00   ;42
  #16   ;43
  #EA   ;44
  #00   ;45
  #17   ;46
  #E9   ;47
  #00   ;48
  #18   ;49
  #E8   ;4A
  #00   ;4B
  #19   ;4C
  #E7   ;4D
  #00   ;4E
  #1A   ;4F
  #E6   ;50
  #00   ;51
  #1B   ;52
  #E5   ;53
  #00   ;54
  #1C   ;55
  #E4   ;56
  #00   ;57
  #1D   ;58
  #E3   ;59
  #00   ;5A
  #1E   ;5B
  #E2   ;5C
  #00   ;5D
  #1F   ;5E
  #E1   ;5F
  #40   ;60
  #5F   ;61
  #40   ;62
  #41   ;63
  #5E   ;64
  #41   ;65
  #42   ;66
  #5D   ;67
  #42   ;68
  #43   ;69
  #5C   ;6A
  #43   ;6B
  #44   ;6C
  #5B   ;6D
  #44   ;6E
  #45   ;6F
  #5A   ;70
  #45   ;71
  #46   ;72
  #59   ;73
  #46   ;74
  #47   ;75
  #58   ;76
  #47   ;77
  #48   ;78
  #57   ;79
  #48   ;7A
  #49   ;7B
  #56   ;7C
  #49   ;7D
  #4A   ;7E
  #55   ;7F
  #4A   ;80
  #4B   ;81
  #54   ;82
  #4B   ;83
  #4C   ;84
  #53   ;85
  #4C   ;86
  #4D   ;87
  #52   ;88
  #4D   ;89
  #4E   ;8A
  #51   ;8B
  #4E   ;8C
  #4F   ;8D
  #50   ;8E
  #4F   ;8F
  #5F   ;90
  #5F   ;91
  #5F   ;92
  #18   ;93
  #18   ;94
  #18   ;95
  #0C   ;96
  #0C   ;97
  #0C   ;98
  #00   ;99
  #00   ;9A
  #00   ;9B
  #F4   ;9C
  #F4   ;9D
  #F4   ;9E
  #E8   ;9F
  #E8   ;A0
  #E8   ;A1
  #F4   ;A2
  #F4   ;A3
  #F4   ;A4
  #00   ;A5
  #00   ;A6
  #00   ;A7
  #0B   ;A8
  #0B   ;A9
  #0B   ;AA
  #16   ;AB
  #16   ;AC
  #16   ;AD
  #0B   ;AE
  #0B   ;AF
  #0B   ;B0
  #00   ;B1
  #00   ;B2
  #00   ;B3
  #F5   ;B4
  #F5   ;B5
  #F5   ;B6
  #EA   ;B7
  #EA   ;B8
  #EA   ;B9
  #F5   ;BA
  #F5   ;BB
  #F5   ;BC
  #00   ;BD
  #00   ;BE
  #00   ;BF
  #0A   ;C0
  #0A   ;C1
  #0A   ;C2
  #14   ;C3
  #14   ;C4
  #14   ;C5
  #0A   ;C6
  #0A   ;C7
  #0A   ;C8
  #00   ;C9
  #00   ;CA
  #00   ;CB
  #F6   ;CC
  #F6   ;CD
  #F6   ;CE
  #EC   ;CF
  #EC   ;D0
  #EC   ;D1
  #F6   ;D2
  #F6   ;D3
  #F6   ;D4
  #00   ;D5
  #00   ;D6
  #00   ;D7
  #09   ;D8
  #09   ;D9
  #09   ;DA
  #12   ;DB
  #12   ;DC
  #12   ;DD
  #09   ;DE
  #09   ;DF
  #09   ;E0
  #00   ;E1
  #00   ;E2
  #00   ;E3
  #F7   ;E4
  #F7   ;E5
  #F7   ;E6
  #EE   ;E7
  #EE   ;E8
  #EE   ;E9
  #F7   ;EA
  #F7   ;EB
  #F7   ;EC
  #00   ;ED
  #00   ;EE
  #00   ;EF
  #08   ;F0
  #08   ;F1
  #08   ;F2
  #10   ;F3
  #10   ;F4
  #10   ;F5
  #08   ;F6
  #08   ;F7
  #08   ;F8
  #00   ;F9
  #00   ;FA
  #00   ;FB
  #F8   ;FC
  #F8   ;FD
  #F8   ;FE
  #F0   ;FF
  #F0   ;100
  #F0   ;101
  #F8   ;102
  #F8   ;103
  #F8   ;104
  #00   ;105
  #00   ;106
  #00   ;107
  #07   ;108
  #07   ;109
  #07   ;10A
  #0E   ;10B
  #0E   ;10C
  #0E   ;10D
  #07   ;10E
  #07   ;10F
  #07   ;110
  #00   ;111
  #00   ;112
  #00   ;113
  #F9   ;114
  #F9   ;115
  #F9   ;116
  #F2   ;117
  #F2   ;118
  #F2   ;119
  #F9   ;11A
  #F9   ;11B
  #F9   ;11C
  #00   ;11D
  #00   ;11E
  #00   ;11F
  #06   ;120
  #06   ;121
  #06   ;122
  #0C   ;123
  #0C   ;124
  #0C   ;125
  #06   ;126
  #06   ;127
  #06   ;128
  #00   ;129
  #00   ;12A
  #00   ;12B
  #FA   ;12C
  #FA   ;12D
  #FA   ;12E
  #F4   ;12F
  #F4   ;130
  #F4   ;131
  #FA   ;132
  #FA   ;133
  #FA   ;134
  #00   ;135
  #00   ;136
  #00   ;137
  #05   ;138
  #05   ;139
  #05   ;13A
  #0A   ;13B
  #0A   ;13C
  #0A   ;13D
  #05   ;13E
  #05   ;13F
  #05   ;140
  #00   ;141
  #00   ;142
  #00   ;143
  #FB   ;144
  #FB   ;145
  #FB   ;146
  #F6   ;147
  #F6   ;148
  #F6   ;149
  #FB   ;14A
  #FB   ;14B
  #FB   ;14C
  #00   ;14D
  #00   ;14E
  #00   ;14F
  #04   ;150
  #04   ;151
  #04   ;152
  #08   ;153
  #08   ;154
  #08   ;155
  #04   ;156
  #04   ;157
  #04   ;158
  #00   ;159
  #00   ;15A
  #00   ;15B
  #FC   ;15C
  #FC   ;15D
  #FC   ;15E
  #F8   ;15F
  #F8   ;160
  #F8   ;161
  #FC   ;162
  #FC   ;163
  #FC   ;164
  #00   ;165
  #00   ;166
  #00   ;167
  #03   ;168
  #03   ;169
  #03   ;16A
  #06   ;16B
  #06   ;16C
  #06   ;16D
  #03   ;16E
  #03   ;16F
  #03   ;170
  #00   ;171
  #00   ;172
  #00   ;173
  #FD   ;174
  #FD   ;175
  #FD   ;176
  #FA   ;177
  #FA   ;178
  #FA   ;179
  #FD   ;17A
  #FD   ;17B
  #FD   ;17C
  #00   ;17D
  #00   ;17E
  #00   ;17F
  #02   ;180
  #02   ;181
  #02   ;182
  #04   ;183
  #04   ;184
  #04   ;185
  #02   ;186
  #02   ;187
  #02   ;188
  #00   ;189
  #00   ;18A
  #00   ;18B
  #FE   ;18C
  #FE   ;18D
  #FE   ;18E
  #FC   ;18F
  #FC   ;190
  #FC   ;191
  #FE   ;192
  #FE   ;193
  #FE   ;194
  #00   ;195
  #00   ;196
  #00   ;197
  #01   ;198
  #01   ;199
  #01   ;19A
  #02   ;19B
  #02   ;19C
  #02   ;19D
  #01   ;19E
  #01   ;19F
  #01   ;1A0
  #00   ;1A1
  #00   ;1A2
  #00   ;1A3
  #FF   ;1A4
  #FF   ;1A5
  #FF   ;1A6
  #FE   ;1A7
  #FE   ;1A8
  #FE   ;1A9
  #FF   ;1AA
  #FF   ;1AB
  #FF   ;1AC
  #00   ;1AD
  #00   ;1AE
  #00   ;1AF
  #04   ;1B0
  #04   ;1B1
  #04   ;1B2
  #08   ;1B3
  #08   ;1B4
  #08   ;1B5
  #0C   ;1B6
  #0C   ;1B7
  #0C   ;1B8
  #10   ;1B9
  #10   ;1BA
  #10   ;1BB
  #14   ;1BC
  #14   ;1BD
  #14   ;1BE
  #18   ;1BF
  #18   ;1C0
  #18   ;1C1
  #1C   ;1C2
  #1C   ;1C3
  #1C   ;1C4
  #1F   ;1C5
  #1F   ;1C6
  #1F   ;1C7
]
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Reverse bank-2 targets"; rs1-baserom RUNBOOK.md "The event rank at $7E:1125"; rs1-baserom RUNBOOK.md "5.22.4 Upper-half opcodes and the bank-9 scroll/tile-row API"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

FUN_00dad8 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STA $01
    STX $02
    XBA 
    AND #$00FF
    ASL 
    CLC 
    ADC $02
    STA $02
    TAX 
    LDA $party_record0_name_lo, X
    AND #$7FFF
    STA $04
    LDA $01
    AND #$00C0
    CMP #$0040
    BEQ loc_015B4B
    LDA #$0003
    STA $08
    LDA $04

  loc_015B0E:
    AND #$001F
    STA $06
    LDA $01
    AND #$00FF
    CLC 
    ADC $06
    BIT #$0080
    BEQ loc_015B23
    LDA #$0000

  loc_015B23:
    BIT #$0020
    BEQ loc_015B2B
    LDA #$001F

  loc_015B2B:
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $06
    LDA $04
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    ORA $06
    STA $04
    DEC $08
    BNE loc_015B0E
    BRA loc_015B62

  loc_015B4B:
    LDA $01
    AND #$001F
    STA $06
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $06
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $06
    STA $04

  loc_015B62:
    LDX $02
    STA $party_record0_name_lo, X
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00db73 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $06
    STX $04
    CMP #$00
    BNE loc_015B95
    JSR $&FUN_00c52e

  loc_015B95:
    LDX $04
    JSR $&FUN_00c4fc
    LDA $06
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$03
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $02
    TAX 
    SEP #$20
    LDA #$01
    XBA 
    LDA $@binary_015910, X
    LDX $04
    JSR $&FUN_00dad8
    LDA #$07
    STA $01

  loc_015BC7:
    LDA #$08
    SEC 
    SBC $01
    ASL 
    XBA 
    LDX $02
    LDA $@binary_015910+1, X
    LDX $04
    JSR $&FUN_00dad8
    LDA #$08
    SEC 
    SBC $01
    ASL 
    INC 
    XBA 
    LDX $02
    LDA $@binary_015910+2, X
    LDX $04
    JSR $&FUN_00dad8
    DEC $01
    BNE loc_015BC7
    LDX $04
    JSR $&Bank02_FarCall_DEAB
    PLB 
    REP #$20
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00dc04 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $08
    STX $02
    LDY $0004, X
    STY $06
    LDA #$04
    STA $01

  loc_015C28:
    LDX $06
    LDA $08
    JSR $&FUN_00db73
    REP #$20
    LDA $06
    CLC 
    ADC #$0020
    STA $06
    SEP #$20
    DEC $01
    BNE loc_015C28
    LDA $08
    INC 
    CMP #$98
    BCC loc_015C48
    LDA #$00

  loc_015C48:
    PLB 
    REP #$20
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015C57 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    STA $01
    XBA 
    STA $06
    XBA 
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$8A08
    TAX 
    STX $02
    SEP #$20
    LDA $06
    XBA 
    LDA $01, S
    JSR $&code_0156EA
    CMP #$00
    REP #$20
    BNE loc_015C9D
    JMP $&code_015CFB

  loc_015C9D:
    STX $04
    LDA $02
    STA $party_record0_name_lo, X
    SEP #$20
    LDA $01
    STA $0002, X
    XBA 
    LDA $06
    XBA 
    JSR $&code_01568A
    REP #$20
    TXA 
    LDX $04
    STA $party_record0_name_hi, X
    JSR $&code_016353
    PHX 
    LDX $04
    TYA 
    STA $party_record0_header_08_09, X
    PLA 
    STA $party_record0_character_id, X
    TYA 
    CLC 
    ADC #$0101
    AND #$FEFE
    TAX 
    LDA $06
    AND #$00F0
    ORA #$0020
    JSR $&display_object_actor_ops.Bank02_FarCall_CD9E
    TXA 
    LDX $04
    STA $0006, X
    LDX $04
    JSR $&code_0157AF
    LDX $04
    LDY $party_roster_hp, X
    LDA $0006, X
    TAX 
    LDA #$087F
    JSR $&display_object_actor_ops.Bank02_FarCall_CEC1
    LDX $04
    LDA #$0001
}

code_015CFB {
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_DD07 {
    JSR $&code_015D0B
    RTL 
}

code_015D0B {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    JSR $&code_015C57
    CMP #$00
    BEQ loc_015D29
    STZ $000C, X
    LDA #$01

  loc_015D29:
    INC $000C, X
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015D34 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    LDA $party_record0_header_08_09, X
    STA $01
    TYA 
    CLC 
    ADC $party_record0_character_id, X
    SEP #$20
    STZ $03
    ASL $01
    ASL 
    ASL 
    ASL 
    REP #$20
    LSR 
    LSR 
    CLC 
    ADC $&engine_core.loc_0001F1+7

  loc_015D5D:
    STA $04
    TAX 
    LDA $01
    AND #$00FF
    TAY 
    LDA #$0000
    JSR $&code_014789
    LDA $04
    CLC 
    ADC #$0040
    DEC $02
    BNE loc_015D5D
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_DD82 {
    JSR $&code_015D86
    RTL 
}

code_015D86 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $03
    LDA $0000, X
    BEQ loc_015DD2
    JSR $&code_015D34
    LDX $03
    DEC $000C, X
    LDA $000C, X
    AND #$00FF
    BNE loc_015DD7
    LDA $0004, X
    BEQ loc_015DD2
    TAX 
    JSR $&Bank02_FarCall_DE88
    LDX $03
    STZ $0004, X
    LDA $0006, X
    BEQ loc_015DD2
    TAX 
    JSR $&display_object_actor_ops.Bank02_FarCall_CE8E
    LDX $03
    STZ $0006, X

  loc_015DD2:
    LDX $03
    STZ $0000, X

  loc_015DD7:
    PLB 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015DE3 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    STA $01
    STX $02
    LDY $party_record0_name_hi, X
    TYX 
    JSR $&Bank02_FarCall_DFF2
    STA $04
    LDA $01
    AND #$10
    BEQ loc_015E0B
    LDA $&engine_core.loc_0001F1+1D
    STA $04

  loc_015E0B:
    LDA $04
    ASL 
    ASL 
    PHA 
    LDA $01
    EOR #$20
    AND #$E0
    ORA $01, S
    XBA 
    PLA 
    LDA #$00
    REP #$20
    STA $04
    LDY $02
    LDX $0006, Y
    JSR $&display_object_actor_ops.Bank02_FarCall_CFC1
    TXA 
    CLC 
    ADC $04
    TAX 
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015E39 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    CLC 
    REP #$20
    TYA 
    ADC $party_record0_character_id, X
    TAY 
    SEP #$20
    STY $01
    LDA $01
    AND #$1F
    ASL 
    ASL 
    ASL 
    XBA 
    LDA $02
    AND #$1F
    XBA 
    REP #$20
    LSR 
    LSR 
    CLC 
    ADC $&engine_core.loc_0001F1+7
    TAX 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015E6F {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STA $06
    STX $04
    STY $02
    TXY 
    LDX $party_record0_name_lo, Y
    LDA $1E000C, X
    TAX 
    SEP #$20
    LDA $1E0000, X
    BEQ loc_015F02
    STA $01

  loc_015E96:
    LDA $1E0001, X
    INX 
    STX $08
    CMP #$80
    BCS loc_015ED1
    PHP 
    SEI 
    XBA 
    LDA #$0B
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$B96B
    PHA 
    LDY $04
    LDA $06
    PLX 
    LDY $02
    JSR $&code_015440
    SEP #$20
    LDX $04
    INX 
    INX 
    STX $04
    BRA loc_015EFC

  loc_015ED1:
    SEC 
    SBC #$80
    PHP 
    SEI 
    XBA 
    LDA #$08
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$BD28
    TAX 
    LDA $06
    AND #$FC00
    LDY $02
    JSR $&code_01553F
    SEP #$20

  loc_015EFC:
    LDX $08
    DEC $01
    BNE loc_015E96

  loc_015F02:
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_015F10 {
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
    XBA 
    STA $01
    XBA 
    PHA 
    AND #$F0
    LSR 
    LSR 
    LSR 
    STA $02
    STZ $03
    PLA 
    AND #$0F
    XBA 
    LDA #$00
    REP #$20
    LSR 
    LSR 
    PHA 
    LDA $01
    AND #$0040
    BNE loc_015F42
    PLA 
    CLC 
    ADC $02
    BRA loc_015F46

  loc_015F42:
    PLA 
    SEC 
    SBC $02

  loc_015F46:
    PHX 
    CLC 
    ADC $01, S
    PLX 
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

code_015F56 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    STA $06
    STX $04
    STY $02
    TXY 
    LDX $party_record0_name_lo, Y
    LDA $1E000C, X
    TAX 
    SEP #$20
    LDA $1E0000, X
    STA $01
    BNE code_015F80
    JMP $&code_015FFE

  code_015F80:
    LDA $1E0001, X
    INX 
    PHA 
    LDA $1E0001, X
    INX 
    STX $08
    LDX $02
    XBA 
    LDA $07
    XBA 
    JSR $&code_015F10
    PLA 
    PHX 
    CMP #$80
    BCS loc_015FCB
    PHP 
    SEI 
    XBA 
    LDA #$0B
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$B96B
    PHA 
    LDY $04
    LDA $06
    PLX 
    PLY 
    JSR $&code_015440
    SEP #$20
    LDX $04
    INX 
    INX 
    STX $04
    BRA loc_015FF5

  loc_015FCB:
    SEC 
    SBC #$80
    PHP 
    SEI 
    XBA 
    LDA #$08
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    REP #$20
    CLC 
    ADC #$BD28
    TAX 
    LDA $06
    AND #$FC00
    PLY 
    JSR $&code_01553F
    SEP #$20

  loc_015FF5:
    LDX $08
    DEC $01
    BEQ code_015FFE
    JMP $&code_015F80
}

code_015FFE {
    REP #$20
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01600C {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    STZ $&engine_core.loc_0001F1+23
    DEC $&engine_core.loc_0001F1+23
    AND #$0020
    BEQ loc_01605B
    STY $&engine_core.loc_0001F1+23
    SEP #$20
    LDA $0009, X
    INC 
    LSR 
    CLC 
    ADC $party_record0_sex_hand, X
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$40
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $&engine_core.loc_0001F1+23
    STA $&engine_core.loc_0001F1+23
    LDA $&engine_core.loc_0001F1+7
    CLC 
    ADC #$0280
    CMP $&engine_core.loc_0001F1+23
    BCC loc_01605B
    STA $&engine_core.loc_0001F1+23

  loc_01605B:
    PLP 
    PLD 
    RTS 
}

code_01605E {
    PHD 
    PHP 
    REP #$20
    PHB 
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STA $02
    TXA 
    LSR 
    LSR 
    PHA 
    TXA 
    SEP #$20
    AND #$03
    INC 
    STA $01
    PLX 
    LDA $@display_objects.binary_0F313B, X

  loc_01607B:
    DEC $01
    BEQ loc_016083
    ASL 
    ASL 
    BRA loc_01607B

  loc_016083:
    REP #$20
    AND #$00C0
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $02
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016099 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0010
    TCD 
    TCS 
    LDA $11, S
    SEP #$20
    XBA 
    STA $12
    XBA 
    STX $04
    STY $02
    LDA $0003, X
    BIT #$04
    BEQ loc_0160C1
    LDA $12
    ORA #$20
    STA $12
    LDA $0003, X

  loc_0160C1:
    JSR $&display_object_actor_ops.Bank02_FarCall_C7C4
    CMP #$00
    BNE loc_0160CE
    LDA $12
    AND #$DF
    STA $12

  loc_0160CE:
    LDA $12
    LDX $04
    JSR $&code_015DE3
    STX $06
    LDA $12
    LDX $04
    LDY $02
    JSR $&code_01600C
    REP #$20
    LDX $04
    LDA $party_record0_sex_hand, X
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $party_record0_header_08_09, X
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $10
    LDA $party_record0_character_id, X
    AND #$00FF
    CLC 
    ADC $10
    STA $10
    LDA $0009, X
    AND #$00FF
    STA $0C

  loc_016111:
    LDA $06
    STA $08
    LDA $02
    STA $0E
    LDX $04
    LDA $12
    AND #$0040
    BEQ loc_01612D
    LDA $party_record0_header_08_09, X
    AND #$00FF
    CLC 
    ADC $08
    STA $08

  loc_01612D:
    LDA $party_record0_header_08_09, X
    AND #$00FF
    STA $0A

  loc_016135:
    LDA $12
    BIT #$0040
    BEQ loc_01613E
    DEC $08

  loc_01613E:
    BIT #$0010
    BEQ loc_016147
    LDA $08
    BRA loc_01614E

  loc_016147:
    LDA $08
    LDX $10
    JSR $&code_01605E

  loc_01614E:
    LDX $0E
    CPX $&engine_core.loc_0001F1+23
    BCS loc_016158
    ORA #$2000

  loc_016158:
    STA $party_record0_name_lo, X
    INX 
    INX 
    STX $0E
    LDA $12
    AND #$0040
    BNE loc_016168
    INC $08

  loc_016168:
    INC $10
    DEC $0A
    BNE loc_016135
    LDA $06
    CLC 
    ADC #$0010
    STA $06
    LDA $02
    CLC 
    ADC #$0040
    STA $02
    DEC $0C
    BNE loc_016111
    STA $11, S
    TSC 
    CLC 
    ADC #$0010
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01618E {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000E
    TCD 
    TCS 
    LDA $0F, S
    SEP #$20
    XBA 
    STA $10
    XBA 
    STX $04
    STY $02
    LDA $0003, X
    BIT #$04
    BEQ loc_0161B6
    LDA $10
    ORA #$20
    STA $10
    LDA $0003, X

  loc_0161B6:
    JSR $&display_object_actor_ops.Bank02_FarCall_C7C4
    CMP #$00
    BNE loc_0161C3
    LDA $10
    AND #$DF
    STA $10

  loc_0161C3:
    LDA $10
    LDX $04
    JSR $&code_015DE3
    STX $06
    LDA $10
    LDX $04
    LDY $02
    JSR $&code_01600C
    REP #$20
    LDX $04
    LDA $0009, X
    AND #$00FF
    STA $0C

  loc_0161E1:
    LDA $06
    STA $08
    LDA $02
    STA $0E
    LDX $04
    LDA $10
    AND #$0040
    BEQ loc_0161FD
    LDA $party_record0_header_08_09, X
    AND #$00FF
    CLC 
    ADC $08
    STA $08

  loc_0161FD:
    LDA $party_record0_header_08_09, X
    AND #$00FF
    STA $0A

  loc_016205:
    LDA $10
    AND #$0040
    BEQ loc_01620E
    DEC $08

  loc_01620E:
    LDA $08
    LDX $0E
    CPX $&engine_core.loc_0001F1+23
    BCS loc_01621A
    ORA #$2000

  loc_01621A:
    STA $party_record0_name_lo, X
    INX 
    INX 
    STX $0E
    LDA $10
    AND #$0040
    BNE loc_01622A
    INC $08

  loc_01622A:
    DEC $0A
    BNE loc_016205
    LDA $06
    CLC 
    ADC #$0010
    STA $06
    LDA $02
    CLC 
    ADC #$0040
    STA $02
    DEC $0C
    BNE loc_0161E1
    STA $0F, S
    TSC 
    CLC 
    ADC #$000E
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_E24E {
    JSR $&code_016252
    RTL 
}

code_016252 {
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
    XBA 
    LDA $0002, X
    CMP #$FE
    BCC loc_01626B
    JSR $&code_016099
    BRA loc_01626E

  loc_01626B:
    JSR $&code_01618E

  loc_01626E:
    PLP 
    PLD 
    RTS 
}

code_016271 {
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
    PHX 
    JSR $&code_015E39
    TXY 
    PLX 
    PLA 
    JSR $&code_016252
    PLP 
    PLD 
    RTS 
}

code_01628B {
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
    LDA #$03
    JSR $&display_object_actor_ops.Bank02_FarCall_D056
    REP #$20
    LDA $81F8
    STA $0002, X
    LDA #$4800
    STA $000C, X
    LDA #$0800
    STA $0005, X
    SEP #$20
    LDA #$7F
    STA $0004, X
    LDA #$01
    STA $0000, X
    JSR $&display_object_actor_ops.Bank02_FarCall_D0B8
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_E2CA {
    JSR $&code_0162CE
    RTL 
}

code_0162CE {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    STX $07
    LDA #$20
    STA $04
    LDA #$20
    STA $03
    STZ $06
    STZ $05
    LDA #$20
    STA $02

  loc_0162F0:
    LDA #$20
    STA $01

  loc_0162F4:
    LDA $02
    DEC 
    XBA 
    LDA $01
    DEC 
    ASL 
    ASL 
    ASL 
    REP #$20
    LSR 
    LSR 
    CLC 
    ADC $07
    TAX 
    LDA $0000, X
    SEP #$20
    BEQ loc_01632F
    LDA $01
    DEC 
    CMP $03
    BCS loc_016316
    STA $03

  loc_016316:
    CMP $05
    BEQ loc_01631E
    BCC loc_01631E
    STA $05

  loc_01631E:
    LDA $02
    DEC 
    CMP $04
    BCS loc_016327
    STA $04

  loc_016327:
    CMP $06
    BEQ loc_01632F
    BCC loc_01632F
    STA $06

  loc_01632F:
    DEC $01
    BNE loc_0162F4
    DEC $02
    BNE loc_0162F0
    LDX $03
    LDY $05
    REP #$20
    LDA $05
    SEC 
    SBC $03
    CLC 
    ADC #$0101
    TAY 
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016353 {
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
    STX $02
    LDX #$0800
    JSR $&display_object_spawn.code_010186
    STX $06
    LDA #$00
    LDX $06
    LDY #$0800
    JSR $&code_014789
    LDX $02
    LDA $0003, X
    STZ $05
    STZ $04
    BIT #$C0
    BEQ loc_016392
    BIT #$80
    BNE loc_01638E
    LDA #$10
    STA $04
    BRA loc_016392

  loc_01638E:
    LDA #$18
    STA $04

  loc_016392:
    LDX $02
    JSR $&code_01574A
    REP #$20
    INX 
    INX 
    INX 
    LDA #$0001
    LDY $04
    BNE loc_0163AA
    LDY $06
    JSR $&code_015440
    BRA loc_0163B1

  loc_0163AA:
    PHY 
    LDY $06
    JSR $&code_0154C7
    PLY 

  loc_0163B1:
    SEP #$20
    LDY $02
    LDX $party_record0_name_lo, Y
    LDA $1E000E, X
    BIT #$80
    REP #$20
    BEQ loc_0163DC
    LDA $04
    BNE loc_0163D2
    LDA #$0001
    LDX $02
    LDY $06
    JSR $&code_015E6F
    BRA loc_0163DC

  loc_0163D2:
    LDA #$0001
    LDX $02
    LDY $06
    JSR $&code_015F56

  loc_0163DC:
    LDX $06
    JSR $&code_0162CE
    PHX 
    PHY 
    LDX $06
    JSR $&display_object_spawn.code_0101B2
    PLY 
    PLX 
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

Bank02_Thunk_E3F6 {
    JSR $&code_0163FA
    RTL 
}

code_0163FA {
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
    LDY $0008, X
    LDA $000A, X
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e41a {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDA $party_record0_name_hi, X
    STA $7F8210
    LDA $0006, X
    STA $7F8212
    PLP 
    PLD 
    RTS 
}

FUN_00e435 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX #$81FC
    STZ $party_record0_name_hi, X
    STZ $0006, X
    JSR $&FUN_00e41a
    PLP 
    PLD 
    RTS 
}

FUN_00e44e {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX #$81FC
    AND #$00FF
    PHA 
    LDA $0006, X
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    JSR $&FUN_00e41a
    PLP 
    PLD 
    RTS 
}

FUN_00e46f {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX #$81FC
    AND #$00FF
    PHA 
    LDA $0006, X
    SEC 
    SBC $01, S
    STA $0006, X
    PLA 
    JSR $&FUN_00e41a
    PLP 
    PLD 
    RTS 
}

FUN_00e490 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX #$81FC
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&FUN_00e41a
    PLP 
    PLD 
    RTS 
}

FUN_00e4b1 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDX #$81FC
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    SEC 
    SBC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&FUN_00e41a
    PLP 
    PLD 
    RTS 
}

FUN_00e4d2 {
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
    SEP #$20
    XBA 
    LDA #$40
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001F1+7
    TAX 
    LDY $&engine_core.loc_0001F1+7
    LDA #$0800
    SEC 
    SBC $01, S
    JSR $&code_0147EC
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e506 {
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
    SEP #$20
    XBA 
    LDA #$02
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001F1+7
    TAY 
    LDX $&engine_core.loc_0001F1+7
    LDA #$0800
    SEC 
    SBC $01, S
    JSR $&FUN_00c865
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e53a {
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
    SEP #$20
    XBA 
    LDA #$40
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001F1+7
    TAY 
    LDX $&engine_core.loc_0001F1+7
    LDA #$0800
    SEC 
    SBC $01, S
    JSR $&FUN_00c865
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e56e {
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
    SEP #$20
    XBA 
    LDA #$02
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001F1+7
    TAX 
    LDY $&engine_core.loc_0001F1+7
    LDA #$0800
    SEC 
    SBC $01, S
    JSR $&code_0147EC
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e5a2 {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA #$02
    STA $01
    LDY #$0000
    LDX #$0000

  loc_0165BF:
    LDA $8210, Y
    STA $L_BG2HOFS, X
    INY 
    LDA $8210, Y
    STA $L_BG2HOFS, X
    INX 
    INY 
    DEC $01
    BNE loc_0165BF
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e5db {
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
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$B040
    TAX 
    LDY $820C
    PEA $0020
    SEP #$20
    LDA #$15
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&code_0148EC
    PLX 
    REP #$20
    TSC 
    CLC 
    ADC #$0006
    TCS 
    SEP #$20
    JSR $&Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e622 {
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
    LDX $820C
    JSR $&FUN_00c51f
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e63f {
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
    LDX $820C
    JSR $&Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e65c {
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
    LDX $820C
    JSR $&FUN_00c524
    LDX $820C
    JSR $&Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e67f {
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
    LDX $820C
    JSR $&FUN_00c52e
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e69c {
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
    LDX $820C
    JSR $&FUN_00c4fc
    LDX $820C
    JSR $&Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e6bf {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STA $01
    STZ $02
    XBA 
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $01
    ASL 
    CLC 
    ADC $81F8
    TAX 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e6eb {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $04
    STY $02
    CMP $0009, X
    BCS loc_016731
    LDA $0008, X
    STA $01
    LDA $04
    CLC 
    ADC $03
    CLC 
    ADC $000B, X
    XBA 
    LDA $02
    CLC 
    ADC $000A, X
    JSR $&FUN_00e6bf

  loc_016723:
    LDA $0001, X
    AND #$DF
    STA $0001, X
    INX 
    INX 
    DEC $01
    BNE loc_016723

  loc_016731:
    PLB 
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_01673B {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $04
    STY $02
    CMP $0009, X
    BCS loc_016786
    LDA $0008, X
    STA $01
    LDA $04
    CLC 
    ADC $03
    CLC 
    ADC $000B, X
    XBA 
    LDA $02
    CLC 
    ADC $000A, X
    JSR $&FUN_00e6bf

  loc_016773:
    LDA $0001, X
    AND #$FC
    STA $0001, X
    LDA #$00
    STA $0000, X
    INX 
    INX 
    DEC $01
    BNE loc_016773

  loc_016786:
    PLB 
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.22 The $7F display-object pool and its spawn/free routines"; rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD"; rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class".

FUN_00e790 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    TYA 
    CLC 
    ADC $000A, X
    STA $02
    LDA $0008, X
    STA $04
    SEP #$20
    LDA $05
    DEC 
    STA $05
    CLC 
    ADC $03
    XBA 
    LDA $02
    JSR $&FUN_00e6bf

  loc_0167C5:
    TXY 
    SEC 
    REP #$20
    TXA 
    SBC #$0040
    TAX 
    SEP #$20
    PHX 
    LDA #$00
    XBA 
    LDA $04
    ASL 
    JSR $&code_0147EC
    PLX 
    DEC $05
    BNE loc_0167C5
    LDA #$00
    XBA 
    LDA $04
    ASL 
    TAY 
    LDA #$00
    JSR $&code_014789
    PLB 
    REP #$20
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00e7fa {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    TYA 
    CLC 
    ADC $000A, X
    STA $02
    LDA $0008, X
    STA $04
    SEP #$20
    LDA $05
    STA $07
    LDA $03
    XBA 
    LDA $02
    JSR $&FUN_00e6bf

  loc_01682D:
    LDA $04
    STA $06
    PHX 

  loc_016832:
    LDA $0001, X
    ORA #$20
    STA $0001, X
    INX 
    INX 
    DEC $06
    BNE loc_016832
    PLX 
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $07
    BNE loc_01682D
    PLB 
    REP #$20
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

FUN_00e85e {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    LDA #$0400
    STA $01
    LDX $81F8

  loc_01687A:
    LDA $0000, X
    BEQ loc_016885
    ORA #$2000
    STA $0000, X

  loc_016885:
    INX 
    INX 
    DEC $01
    BNE loc_01687A
    SEP #$20
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016895 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX #$0800
    JSR $&display_object_spawn.code_010186
    STX $8216
    LDY #$0800
    LDA #$00
    JSR $&code_014789
    LDX #$0280
    JSR $&display_object_spawn.code_010186
    STX $8218
    LDY #$0280
    LDA #$00
    JSR $&code_014789
    LDX #$0100
    JSR $&display_object_spawn.code_010186
    STX $8260
    LDY #$0100
    LDA #$00
    JSR $&code_014789
    REP #$20
    LDA #$004F
    STA $01
    LDX $8218
    STX $821A

  loc_0168E7:
    TXA 
    CLC 
    ADC #$0008
    STA $0006, X
    TAX 
    DEC $01
    BNE loc_0168E7
    LDX #$821C
    LDY #$0040
    LDA #$0000
    JSR $&code_014789
    LDA #$000E
    JSR $&Bank02_FarCall_DE09
    STX $825C
    LDA #$000E
    JSR $&Bank02_FarCall_DE09
    STX $825E
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}