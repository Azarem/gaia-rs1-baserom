; Module (Phase 9, scripts/import/code-modules.mjs): sprite records: allocation, attributes, OAM commit.
---------------------------------------------

?BANK 02

?INCLUDE 'bank09_head'
?INCLUDE 'display_object_actor_ops'
?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_spawn'
?INCLUDE 'engine_core'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_strength         0016
!party_record0_intelligence     001A
!party_record0_compassion       001C
!party_record0_stats_mirror_lo  001E
!L_M7A                          00211B
!L_M7B                          00211C
!L_MPYL                         002134
!L_MPYM                         002135
!L_MPYH                         002136
!L_WRMPYA                       004202
!L_RDMPYL                       004216

---------------------------------------------

code_01691C {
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
    JSR $&code_0172E9
    LDX $825C
    JSR $&display_object_engine.Bank02_FarCall_DE88
    LDX $825E
    JSR $&display_object_engine.Bank02_FarCall_DE88
    LDX $8260
    JSR $&display_object_spawn.code_0101B2
    LDX $8216
    JSR $&display_object_spawn.code_0101B2
    LDX $8218
    JSR $&display_object_spawn.code_0101B2
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016957 {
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
    JSR $&code_016A2C
    PLB 
    PLP 
    PLD 
    RTS 
}

code_016973 {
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
    JSR $&code_016A58
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00e98f {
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
    XBA 
    STA $01
    XBA 
    REP #$20
    AND #$00FF
    STA $02
    LDA $821A
    STA $06
    LDX $821A

  loc_0169B2:
    TXY 
    LDX $0006, Y
    BEQ loc_0169EE
    DEC $02
    BNE loc_0169B2
    STX $821A
    TYX 
    STZ $0006, X
    LDX $06

  loc_0169C5:
    STX $04
    LDA $01
    JSR $&display_object_engine.FUN_00c411
    CPX #$0000
    BEQ loc_0169E6
    TXA 
    LDY $04
    STA $0000, Y
    LDA #$0002
    STA $0004, Y
    LDX $0006, Y
    BNE loc_0169C5
    LDX $06
    BRA loc_0169EE

  loc_0169E6:
    LDX $06
    JSR $&code_0169FA
    LDX #$0000

  loc_0169EE:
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

code_0169FA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    TXY 
    BEQ loc_016A23

  loc_016A06:
    STY $01
    LDX $0000, Y
    BEQ loc_016A10
    JSR $&display_object_engine.Bank02_FarCall_DB90

  loc_016A10:
    LDX $01
    STZ $0000, X
    LDA $821A
    LDY $0006, X
    STA $0006, X
    STX $821A
    BNE loc_016A06

  loc_016A23:
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016A2C {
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
    LDX $8216
    LDA #$20
    XBA 
    LDA #$40
    XBA 
    JSR $&display_object_engine.code_0144C4
    CPX #$0000
    BEQ loc_016A55
    LDA #$03
    STA $0000, X
    REP #$20
    STZ $0012, X
    SEP #$20

  loc_016A55:
    PLP 
    PLD 
    RTS 
}

code_016A58 {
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
    LDY $0012, X
    BEQ loc_016A78
    TYX 
    JSR $&code_0169FA
    LDX $02
    REP #$20
    STZ $0012, X
    SEP #$20

  loc_016A78:
    STZ $0000, X
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00ea83 {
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
    LDX $8260
    LDA #$10
    STA $01

  loc_016A97:
    LDA $0000, X
    BEQ loc_016AA4
    LDA $0001, X
    SEC 
    SBC $02
    BEQ loc_016AD6

  loc_016AA4:
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_016A97
    LDX $8260
    LDA #$10
    STA $01

  loc_016AB9:
    LDA $0000, X
    BEQ loc_016AD1
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_016AB9
    LDX #$0000
    BRA loc_016AD6

  loc_016AD1:
    LDA #$01
    STA $0000, X

  loc_016AD6:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_016ADD {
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
    PHX 
    LDY $0008, X
    TYX 
    JSR $&display_object_actor_ops.Bank02_FarCall_CE8E
    PLX 
    LDY #$0010
    LDA #$00
    JSR $&display_object_engine.code_014789
    PLP 
    PLD 
    RTS 
}

FUN_00eafd {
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
    LDA $090000, X
    AND #$7F
    STA $01
    STZ $02
    STZ $03

  loc_016B15:
    INX 
    INX 
    INX 
    LDA $090001, X
    AND #$7F
    CMP $02
    BCC loc_016B24
    STA $02

  loc_016B24:
    LDA $090002, X
    AND #$7F
    CMP $03
    BCC loc_016B30
    STA $03

  loc_016B30:
    DEC $01
    BNE loc_016B15
    LDA $03
    LSR 
    LSR 
    LSR 
    INC 
    XBA 
    LDA $02
    LSR 
    LSR 
    LSR 
    INC 
    TAX 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00eb4a {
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
    STY $04
    STX $02
    STA $01
    LDA $05
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $01
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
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
    ADC $02
    STA $02
    LDA $04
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
    ADC $02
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

FUN_00ebb7 {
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
    XBA 
    STA $04
    XBA 
    STX $02
    REP #$20
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$000E
    TAX 
    LDA $01
    AND #$001F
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
    ADC $821C, X
    TAX 
    LDY $02
    SEP #$20
    LDA $8262
    BNE loc_016C0A
    LDA $04
    XBA 
    LDA #$01
    JSR $&FUN_00f027
    BRA loc_016C0F

  loc_016C0A:
    LDA #$01
    JSR $&FUN_00f0d8

  loc_016C0F:
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00ec18 {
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
    STX $04
    STA $0001, X
    LDY $0008, X
    BEQ loc_016C35
    JMP $&code_016D0B

  loc_016C35:
    TXY 
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@bank09_head.data_09B000, X
    STA $0006, Y
    TAX 
    JSR $&FUN_00eafd
    TXA 
    LDX $04
    SEP #$20
    INC 
    AND #$FE
    STA $0004, X
    STA $06
    XBA 
    INC 
    AND #$FE
    STA $0005, X
    REP #$20
    PHP 
    SEI 
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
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
    TAX 
    SEP #$20
    PHX 
    JSR $&display_object_spawn.code_010186
    STX $02
    PLY 
    LDA #$00
    JSR $&display_object_engine.code_014789
    LDY $04
    LDX $0006, Y
    LDA $090001, X
    STA $0002, Y
    LDA $090002, X
    STA $0003, Y
    LDA $090000, X
    AND #$7F
    STA $01

  loc_016CA9:
    INX 
    INX 
    INX 
    LDA $090002, X
    PHA 
    AND #$7F
    LSR 
    LSR 
    LSR 
    XBA 
    PLA 
    AND #$80
    STA $07
    LDA $090001, X
    LSR 
    ORA $07
    STA $07
    LSR 
    LSR 
    AND #$0F
    TAY 
    PHX 
    LDA $06
    LDX $02
    JSR $&FUN_00eb4a
    TXY 
    PLX 
    PHX 
    LDA $090000, X
    AND #$7F
    XBA 
    LDA $07
    XBA 
    TYX 
    JSR $&FUN_00ebb7
    PLX 
    DEC $01
    BNE loc_016CA9
    LDY $04
    LDX $0004, Y
    LDA #$E0
    JSR $&display_object_actor_ops.Bank02_FarCall_CD9E
    REP #$20
    TXA 
    LDX $04
    STA $0008, X
    TAX 
    LDY $02
    LDA #$087F
    JSR $&display_object_actor_ops.Bank02_FarCall_CEC1
    TXA 
    LDX $04
    STA $000A, X
    SEP #$20
}

code_016D0B {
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

FUN_00ed19 {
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
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@bank09_head.data_09B000, X
    TAX 
    SEP #$20
    LDY $02
    LDA $090000, X
    AND #$7F
    STA $0014, Y
    LDA $090001, X
    STA $001E, Y
    LDA $090002, X
    STA $001F, Y
    LDY $825C
    LDA $090000, X
    AND #$80
    BEQ loc_016D5E
    LDY $825E

  loc_016D5E:
    TYX 
    JSR $&display_object_engine.Bank02_FarCall_DFF2
    LDX $02
    STA $0015, X
    LDA $01
    JSR $&FUN_00ea83
    REP #$20
    TXA 
    LDX $02
    STA $0010, X
    TAX 
    SEP #$20
    LDA $01
    JSR $&FUN_00ec18
    LDX $02
    LDY $0010, X
    LDA $0004, Y
    LSR 
    XBA 
    LDA $0005, Y
    LSR 
    PHP 
    SEI 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    XBA 
    LDA $0016, X
    XBA 
    JSR $&FUN_00e98f
    REP #$20
    TXA 
    LDX $02
    STA $0012, X
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00edb5 {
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
    STX $02
    LDA $0015, X
    STA $01
    LDY $0010, X
    LDX $000A, Y
    STX $04
    LDA $0004, Y
    LSR 
    STA $06
    LDA $0005, Y
    LSR 
    STA $07
    LDX $02
    LDY $0012, X
    STZ $09

  loc_016DE7:
    STZ $08

  loc_016DE9:
    LDA $09
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0003, Y
    LDA $08
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0002, Y
    LDX $0000, Y
    LDA $08
    ASL 
    REP #$20
    AND #$00FF
    CLC 
    ADC $04
    STA $0004, X
    SEP #$20
    LDA $01
    STA $0006, X
    LDX $0006, Y
    TXY 
    LDA $08
    INC 
    STA $08
    CMP $06
    BCC loc_016DE9
    REP #$20
    LDA $04
    CLC 
    ADC #$0020
    STA $04
    SEP #$20
    LDA $09
    INC 
    STA $09
    CMP $07
    BCC loc_016DE7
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

binary_016E43 {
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
    STX $02
    INY 
    INY 
    INY 
    STY $04
    LDA $0015, X
    STA $01
    REP #$20
    LDY $0012, X
    LDX $04

  loc_016E66:
    LDA $090001, X
    AND #$7F7F
    STA $0002, Y
    SEP #$20
    LDA $090001, X
    AND #$80
    LSR 
    STA $08
    LDA $090002, X
    AND #$80
    ORA $08
    STA $party_record0_name_hi, Y
    REP #$20
    LDA $090000, X
    LSR 
    LSR 
    AND #$0038
    TAX 
    LDA $&engine_core.code_000220, X
    STA $06
    LDX $04
    LDA $090000, X
    AND #$001F
    CLC 
    ADC $06
    LDX $party_record0_name_lo, Y
    STA $party_record0_name_hi, X
    SEP #$20
    LDA $01
    STA $0006, X
    REP #$20
    LDA $04
    CLC 
    ADC #$0003
    TAX 
    STA $04
    LDA $0006, Y
    TAY 
    BNE loc_016E66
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
---------------------------------------------

FUN_00eecd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000A
    TCD 
    TCS 
    LDA $0B, S
    SEP #$20
    LDA $party_record0_strength, X
    STA $01
    LDA $0001, X
    AND #$C0
    STA $0C
    LDA $0001, X
    AND #$10
    ASL 
    ASL 
    EOR $0C
    STA $0C
    REP #$20
    LDA $party_record0_stats_mirror_lo, X
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $party_record0_name_hi, X
    STA $02
    LDA $001F, X
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $0006, X
    STA $04
    LDA $party_record0_name_hi, X
    STA $06
    LDA $0006, X
    STA $08
    LDY $0012, X
    SEP #$20
    BNE loc_016F2A
    JMP $&code_016FA3

  loc_016F2A:
    LDX $party_record0_name_lo, Y
    LDA $0C
    EOR $party_record0_name_hi, Y
    STA $party_record0_name_lo, X
    LDA $0002, Y
    REP #$20
    AND #$00FF
    CLC 
    ADC $02
    STA $0A
    LDA $0C
    AND #$0040
    BEQ loc_016F51
    LDA $06
    ASL 
    SEC 
    SBC $0A
    BRA loc_016F57

  loc_016F51:
    LDA $0A
    CLC 
    ADC #$0010

  loc_016F57:
    CMP #$0110
    BCC loc_016F5F
    LDA #$0111

  loc_016F5F:
    SEC 
    SBC #$0010
    STA $0002, X
    LDA $0003, Y
    AND #$00FF
    CLC 
    ADC $04
    STA $0A
    LDA $0C
    AND #$0080
    BEQ loc_016F80
    LDA $08
    ASL 
    SEC 
    SBC $0A
    BRA loc_016F86

  loc_016F80:
    LDA $0A
    CLC 
    ADC #$0010

  loc_016F86:
    CMP #$0100
    BCC loc_016F8E
    LDA #$0100

  loc_016F8E:
    SEC 
    SBC #$0010
    SEP #$20
    STA $0001, X
    PHY 
    LDA $01
    JSR $&display_object_engine.FUN_00c3fd
    PLX 
    LDY $0006, X
    BNE loc_016F2A
}

code_016FA3 {
    REP #$20
    STA $0B, S
    TSC 
    CLC 
    ADC #$000A
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00efb1 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDY $0012, X
    BEQ loc_016FD0

  loc_016FC1:
    STY $01
    LDX $party_record0_name_lo, Y
    JSR $&display_object_engine.FUN_00c402
    LDX $01
    LDY $0006, X
    BNE loc_016FC1

  loc_016FD0:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00efd7 {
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
    LDA #$08
    STA $01
    LDX #$821C

  loc_016FEA:
    LDY $party_record0_name_lo, X
    BEQ loc_017000
    CLC 
    REP #$20
    TXA 
    ADC #$0002
    TAX 
    SEP #$20
    DEC $01
    BNE loc_016FEA
    LDX #$0000

  loc_017000:
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f006 {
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
    LDA #$08

  loc_017017:
    ROL $01
    ROR $02
    DEC 
    BNE loc_017017
    LDA $02
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f027 {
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
    STA $02
    XBA 
    PHA 
    AND #$80
    STA $04
    BEQ loc_01704B
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20

  loc_01704B:
    PLA 
    AND #$40
    STA $03

  loc_017050:
    LDA #$08
    STA $01

  loc_017054:
    LDA $04
    BEQ loc_01705A
    DEX 
    DEX 

  loc_01705A:
    LDA $140000, X
    LSR $03
    BEQ loc_017067
    JSR $&FUN_00f006
    ASL $03

  loc_017067:
    STA $0000, Y
    LDA $140001, X
    LSR $03
    BEQ loc_017077
    JSR $&FUN_00f006
    ASL $03

  loc_017077:
    STA $0001, Y
    INY 
    INY 
    LDA $04
    BNE loc_017082
    INX 
    INX 

  loc_017082:
    DEC $01
    BNE loc_017054
    LDA $04
    BEQ loc_017094
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20

  loc_017094:
    LDA #$08
    STA $01

  loc_017098:
    LDA $04
    BEQ loc_01709D
    DEX 

  loc_01709D:
    LDA $140000, X
    LSR $03
    BEQ loc_0170AA
    JSR $&FUN_00f006
    ASL $03

  loc_0170AA:
    STA $0000, Y
    LDA $04
    BNE loc_0170B2
    INX 

  loc_0170B2:
    INY 
    LDA #$00
    STA $0000, Y
    INY 
    DEC $01
    BNE loc_017098
    LDA $04
    BEQ loc_0170CB
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20

  loc_0170CB:
    DEC $02
    BNE loc_017050
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f0d8 {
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
    STA $02
    XBA 
    PHA 
    AND #$80
    STA $04
    BEQ loc_0170FC
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20

  loc_0170FC:
    PLA 
    AND #$40
    STA $03

  code_017101:
    LDA #$08
    STA $01

  loc_017105:
    LDA $04
    BEQ loc_01710B
    DEX 
    DEX 

  loc_01710B:
    LDA $140000, X
    LSR $03
    BEQ loc_017118
    JSR $&FUN_00f006
    ASL $03

  loc_017118:
    STA $0000, Y
    STA $05
    LDA $140001, X
    LSR $03
    BEQ loc_01712A
    JSR $&FUN_00f006
    ASL $03

  loc_01712A:
    STA $0001, Y
    ORA $05
    STA $05
    INY 
    INY 
    LDA $04
    BNE loc_017139
    INX 
    INX 

  loc_017139:
    DEC $01
    BNE loc_017105
    LDA $04
    BEQ loc_01714B
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20

  loc_01714B:
    LDA #$08
    STA $01

  loc_01714F:
    LDA $04
    BEQ loc_017154
    DEX 

  loc_017154:
    LDA $140000, X
    LSR $03
    BEQ loc_017161
    JSR $&FUN_00f006
    ASL $03

  loc_017161:
    STA $0000, Y
    ORA $05
    STA $0001, Y
    LDA $04
    BNE loc_01716E
    INX 

  loc_01716E:
    INY 
    INY 
    DEC $01
    BNE loc_01714F
    LDA $04
    BEQ loc_017182
    CLC 
    REP #$20
    TXA 
    ADC #$0018
    TAX 
    SEP #$20

  loc_017182:
    DEC $02
    BEQ loc_017189
    JMP $&code_017101

  loc_017189:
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

code_017197 {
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
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00f1ae {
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
    JSR $&FUN_00f216
    CMP #$00
    BNE loc_0171DA
    JSR $&FUN_00efd7
    CPX #$0000
    BEQ loc_0171DA
    REP #$20
    LDA $01
    STA $0000, X
    SEP #$20

  loc_0171DA:
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f1e2 {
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
    JSR $&FUN_00f216
    CMP #$00
    BNE loc_01720E
    JSR $&FUN_00efd7
    CPX #$0000
    BEQ loc_01720E
    REP #$20
    LDA $01
    STA $0000, X
    SEP #$20

  loc_01720E:
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f216 {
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
    LDA #$0008
    STA $01
    STZ $03
    LDY #$821C
    TXA 

  loc_01722F:
    CMP $0002, Y
    BNE loc_017236
    INC $03

  loc_017236:
    INY 
    INY 
    INY 
    INY 
    DEC $01
    BNE loc_01722F
    LDA $03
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

FUN_00f24b {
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
    LDX $825C
    CMP #$07
    BNE loc_017267
    LDX $825E

  loc_017267:
    STX $01
    XBA 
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
    CLC 
    ADC #$B040
    TAX 
    LDY $01
    PEA $0020
    SEP #$20
    LDA #$15
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&display_object_engine.code_0148EC
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $01
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f2ae {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$00FF
    BIT #$0080
    BEQ loc_0172C3
    ORA #$FF80

  loc_0172C3:
    TAX 
    PLP 
    PLD 
    RTS 
}

FUN_00f2c7 {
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
    JSR $&display_object_engine.code_014459
    XBA 
    LDA #$03
    XBA 
    BIT #$20
    BEQ loc_0172E2
    XBA 
    LDA #$02
    XBA 

  loc_0172E2:
    XBA 
    STA $party_record0_strength, X
    PLP 
    PLD 
    RTS 
}

code_0172E9 {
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
    LDX $8260

  loc_0172FC:
    STX $02
    LDA $0000, X
    BEQ loc_017306
    JSR $&code_016ADD

  loc_017306:
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_0172FC
    LDX #$821C
    LDY #$0010
    LDA #$00
    JSR $&display_object_engine.code_014789
    LDA #$40
    STA $01
    LDX $8216

  loc_017328:
    LDA $0000, X
    BEQ loc_01733F
    LDY $0012, X
    BEQ loc_01733F
    PHX 
    TYX 
    JSR $&code_0169FA
    PLX 
    REP #$20
    STZ $0012, X
    SEP #$20

  loc_01733F:
    CLC 
    REP #$20
    TXA 
    ADC #$0020
    TAX 
    SEP #$20
    DEC $01
    BNE loc_017328
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_017355 [
  #00   ;00
  #00   ;01
  #7D   ;02
  #18   ;03
  #41   ;04
  #2D   ;05
  #20   ;06
  #3B   ;07
  #00   ;08
  #40   ;09
  #20   ;0A
  #3B   ;0B
  #41   ;0C
  #2D   ;0D
  #7D   ;0E
  #18   ;0F
  #00   ;10
  #00   ;11
  #82   ;12
  #E7   ;13
  #BE   ;14
  #D2   ;15
  #DF   ;16
  #C4   ;17
  #00   ;18
  #C0   ;19
  #DF   ;1A
  #C4   ;1B
  #BE   ;1C
  #D2   ;1D
  #82   ;1E
  #E7   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #C0   ;23
  #DF   ;24
  #C4   ;25
  #BE   ;26
  #D2   ;27
  #82   ;28
  #E7   ;29
  #00   ;2A
  #00   ;2B
  #7D   ;2C
  #18   ;2D
  #41   ;2E
  #2D   ;2F
  #20   ;30
  #3B   ;31
  #00   ;32
  #40   ;33
  #20   ;34
  #3B   ;35
  #41   ;36
  #2D   ;37
  #7D   ;38
  #18   ;39
  #00   ;3A
  #00   ;3B
  #82   ;3C
  #E7   ;3D
  #BE   ;3E
  #D2   ;3F
  #DF   ;40
  #C4   ;41
  #00   ;42
  #C0   ;43
]
---------------------------------------------

code_017399 {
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
    STA $01
    STX $02
    XBA 
    ASL 
    PHP 
    SEI 
    REP #$20
    AND #$001E
    CLC 
    ADC $02
    TAX 
    LDA $020000, X
    PHP 
    SEI 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA $01
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    SEP #$20
    LDA $L_MPYH
    STA $04
    LDA $L_MPYM
    STA $05
    LDA $L_MPYL
    STA $06
    PLP 
    ROL $06
    ROL $05
    ROL $04
    ROL $06
    ROL $05
    ROL $04
    LDA $04
    XBA 
    LDA $05
    TAX 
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

code_017411 {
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
    XBA 
    STA $04
    STA $000D, X
    XBA 
    STX $02
    LDX #$&binary_017355
    JSR $&code_017399
    LDX $02
    CLC 
    ADC $party_record0_intelligence, X
    STA $party_record0_intelligence, X
    LDA #$00
    XBA 
    REP #$20
    BIT #$0080
    BEQ loc_017448
    ORA #$FF80

  loc_017448:
    ADC $party_record0_name_hi, X
    STA $party_record0_name_hi, X
    SEP #$20
    LDA $04
    XBA 
    LDA $01
    LDX #$F377
    JSR $&code_017399
    LDX $02
    CLC 
    ADC $party_record0_compassion, X
    STA $party_record0_compassion, X
    LDA #$00
    XBA 
    REP #$20
    BIT #$0080
    BEQ loc_017471
    ORA #$FF80

  loc_017471:
    ADC $0006, X
    STA $0006, X
    JSR $&FUN_00eecd
    LDX $02
    JSR $&FUN_00efb1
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

FUN_00f48a {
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
    PHX 
    TXY 
    LDX $0012, Y
    JSR $&code_0169FA
    PLX 
    REP #$20
    STZ $0012, X
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00f4af {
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
    STA $01
    STX $02
    JSR $&FUN_00f2c7
    JSR $&FUN_00eecd
    LDX $02
    JSR $&FUN_00efb1
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f4da {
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
    STA $01
    STX $03
    INC $&engine_core.code_000027+1
    JSR $&FUN_00f48a
    LDA $02
    LDX $03
    JSR $&FUN_00f2c7
    LDA $01
    LDX $03
    JSR $&FUN_00ed19
    LDX $03
    JSR $&FUN_00edb5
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

FUN_00f510 {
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
    REP #$20
    STA $01
    STX $02
    XBA 
    LDA #$0000
    XBA 
    JSR $&FUN_00f4da
    DEC $8028
    PLB 
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00f53f {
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
    REP #$20
    STA $01
    STY $03
    STX $05
    JSR $&FUN_00f4da
    LDA $03
    JSR $&FUN_00f2ae
    LDY $05
    LDA $0001, Y
    AND #$0010
    BEQ loc_017576
    TXA 
    EOR #$FFFF
    INC 
    TAX 

  loc_017576:
    TXA 
    LDX $05
    CLC 
    ADC $0004, X
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    CLC 
    ADC $0006, X
    STA $0006, X
    JSR $&FUN_00eecd
    LDX $05
    JSR $&FUN_00efb1
    DEC $8028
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

FUN_00f5a7 {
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
    REP #$20
    STA $01
    STY $03
    STX $05
    JSR $&FUN_00f4da
    LDA $03
    JSR $&FUN_00f2ae
    LDY $05
    LDA $0001, Y
    AND #$0010
    BEQ loc_0175DE
    TXA 
    EOR #$FFFF
    INC 
    TAX 

  loc_0175DE:
    TXA 
    LDX $05
    CLC 
    ADC $0004, X
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0006, X
    JSR $&FUN_00eecd
    LDX $05
    JSR $&FUN_00efb1
    DEC $8028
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

FUN_00f60e {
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
    REP #$20
    STA $01
    STY $03
    STX $05
    JSR $&FUN_00f4da
    LDA $03
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    CLC 
    ADC $0006, X
    STA $0006, X
    JSR $&FUN_00eecd
    LDX $05
    JSR $&FUN_00efb1
    DEC $8028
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

FUN_00f665 {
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
    REP #$20
    STA $01
    STY $03
    STX $05
    JSR $&FUN_00f4da
    LDA $03
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0006, X
    JSR $&FUN_00eecd
    LDX $05
    JSR $&FUN_00efb1
    DEC $8028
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

FUN_00f6bb {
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
    REP #$20
    STY $03
    STX $05
    LDA $03
    JSR $&FUN_00f2ae
    LDY $05
    LDA $0001, Y
    AND #$0010
    BEQ loc_0176ED
    TXA 
    EOR #$FFFF
    INC 
    TAX 

  loc_0176ED:
    TXA 
    LDX $05
    CLC 
    ADC $0004, X
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    CLC 
    ADC $0006, X
    STA $0006, X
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

FUN_00f713 {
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
    REP #$20
    STY $03
    STX $05
    LDA $03
    JSR $&FUN_00f2ae
    LDY $05
    LDA $0001, Y
    AND #$0010
    BEQ loc_017745
    TXA 
    EOR #$FFFF
    INC 
    TAX 

  loc_017745:
    TXA 
    LDX $05
    CLC 
    ADC $0004, X
    STA $0004, X
    LDA $04
    JSR $&FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0006, X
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