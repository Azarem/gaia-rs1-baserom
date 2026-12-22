?BANK 01

?INCLUDE 'map_screen'
?INCLUDE 'module_01_D836'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_status_flags     000C
!party_roster_hp                000E
!party_record0_levels_max_fire_wind 0030
!CGADD                          2121
!DMAP4                          4340
!BBAD4                          4341
!A1T4L                          4342
!A1B4                           4344
!DAS4L                          4345
!DAS4H                          4346
!DMAP5                          4350
!BBAD5                          4351
!A1T5L                          4352
!A1B5                           4354
!DAS5L                          4355
!DAS5H                          4356

---------------------------------------------

code_00EF79 {
    LDX $96
    LDA $FF00, X
    BIT #$02
    BNE loc_00EF8C
    BIT #$01
    BNE loc_00EF89
    BRL loc_00F18B

  loc_00EF89:
    BRL loc_00F219

  loc_00EF8C:
    BIT #$01
    BNE loc_00EF93
    BRL loc_00F08F

  loc_00EF93:
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$08
    BCC loc_00EF9F
    LDA $0E

  loc_00EF9F:
    STA $FF01, X
    REP #$20
    AND $0D
    TAX 
    LDA $@data_01FEE0, X
    AND $0D
    LDX $96
    CLC 
    ADC $FF40, X
    TAX 
    SEP #$20
    PHX 
    LDY #$0002

  loc_00EFBA:
    LDA $party_record0_name_lo, X
    CLC 
    ROR 
    PHP 
    STA $party_record0_name_lo, X
    LDA $0020, X
    CLC 
    ROR 
    BCC loc_00EFD7
    STA $0020, X
    LDA $party_record0_name_lo, X
    ORA #$80
    STA $party_record0_name_lo, X
    BRA loc_00EFDA

  loc_00EFD7:
    STA $0020, X

  loc_00EFDA:
    PLP 
    BCC loc_00EFE5
    LDA $0020, X
    ORA #$80
    STA $0020, X

  loc_00EFE5:
    LDA $0001, X
    CLC 
    ROR 
    PHP 
    STA $0001, X
    LDA $0021, X
    CLC 
    ROR 
    BCC loc_00F002
    STA $0021, X
    LDA $0001, X
    ORA #$80
    STA $0001, X
    BRA loc_00F005

  loc_00F002:
    STA $0021, X

  loc_00F005:
    PLP 
    BCC loc_00F010
    LDA $0021, X
    ORA #$80
    STA $0021, X

  loc_00F010:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00EFBA
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0200
    TAX 
    SEP #$20
    LDY #$0002

  loc_00F02B:
    LDA $party_record0_name_lo, X
    CLC 
    ROR 
    PHP 
    STA $party_record0_name_lo, X
    LDA $0020, X
    CLC 
    ROR 
    BCC loc_00F048
    STA $0020, X
    LDA $party_record0_name_lo, X
    ORA #$80
    STA $party_record0_name_lo, X
    BRA loc_00F04B

  loc_00F048:
    STA $0020, X

  loc_00F04B:
    PLP 
    BCC loc_00F056
    LDA $0020, X
    ORA #$80
    STA $0020, X

  loc_00F056:
    LDA $0001, X
    CLC 
    ROR 
    PHP 
    STA $0001, X
    LDA $0021, X
    CLC 
    ROR 
    BCC loc_00F073
    STA $0021, X
    LDA $0001, X
    ORA #$80
    STA $0001, X
    BRA loc_00F076

  loc_00F073:
    STA $0021, X

  loc_00F076:
    PLP 
    BCC loc_00F081
    LDA $0021, X
    ORA #$80
    STA $0021, X

  loc_00F081:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F02B
    RTS 

  loc_00F08F:
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$08
    BCC loc_00F09B
    LDA $0E

  loc_00F09B:
    STA $FF01, X
    REP #$20
    AND $0D
    TAX 
    LDA $@data_01FEE0, X
    AND $0D
    LDX $96
    CLC 
    ADC $FF40, X
    TAX 
    SEP #$20
    PHX 
    LDY #$0002

  loc_00F0B6:
    LDA $party_record0_name_lo, X
    CLC 
    ROL 
    PHP 
    STA $party_record0_name_lo, X
    LDA $0020, X
    CLC 
    ROL 
    BCC loc_00F0D3
    STA $0020, X
    LDA $party_record0_name_lo, X
    ORA #$01
    STA $party_record0_name_lo, X
    BRA loc_00F0D6

  loc_00F0D3:
    STA $0020, X

  loc_00F0D6:
    PLP 
    BCC loc_00F0E1
    LDA $0020, X
    ORA #$01
    STA $0020, X

  loc_00F0E1:
    LDA $0001, X
    CLC 
    ROL 
    PHP 
    STA $0001, X
    LDA $0021, X
    CLC 
    ROL 
    BCC loc_00F0FE
    STA $0021, X
    LDA $0001, X
    ORA #$01
    STA $0001, X
    BRA loc_00F101

  loc_00F0FE:
    STA $0021, X

  loc_00F101:
    PLP 
    BCC loc_00F10C
    LDA $0021, X
    ORA #$01
    STA $0021, X

  loc_00F10C:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F0B6
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0200
    TAX 
    SEP #$20
    LDY #$0002

  loc_00F127:
    LDA $party_record0_name_lo, X
    CLC 
    ROL 
    PHP 
    STA $party_record0_name_lo, X
    LDA $0020, X
    CLC 
    ROL 
    BCC loc_00F144
    STA $0020, X
    LDA $party_record0_name_lo, X
    ORA #$01
    STA $party_record0_name_lo, X
    BRA loc_00F147

  loc_00F144:
    STA $0020, X

  loc_00F147:
    PLP 
    BCC loc_00F152
    LDA $0020, X
    ORA #$01
    STA $0020, X

  loc_00F152:
    LDA $0001, X
    CLC 
    ROL 
    PHP 
    STA $0001, X
    LDA $0021, X
    CLC 
    ROL 
    BCC loc_00F16F
    STA $0021, X
    LDA $0001, X
    ORA #$01
    STA $0001, X
    BRA loc_00F172

  loc_00F16F:
    STA $0021, X

  loc_00F172:
    PLP 
    BCC loc_00F17D
    LDA $0021, X
    ORA #$01
    STA $0021, X

  loc_00F17D:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F127
    RTS 

  loc_00F18B:
    REP #$20
    LDX $96
    LDA $FF40, X
    TAX 
    JSR $&code_00F1B4
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F1B4
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F1B4
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F1B4
    SEP #$20
    RTS 
}

code_00F1B4 {
    LDA $party_record0_name_lo, X
    STA $9E
    LDA $020E, X
    STA $party_record0_name_lo, X
    LDA $020C, X
    STA $020E, X
    LDA $020A, X
    STA $020C, X
    LDA $0208, X
    STA $020A, X
    LDA $0206, X
    STA $0208, X
    LDA $0204, X
    STA $0206, X
    LDA $0202, X
    STA $0204, X
    LDA $0200, X
    STA $0202, X
    LDA $party_roster_hp, X
    STA $0200, X
    LDA $party_record0_status_flags, X
    STA $party_roster_hp, X
    LDA $party_record0_character_id, X
    STA $party_record0_status_flags, X
    LDA $party_record0_header_08_09, X
    STA $party_record0_character_id, X
    LDA $0006, X
    STA $party_record0_header_08_09, X
    LDA $party_record0_name_hi, X
    STA $0006, X
    LDA $0002, X
    STA $party_record0_name_hi, X
    LDA $9E
    STA $0002, X
    RTS 

  loc_00F219:
    REP #$20
    LDX $96
    LDA $FF40, X
    TAX 
    JSR $&code_00F242
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F242
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F242
    TXA 
    CLC 
    ADC #$0010
    TAX 
    JSR $&code_00F242
    SEP #$20
    RTS 
}

code_00F242 {
    LDA $party_record0_name_lo, X
    STA $9E
    LDA $0002, X
    STA $party_record0_name_lo, X
    LDA $party_record0_name_hi, X
    STA $0002, X
    LDA $0006, X
    STA $party_record0_name_hi, X
    LDA $party_record0_header_08_09, X
    STA $0006, X
    LDA $party_record0_character_id, X
    STA $party_record0_header_08_09, X
    LDA $party_record0_status_flags, X
    STA $party_record0_character_id, X
    LDA $party_roster_hp, X
    STA $party_record0_status_flags, X
    LDA $0200, X
    STA $party_roster_hp, X
    LDA $0202, X
    STA $0200, X
    LDA $0204, X
    STA $0202, X
    LDA $0206, X
    STA $0204, X
    LDA $0208, X
    STA $0206, X
    LDA $020A, X
    STA $0208, X
    LDA $020C, X
    STA $020A, X
    LDA $020E, X
    STA $020C, X
    LDA $9E
    STA $020E, X
    RTS 
}

code_00F2A7 {
    JSR $&code_00EF79
}

code_00F2AA {
    JSR $&code_00EF79
}

code_00F2AD {
    JSR $&code_00EF79
    JSR $&code_00EF79
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    JSR $&code_00FA15
    RTS 
}
---------------------------------------------

binary_00F2E2 {
    JSR $&code_00F31D
}
---------------------------------------------

code_00F2E5 {
    JSR $&code_00F31D
}

code_00F2E8 {
    JSR $&code_00F31D
    JSR $&code_00F31D
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    JSR $&code_00FA15
    RTS 
}

code_00F31D {
    LDX $96
    LDA $FF00, X
    BIT #$01
    BNE loc_00F329
    BRL loc_00F3A7

  loc_00F329:
    LDA $FF01, X
    INC 
    CMP #$08
    BCC loc_00F333
    LDA $0E

  loc_00F333:
    STA $FF01, X
    REP #$20
    AND $0D
    TAX 
    LDA $@data_01FEE0, X
    AND $0D
    LDX $96
    CLC 
    ADC $FF40, X
    TAX 
    SEP #$20
    PHX 
    LDY #$0004

  loc_00F34E:
    LDA $party_record0_name_lo, X
    CLC 
    ROR 
    BCC loc_00F357
    ORA #$80

  loc_00F357:
    STA $party_record0_name_lo, X
    LDA $0001, X
    CLC 
    ROR 
    BCC loc_00F363
    ORA #$80

  loc_00F363:
    STA $0001, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F34E
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0200
    TAX 
    SEP #$20
    LDY #$0004

  loc_00F381:
    LDA $party_record0_name_lo, X
    CLC 
    ROR 
    BCC loc_00F38A
    ORA #$80

  loc_00F38A:
    STA $party_record0_name_lo, X
    LDA $0001, X
    CLC 
    ROR 
    BCC loc_00F396
    ORA #$80

  loc_00F396:
    STA $0001, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F381
    RTS 

  loc_00F3A7:
    LDA $FF01, X
    INC 
    CMP #$08
    BCC loc_00F3B1
    LDA $0E

  loc_00F3B1:
    STA $FF01, X
    REP #$20
    AND $0D
    TAX 
    LDA $@data_01FEE0, X
    AND $0D
    LDX $96
    CLC 
    ADC $FF40, X
    TAX 
    SEP #$20
    PHX 
    LDY #$0004

  loc_00F3CC:
    LDA $party_record0_name_lo, X
    CLC 
    ROL 
    BCC loc_00F3D5
    ORA #$01

  loc_00F3D5:
    STA $party_record0_name_lo, X
    LDA $0001, X
    CLC 
    ROL 
    BCC loc_00F3E1
    ORA #$01

  loc_00F3E1:
    STA $0001, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F3CC
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0200
    TAX 
    SEP #$20
    LDY #$0004

  loc_00F3FF:
    LDA $party_record0_name_lo, X
    CLC 
    ROL 
    BCC loc_00F408
    ORA #$01

  loc_00F408:
    STA $party_record0_name_lo, X
    LDA $0001, X
    CLC 
    ROL 
    BCC loc_00F414
    ORA #$01

  loc_00F414:
    STA $0001, X
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_00F3FF
    RTS 
}
---------------------------------------------

binary_00F425 {
    JSR $&code_00F428
}

code_00F428 {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$08
    BCC loc_00F434
    LDA $0E

  loc_00F434:
    STA $FF01, X
    REP #$20
    AND #$0007
    TAX 
    LDA $@data_01FEF8, X
    AND $0D
    LDX $96
    CLC 
    ADC $FF40, X
    TAX 
    SEP #$20
    PHX 
    LDA $party_record0_name_lo, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE00
    PLX 
    LDA $0001, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $FE01
    LDA $0010, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE02
    PLX 
    LDA $0011, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE03
    PLX 
    LDA $0020, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $party_record0_name_lo, X
    LDA $0021, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0001, X
    LDA $party_record0_levels_max_fire_wind, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0010, X
    LDA $0031, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0011, X
    LDA $FE00
    STA $0020, X
    LDA $FE01
    STA $0021, X
    LDA $FE02
    STA $party_record0_levels_max_fire_wind, X
    LDA $FE03
    STA $0031, X
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0200
    TAX 
    SEP #$20
    LDA $party_record0_name_lo, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE00
    PLX 
    LDA $0001, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $FE01
    LDA $0010, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE02
    PLX 
    LDA $0011, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    STA $FE03
    PLX 
    LDA $0020, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $party_record0_name_lo, X
    LDA $0021, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0001, X
    LDA $party_record0_levels_max_fire_wind, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0010, X
    LDA $0031, X
    CLC 
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@data_01FF00, X
    PLX 
    STA $0011, X
    LDA $FE00
    STA $0020, X
    LDA $FE01
    STA $0021, X
    LDA $FE02
    STA $party_record0_levels_max_fire_wind, X
    LDA $FE03
    STA $0031, X
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F5F6 {
    LDX $96
    LDA $FF00, X
    REP #$20
    AND #$000F
    ASL 
    TAX 
    SEP #$20
    JMP ($&code_list_00F607, X)
}

code_list_00F607 [
  &code_00F61B   ;00
  &code_00F68E   ;01
  &code_00F701   ;02
  &code_00F774   ;03
  &code_00F7E7   ;04
  &module_01_D836.code_00EF78   ;05
  &module_01_D836.code_00EF78   ;06
  &module_01_D836.code_00EF78   ;07
  &code_00F88E   ;08
  &code_00F937   ;09
]

code_00F61B {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$10
    BCC loc_00F627
    LDA $0E

  loc_00F627:
    STA $FF01, X
    BIT #$01
    BNE loc_00F65C
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F65C:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0040
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0240
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F68E {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$10
    BCC loc_00F69A
    LDA $0E

  loc_00F69A:
    STA $FF01, X
    BIT #$01
    BNE loc_00F6CF
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F6CF:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0080
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0280
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F701 {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$10
    BCC loc_00F70D
    LDA $0E

  loc_00F70D:
    STA $FF01, X
    BIT #$01
    BNE loc_00F742
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F742:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    SEC 
    SBC #$0040
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$01C0
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F774 {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$10
    BCC loc_00F780
    LDA $0E

  loc_00F780:
    STA $FF01, X
    BIT #$01
    BNE loc_00F7B5
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F7B5:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    SEC 
    SBC #$0080
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0180
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F7E7 {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$03
    BCC loc_00F7F3
    LDA $0E

  loc_00F7F3:
    STA $FF01, X
    BEQ loc_00F85C
    CMP #$02
    BEQ loc_00F82A
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F82A:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0040
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0240
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F85C:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0080
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0280
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F88E {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$04
    BCC loc_00F89A
    LDA $0E

  loc_00F89A:
    STA $FF01, X
    BIT #$01
    BNE loc_00F8D3
    BIT #$02
    BNE loc_00F905
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F8D3:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0040
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0240
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F905:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0080
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0280
    STA $D2
    SEP #$20
    BRL code_00FA15
}

code_00F937 {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$04
    BCC loc_00F943
    LDA $0E

  loc_00F943:
    STA $FF01, X
    BIT #$01
    BNE loc_00F97C
    BIT #$02
    BNE loc_00F9AD
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0200
    STA $D2
    SEP #$20
    BRL code_00FA15

  loc_00F97C:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    SEC 
    SBC #$0040
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$01C0
    STA $D2
    SEP #$20
    BRA code_00FA15

  loc_00F9AD:
    REP #$20
    LDX $96
    LDA $FF80, X
    STA $D0
    LDA $FF40, X
    SEC 
    SBC #$0080
    STA $D2
    SEP #$20
    JSR $&code_00F9DE
    REP #$20
    LDX $96
    LDA $FF80, X
    CLC 
    ADC #$0100
    STA $D0
    LDA $FF40, X
    CLC 
    ADC #$0180
    STA $D2
    SEP #$20
    BRA code_00FA15
}
---------------------------------------------

code_00F9DE {
    PHB 
    PHK 
    PLB 
    LDA #$10
    TRB $1204
    LDX $D0
    STX $120D
    LDA #$C0
    STA $120C
    LDA #$01
    STA $DMAP4
    LDA #$18
    STA $BBAD4
    LDX $D2
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA #$40
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    PLB 
    RTS 
}

code_00FA15 {
    PHB 
    PHK 
    PLB 
    LDA #$20
    TRB $1204
    LDX $D0
    STX $16C6
    LDA #$C0
    STA $16C5
    LDA #$01
    STA $DMAP5
    LDA #$18
    STA $BBAD5
    LDX $D2
    STX $A1T5L
    LDA #$7E
    STA $A1B5
    LDA #$40
    STA $DAS5L
    LDA #$00
    STA $DAS5H
    LDA #$20
    TSB $1204
    PLB 
    RTS 
}
---------------------------------------------

binary_00FA4C {
    LDX $96
    LDA $FF01, X
    INC 
    CMP #$20
    BCC loc_00FA58
    LDA $0E

  loc_00FA58:
    STA $FF01, X
    BIT #$10
    BEQ loc_00FA63
    AND #$0F
    EOR #$0F

  loc_00FA63:
    REP #$20
    AND $0D
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $FF40, X
    STA $D2
    LDA $FF00, X
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    STA $D0
    SEP #$20
    PHB 
    PHK 
    PLB 
    LDA #$10
    TRB $1204
    LDA $D0
    STA $CGADD
    LDA #$00
    STA $DMAP4
    LDA #$22
    STA $BBAD4
    LDX $D2
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA #$20
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    PLB 
    RTS 
}
---------------------------------------------

binary_00FAB2 [
  #EE   ;00
  #0F   ;01
  #FC   ;02
  #FF   ;03
  #B7   ;04
  #DB   ;05
  #F8   ;06
  #EF   ;07
  #F5   ;08
  #71   ;09
  #DF   ;0A
  #BF   ;0B
  #4D   ;0C
  #BE   ;0D
  #B0   ;0E
  #BC   ;0F
  #F3   ;10
  #BE   ;11
  #BF   ;12
  #FE   ;13
  #BF   ;14
  #7B   ;15
  #EB   ;16
  #FF   ;17
  #FF   ;18
  #EF   ;19
  #7F   ;1A
  #6F   ;1B
  #FF   ;1C
  #E7   ;1D
  #41   ;1E
  #F5   ;1F
  #FA   ;20
  #DF   ;21
  #FF   ;22
  #7C   ;23
  #CE   ;24
  #FF   ;25
  #FF   ;26
  #37   ;27
  #3C   ;28
  #EF   ;29
  #EF   ;2A
  #79   ;2B
  #F1   ;2C
  #F3   ;2D
  #7F   ;2E
  #8F   ;2F
  #B3   ;30
  #FA   ;31
  #ED   ;32
  #DF   ;33
  #B7   ;34
  #FF   ;35
  #D7   ;36
  #EF   ;37
  #FF   ;38
  #FF   ;39
  #8C   ;3A
  #D4   ;3B
  #7E   ;3C
  #BA   ;3D
  #EB   ;3E
  #FF   ;3F
  #EC   ;40
  #FF   ;41
  #FF   ;42
  #FB   ;43
  #FA   ;44
  #FF   ;45
  #6F   ;46
  #BB   ;47
  #F6   ;48
  #F5   ;49
  #7F   ;4A
  #FB   ;4B
  #6F   ;4C
  #38   ;4D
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
  #80   ;8C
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
  #01   ;D7
  #00   ;D8
  #00   ;D9
  #00   ;DA
  #00   ;DB
  #00   ;DC
  #00   ;DD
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
  #00   ;F9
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
  #00   ;10E
  #00   ;10F
  #00   ;110
  #00   ;111
  #00   ;112
  #00   ;113
  #00   ;114
  #00   ;115
  #00   ;116
  #00   ;117
  #00   ;118
  #00   ;119
  #00   ;11A
  #00   ;11B
  #00   ;11C
  #00   ;11D
  #00   ;11E
  #00   ;11F
  #00   ;120
  #00   ;121
  #00   ;122
  #00   ;123
  #00   ;124
  #00   ;125
  #00   ;126
  #00   ;127
  #00   ;128
  #00   ;129
  #00   ;12A
  #00   ;12B
  #00   ;12C
  #00   ;12D
  #00   ;12E
  #00   ;12F
  #00   ;130
  #00   ;131
  #00   ;132
  #00   ;133
  #00   ;134
  #00   ;135
  #00   ;136
  #00   ;137
  #00   ;138
  #00   ;139
  #00   ;13A
  #00   ;13B
  #00   ;13C
  #00   ;13D
  #00   ;13E
  #00   ;13F
  #00   ;140
  #80   ;141
  #00   ;142
  #00   ;143
  #00   ;144
  #00   ;145
  #00   ;146
  #00   ;147
  #00   ;148
  #00   ;149
  #00   ;14A
  #00   ;14B
  #00   ;14C
  #00   ;14D
  #5F   ;14E
  #FB   ;14F
  #39   ;150
  #02   ;151
  #DD   ;152
  #7E   ;153
  #3A   ;154
  #7C   ;155
  #3E   ;156
  #FF   ;157
  #FF   ;158
  #FD   ;159
  #FE   ;15A
  #FC   ;15B
  #BF   ;15C
  #EF   ;15D
  #EC   ;15E
  #86   ;15F
  #4F   ;160
  #97   ;161
  #7A   ;162
  #7E   ;163
  #7E   ;164
  #9C   ;165
  #BF   ;166
  #DF   ;167
  #BD   ;168
  #FC   ;169
  #EC   ;16A
  #BF   ;16B
  #BE   ;16C
  #F3   ;16D
  #4C   ;16E
  #5E   ;16F
  #BC   ;170
  #66   ;171
  #DF   ;172
  #CF   ;173
  #FF   ;174
  #7F   ;175
  #FF   ;176
  #FD   ;177
  #3D   ;178
  #B7   ;179
  #E6   ;17A
  #BD   ;17B
  #07   ;17C
  #B6   ;17D
  #F2   ;17E
  #DB   ;17F
  #EC   ;180
  #EE   ;181
  #BC   ;182
  #BE   ;183
  #FA   ;184
  #EF   ;185
  #D5   ;186
  #EF   ;187
  #FF   ;188
  #1D   ;189
  #DA   ;18A
  #BF   ;18B
  #2F   ;18C
  #D5   ;18D
  #95   ;18E
  #FD   ;18F
  #F3   ;190
  #79   ;191
  #BE   ;192
  #F7   ;193
  #97   ;194
  #F4   ;195
  #EB   ;196
  #FB   ;197
  #DB   ;198
  #D7   ;199
  #97   ;19A
  #EF   ;19B
  #5E   ;19C
  #EC   ;19D
  #8A   ;19E
  #CD   ;19F
  #DE   ;1A0
  #DB   ;1A1
  #F7   ;1A2
  #FF   ;1A3
  #9F   ;1A4
  #EB   ;1A5
  #FF   ;1A6
  #FC   ;1A7
  #AF   ;1A8
  #FF   ;1A9
  #DF   ;1AA
  #9E   ;1AB
  #7F   ;1AC
  #6F   ;1AD
  #19   ;1AE
  #7E   ;1AF
  #BF   ;1B0
  #FD   ;1B1
  #DF   ;1B2
  #E8   ;1B3
  #BF   ;1B4
  #EF   ;1B5
  #F3   ;1B6
  #4F   ;1B7
  #FF   ;1B8
  #FD   ;1B9
  #FF   ;1BA
  #7F   ;1BB
  #EB   ;1BC
  #DF   ;1BD
  #F4   ;1BE
  #77   ;1BF
  #7B   ;1C0
  #30   ;1C1
  #6F   ;1C2
  #FF   ;1C3
  #FF   ;1C4
  #BF   ;1C5
  #FB   ;1C6
  #EF   ;1C7
  #F6   ;1C8
  #3D   ;1C9
  #EB   ;1CA
  #FF   ;1CB
  #74   ;1CC
  #77   ;1CD
  #D3   ;1CE
  #17   ;1CF
  #4B   ;1D0
  #7D   ;1D1
  #5E   ;1D2
  #CD   ;1D3
  #EE   ;1D4
  #7B   ;1D5
  #DF   ;1D6
  #6F   ;1D7
  #6F   ;1D8
  #99   ;1D9
  #FB   ;1DA
  #F7   ;1DB
  #EC   ;1DC
  #DB   ;1DD
  #61   ;1DE
  #B7   ;1DF
  #DF   ;1E0
  #7F   ;1E1
  #DF   ;1E2
  #ED   ;1E3
  #BF   ;1E4
  #FE   ;1E5
  #7E   ;1E6
  #FF   ;1E7
  #D6   ;1E8
  #F6   ;1E9
  #EB   ;1EA
  #E6   ;1EB
  #E9   ;1EC
  #4F   ;1ED
  #52   ;1EE
  #15   ;1EF
  #FF   ;1F0
  #EB   ;1F1
  #A6   ;1F2
  #ED   ;1F3
  #D7   ;1F4
  #5F   ;1F5
  #EF   ;1F6
  #3B   ;1F7
  #F7   ;1F8
  #B5   ;1F9
  #D5   ;1FA
  #9D   ;1FB
  #57   ;1FC
  #B9   ;1FD
  #80   ;1FE
  #DE   ;1FF
  #FD   ;200
  #FB   ;201
  #DF   ;202
  #35   ;203
  #FF   ;204
  #BF   ;205
  #FF   ;206
  #BF   ;207
  #53   ;208
  #BF   ;209
  #7F   ;20A
  #63   ;20B
  #72   ;20C
  #79   ;20D
  #C3   ;20E
  #B5   ;20F
  #F9   ;210
  #FB   ;211
  #6D   ;212
  #FF   ;213
  #7F   ;214
  #53   ;215
  #FF   ;216
  #FE   ;217
  #4F   ;218
  #EF   ;219
  #6F   ;21A
  #BD   ;21B
  #F2   ;21C
  #EB   ;21D
  #07   ;21E
  #74   ;21F
  #53   ;220
  #BC   ;221
  #FF   ;222
  #FF   ;223
  #FF   ;224
  #FF   ;225
  #D7   ;226
  #FE   ;227
  #79   ;228
  #EF   ;229
  #5A   ;22A
  #9B   ;22B
  #28   ;22C
  #31   ;22D
  #9D   ;22E
  #A5   ;22F
  #7C   ;230
  #FB   ;231
  #7F   ;232
  #FB   ;233
  #FF   ;234
  #FA   ;235
  #FE   ;236
  #7E   ;237
  #7F   ;238
  #7F   ;239
  #DE   ;23A
  #8F   ;23B
  #DF   ;23C
  #46   ;23D
  #34   ;23E
  #57   ;23F
  #97   ;240
  #F9   ;241
  #FB   ;242
  #FF   ;243
  #F7   ;244
  #DF   ;245
  #FF   ;246
  #77   ;247
  #BF   ;248
  #EF   ;249
  #DE   ;24A
  #EA   ;24B
  #CB   ;24C
  #6A   ;24D
  #08   ;24E
  #00   ;24F
  #10   ;250
  #00   ;251
  #00   ;252
  #00   ;253
  #00   ;254
  #00   ;255
  #00   ;256
  #00   ;257
  #00   ;258
  #00   ;259
  #00   ;25A
  #00   ;25B
  #00   ;25C
  #00   ;25D
  #04   ;25E
  #00   ;25F
  #00   ;260
  #00   ;261
  #00   ;262
  #00   ;263
  #00   ;264
  #00   ;265
  #00   ;266
  #00   ;267
  #00   ;268
  #00   ;269
  #02   ;26A
  #00   ;26B
  #00   ;26C
  #00   ;26D
  #00   ;26E
  #00   ;26F
  #00   ;270
  #08   ;271
  #00   ;272
  #00   ;273
  #00   ;274
  #00   ;275
  #02   ;276
  #00   ;277
  #00   ;278
  #20   ;279
  #00   ;27A
  #00   ;27B
  #00   ;27C
  #00   ;27D
  #00   ;27E
  #00   ;27F
  #00   ;280
  #00   ;281
  #00   ;282
  #80   ;283
  #00   ;284
  #00   ;285
  #00   ;286
  #00   ;287
  #00   ;288
  #00   ;289
  #00   ;28A
  #00   ;28B
  #00   ;28C
  #00   ;28D
  #00   ;28E
  #04   ;28F
  #80   ;290
  #80   ;291
  #00   ;292
  #00   ;293
  #00   ;294
  #00   ;295
  #00   ;296
  #00   ;297
  #00   ;298
  #00   ;299
  #00   ;29A
  #00   ;29B
  #00   ;29C
  #00   ;29D
  #00   ;29E
  #00   ;29F
  #10   ;2A0
  #00   ;2A1
  #00   ;2A2
  #00   ;2A3
  #00   ;2A4
  #00   ;2A5
  #00   ;2A6
  #00   ;2A7
  #00   ;2A8
  #00   ;2A9
  #00   ;2AA
  #00   ;2AB
  #00   ;2AC
  #00   ;2AD
  #00   ;2AE
  #00   ;2AF
  #00   ;2B0
  #20   ;2B1
  #00   ;2B2
  #00   ;2B3
  #00   ;2B4
  #00   ;2B5
  #08   ;2B6
  #00   ;2B7
  #00   ;2B8
  #00   ;2B9
  #00   ;2BA
  #00   ;2BB
  #00   ;2BC
  #00   ;2BD
  #00   ;2BE
  #00   ;2BF
  #00   ;2C0
  #00   ;2C1
  #00   ;2C2
  #00   ;2C3
  #00   ;2C4
  #01   ;2C5
  #00   ;2C6
  #00   ;2C7
  #00   ;2C8
  #00   ;2C9
  #00   ;2CA
  #00   ;2CB
  #00   ;2CC
  #00   ;2CD
  #00   ;2CE
  #00   ;2CF
  #00   ;2D0
  #02   ;2D1
  #00   ;2D2
  #00   ;2D3
  #00   ;2D4
  #00   ;2D5
  #40   ;2D6
  #00   ;2D7
  #00   ;2D8
  #00   ;2D9
  #00   ;2DA
  #00   ;2DB
  #00   ;2DC
  #00   ;2DD
  #00   ;2DE
  #00   ;2DF
  #00   ;2E0
  #00   ;2E1
  #00   ;2E2
  #00   ;2E3
  #00   ;2E4
  #00   ;2E5
  #10   ;2E6
  #00   ;2E7
  #00   ;2E8
  #00   ;2E9
  #00   ;2EA
  #00   ;2EB
  #10   ;2EC
  #00   ;2ED
  #00   ;2EE
  #00   ;2EF
  #00   ;2F0
  #00   ;2F1
  #00   ;2F2
  #00   ;2F3
  #00   ;2F4
  #00   ;2F5
  #00   ;2F6
  #00   ;2F7
  #00   ;2F8
  #00   ;2F9
  #00   ;2FA
  #00   ;2FB
  #00   ;2FC
  #00   ;2FD
  #00   ;2FE
  #00   ;2FF
  #00   ;300
  #00   ;301
  #00   ;302
  #00   ;303
  #00   ;304
  #00   ;305
  #00   ;306
  #00   ;307
  #00   ;308
  #00   ;309
  #00   ;30A
  #00   ;30B
  #00   ;30C
  #00   ;30D
  #00   ;30E
  #00   ;30F
  #00   ;310
  #00   ;311
  #00   ;312
  #00   ;313
  #02   ;314
  #00   ;315
  #00   ;316
  #00   ;317
  #00   ;318
  #00   ;319
  #00   ;31A
  #00   ;31B
  #00   ;31C
  #00   ;31D
  #00   ;31E
  #00   ;31F
  #00   ;320
  #00   ;321
  #00   ;322
  #00   ;323
  #00   ;324
  #00   ;325
  #00   ;326
  #00   ;327
  #00   ;328
  #00   ;329
  #00   ;32A
  #00   ;32B
  #00   ;32C
  #00   ;32D
  #00   ;32E
  #00   ;32F
  #00   ;330
  #00   ;331
  #00   ;332
  #00   ;333
  #10   ;334
  #00   ;335
  #02   ;336
  #00   ;337
  #00   ;338
  #00   ;339
  #00   ;33A
  #00   ;33B
  #00   ;33C
  #00   ;33D
  #00   ;33E
  #00   ;33F
  #00   ;340
  #00   ;341
  #00   ;342
  #00   ;343
  #00   ;344
  #00   ;345
  #00   ;346
  #00   ;347
  #00   ;348
  #00   ;349
  #00   ;34A
  #00   ;34B
  #00   ;34C
  #00   ;34D
  #FE   ;34E
  #C6   ;34F
  #C9   ;350
  #0D   ;351
  #F7   ;352
  #D7   ;353
  #9F   ;354
  #CF   ;355
  #FD   ;356
  #BF   ;357
  #DF   ;358
  #FF   ;359
  #5F   ;35A
  #F7   ;35B
  #9F   ;35C
  #BB   ;35D
  #7F   ;35E
  #69   ;35F
  #F7   ;360
  #BF   ;361
  #ED   ;362
  #FE   ;363
  #7F   ;364
  #7C   ;365
  #FF   ;366
  #CE   ;367
  #42   ;368
  #BC   ;369
  #7F   ;36A
  #BD   ;36B
  #EF   ;36C
  #F5   ;36D
  #3C   ;36E
  #2E   ;36F
  #3D   ;370
  #AE   ;371
  #FD   ;372
  #FD   ;373
  #E3   ;374
  #7F   ;375
  #FA   ;376
  #CF   ;377
  #FC   ;378
  #3C   ;379
  #FD   ;37A
  #DA   ;37B
  #56   ;37C
  #FA   ;37D
  #55   ;37E
  #EE   ;37F
  #5F   ;380
  #FE   ;381
  #D5   ;382
  #EB   ;383
  #7F   ;384
  #5D   ;385
  #F7   ;386
  #7E   ;387
  #FF   ;388
  #BF   ;389
  #74   ;38A
  #7B   ;38B
  #CF   ;38C
  #F2   ;38D
  #FD   ;38E
  #F4   ;38F
  #7F   ;390
  #6E   ;391
  #5F   ;392
  #FF   ;393
  #FF   ;394
  #9F   ;395
  #6E   ;396
  #9F   ;397
  #77   ;398
  #DE   ;399
  #DB   ;39A
  #17   ;39B
  #FE   ;39C
  #DF   ;39D
  #E1   ;39E
  #EE   ;39F
  #3F   ;3A0
  #FF   ;3A1
  #BF   ;3A2
  #BF   ;3A3
  #EE   ;3A4
  #FE   ;3A5
  #E7   ;3A6
  #CF   ;3A7
  #F7   ;3A8
  #EA   ;3A9
  #EC   ;3AA
  #77   ;3AB
  #FB   ;3AC
  #F9   ;3AD
  #AD   ;3AE
  #77   ;3AF
  #B6   ;3B0
  #A5   ;3B1
  #7F   ;3B2
  #FF   ;3B3
  #DF   ;3B4
  #9D   ;3B5
  #FD   ;3B6
  #72   ;3B7
  #C3   ;3B8
  #FB   ;3B9
  #F6   ;3BA
  #65   ;3BB
  #FB   ;3BC
  #EE   ;3BD
  #5A   ;3BE
  #FD   ;3BF
  #FF   ;3C0
  #7F   ;3C1
  #BA   ;3C2
  #EF   ;3C3
  #DF   ;3C4
  #FD   ;3C5
  #FB   ;3C6
  #DD   ;3C7
  #F5   ;3C8
  #EC   ;3C9
  #DB   ;3CA
  #7F   ;3CB
  #7E   ;3CC
  #8F   ;3CD
  #AA   ;3CE
  #FC   ;3CF
  #B8   ;3D0
  #F3   ;3D1
  #EA   ;3D2
  #9B   ;3D3
  #FB   ;3D4
  #DF   ;3D5
  #BF   ;3D6
  #FB   ;3D7
  #B7   ;3D8
  #FF   ;3D9
  #FE   ;3DA
  #FF   ;3DB
  #FD   ;3DC
  #D6   ;3DD
  #23   ;3DE
  #7F   ;3DF
  #9F   ;3E0
  #EF   ;3E1
  #FF   ;3E2
  #FF   ;3E3
  #FF   ;3E4
  #DE   ;3E5
  #F5   ;3E6
  #BE   ;3E7
  #EF   ;3E8
  #E2   ;3E9
  #FF   ;3EA
  #9F   ;3EB
  #F7   ;3EC
  #6D   ;3ED
  #BB   ;3EE
  #BF   ;3EF
  #FF   ;3F0
  #F7   ;3F1
  #EF   ;3F2
  #59   ;3F3
  #3F   ;3F4
  #BF   ;3F5
  #7F   ;3F6
  #EF   ;3F7
  #B5   ;3F8
  #E7   ;3F9
  #76   ;3FA
  #27   ;3FB
  #7A   ;3FC
  #C2   ;3FD
  #E9   ;3FE
  #25   ;3FF
  #CF   ;400
  #FF   ;401
  #BB   ;402
  #7F   ;403
  #EF   ;404
  #7F   ;405
  #7F   ;406
  #F7   ;407
  #6F   ;408
  #EE   ;409
  #57   ;40A
  #73   ;40B
  #61   ;40C
  #33   ;40D
]
---------------------------------------------

data_01FEC0 [
  #03   ;00
  #01   ;01
  #00   ;02
  #02   ;03
  #00   ;04
  #02   ;05
  #03   ;06
  #01   ;07
  #01   ;08
  #00   ;09
  #02   ;0A
  #03   ;0B
  #02   ;0C
  #03   ;0D
  #01   ;0E
  #00   ;0F
]
---------------------------------------------

data_01FED0 [
  #00   ;00
  #02   ;01
  #03   ;02
  #01   ;03
  #03   ;04
  #01   ;05
  #00   ;06
  #02   ;07
  #01   ;08
  #00   ;09
  #02   ;0A
  #03   ;0B
  #02   ;0C
  #03   ;0D
  #01   ;0E
  #00   ;0F
]
---------------------------------------------

data_01FEE0 [
  #$0400   ;00
  #$0C08   ;01
  #$0602   ;02
  #$0E0A   ;03
  #$8080   ;04
  #$0101   ;05
  #$4040   ;06
  #$0202   ;07
  #$2020   ;08
  #$0404   ;09
  #$1010   ;0A
  #$0808   ;0B
]
---------------------------------------------

data_01FEF8 [
  #$0C0E   ;00
  #$080A   ;01
  #$0406   ;02
  #$0002   ;03
]
---------------------------------------------

data_01FF00 [
  #00   ;00
  #80   ;01
  #40   ;02
  #C0   ;03
  #20   ;04
  #A0   ;05
  #60   ;06
  #E0   ;07
  #10   ;08
  #90   ;09
  #50   ;0A
  #D0   ;0B
  #30   ;0C
  #B0   ;0D
  #70   ;0E
  #F0   ;0F
  #08   ;10
  #88   ;11
  #48   ;12
  #C8   ;13
  #28   ;14
  #A8   ;15
  #68   ;16
  #E8   ;17
  #18   ;18
  #98   ;19
  #58   ;1A
  #D8   ;1B
  #38   ;1C
  #B8   ;1D
  #78   ;1E
  #F8   ;1F
  #04   ;20
  #84   ;21
  #44   ;22
  #C4   ;23
  #24   ;24
  #A4   ;25
  #64   ;26
  #E4   ;27
  #14   ;28
  #94   ;29
  #54   ;2A
  #D4   ;2B
  #34   ;2C
  #B4   ;2D
  #74   ;2E
  #F4   ;2F
  #0C   ;30
  #8C   ;31
  #4C   ;32
  #CC   ;33
  #2C   ;34
  #AC   ;35
  #6C   ;36
  #EC   ;37
  #1C   ;38
  #9C   ;39
  #5C   ;3A
  #DC   ;3B
  #3C   ;3C
  #BC   ;3D
  #7C   ;3E
  #FC   ;3F
  #02   ;40
  #82   ;41
  #42   ;42
  #C2   ;43
  #22   ;44
  #A2   ;45
  #62   ;46
  #E2   ;47
  #12   ;48
  #92   ;49
  #52   ;4A
  #D2   ;4B
  #32   ;4C
  #B2   ;4D
  #72   ;4E
  #F2   ;4F
  #0A   ;50
  #8A   ;51
  #4A   ;52
  #CA   ;53
  #2A   ;54
  #AA   ;55
  #6A   ;56
  #EA   ;57
  #1A   ;58
  #9A   ;59
  #5A   ;5A
  #DA   ;5B
  #3A   ;5C
  #BA   ;5D
  #7A   ;5E
  #FA   ;5F
  #06   ;60
  #86   ;61
  #46   ;62
  #C6   ;63
  #26   ;64
  #A6   ;65
  #66   ;66
  #E6   ;67
  #16   ;68
  #96   ;69
  #56   ;6A
  #D6   ;6B
  #36   ;6C
  #B6   ;6D
  #76   ;6E
  #F6   ;6F
  #0E   ;70
  #8E   ;71
  #4E   ;72
  #CE   ;73
  #2E   ;74
  #AE   ;75
  #6E   ;76
  #EE   ;77
  #1E   ;78
  #9E   ;79
  #5E   ;7A
  #DE   ;7B
  #3E   ;7C
  #BE   ;7D
  #7E   ;7E
  #FE   ;7F
  #01   ;80
  #81   ;81
  #41   ;82
  #C1   ;83
  #21   ;84
  #A1   ;85
  #61   ;86
  #E1   ;87
  #11   ;88
  #91   ;89
  #51   ;8A
  #D1   ;8B
  #31   ;8C
  #B1   ;8D
  #71   ;8E
  #F1   ;8F
  #09   ;90
  #89   ;91
  #49   ;92
  #C9   ;93
  #29   ;94
  #A9   ;95
  #69   ;96
  #E9   ;97
  #19   ;98
  #99   ;99
  #59   ;9A
  #D9   ;9B
  #39   ;9C
  #B9   ;9D
  #79   ;9E
  #F9   ;9F
  #05   ;A0
  #85   ;A1
  #45   ;A2
  #C5   ;A3
  #25   ;A4
  #A5   ;A5
  #65   ;A6
  #E5   ;A7
  #15   ;A8
  #95   ;A9
  #55   ;AA
  #D5   ;AB
  #35   ;AC
  #B5   ;AD
  #75   ;AE
  #F5   ;AF
  #0D   ;B0
  #8D   ;B1
  #4D   ;B2
  #CD   ;B3
  #2D   ;B4
  #AD   ;B5
  #6D   ;B6
  #ED   ;B7
  #1D   ;B8
  #9D   ;B9
  #5D   ;BA
  #DD   ;BB
  #3D   ;BC
  #BD   ;BD
  #7D   ;BE
  #FD   ;BF
  #03   ;C0
  #83   ;C1
  #43   ;C2
  #C3   ;C3
  #23   ;C4
  #A3   ;C5
  #63   ;C6
  #E3   ;C7
  #13   ;C8
  #93   ;C9
  #53   ;CA
  #D3   ;CB
  #33   ;CC
  #B3   ;CD
  #73   ;CE
  #F3   ;CF
  #0B   ;D0
  #8B   ;D1
  #4B   ;D2
  #CB   ;D3
  #2B   ;D4
  #AB   ;D5
  #6B   ;D6
  #EB   ;D7
  #1B   ;D8
  #9B   ;D9
  #5B   ;DA
  #DB   ;DB
  #3B   ;DC
  #BB   ;DD
  #7B   ;DE
  #FB   ;DF
  #07   ;E0
  #87   ;E1
  #47   ;E2
  #C7   ;E3
  #27   ;E4
  #A7   ;E5
  #67   ;E6
  #E7   ;E7
  #17   ;E8
  #97   ;E9
  #57   ;EA
  #D7   ;EB
  #37   ;EC
  #B7   ;ED
  #77   ;EE
  #F7   ;EF
  #0F   ;F0
  #8F   ;F1
  #4F   ;F2
  #CF   ;F3
  #2F   ;F4
  #AF   ;F5
  #6F   ;F6
  #EF   ;F7
  #1F   ;F8
  #9F   ;F9
  #5F   ;FA
  #DF   ;FB
  #3F   ;FC
  #BF   ;FD
  #7F   ;FE
  #FF   ;FF
]