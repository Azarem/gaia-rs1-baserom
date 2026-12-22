; Module (Phase 9, scripts/import/code-modules.mjs): code_00BAD6 (loads the map in $15F0) and the map/event script reader at $01:BC24.
---------------------------------------------

?BANK 01

?INCLUDE 'audio_service'
?INCLUDE 'bank01_entry'
?INCLUDE 'command_pool_reader'
?INCLUDE 'engine_core'
?INCLUDE 'field_map_tables'
?INCLUDE 'map_record_index'
?INCLUDE 'module_01_D2DC'
?INCLUDE 'module_01_D836'
?INCLUDE 'module_01_EF79'

!global_map_id                  1009
!global_coord_x                 100B
!global_coord_y                 100C
!global_unknown_100d            100D
!field_facing_speed             11A0
!INIDISP                        2100
!BGMODE                         2105
!MOSAIC                         2106
!BG2SC                          2108
!BG1HOFS                        210D
!BG1VOFS                        210E
!BG2HOFS                        210F
!BG2VOFS                        2110
!VMAIN                          2115
!VMADDL                         2116
!VMADDH                         2117
!VMDATAL                        2118
!VMDATAH                        2119
!TM                             212C
!TS                             212D
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132
!DMAP2                          4320
!BBAD2                          4321
!A1T2L                          4322
!A1B2                           4324
!DAS2L                          4325
!DAS2H                          4326
!DMAP3                          4330
!BBAD3                          4331
!A1T3L                          4332
!A1B3                           4334
!DAS3L                          4335
!DAS3H                          4336
!DMAP4                          4340
!BBAD4                          4341
!A1T4L                          4342
!A1B4                           4344
!DAS4L                          4345
!DAS4H                          4346

---------------------------------------------

code_00A8FC {
    LDA $18
    BIT #$20
    BEQ loc_00A907
    JSR $&code_00A970
    SEC 
    RTS 

  loc_00A907:
    BIT #$10
    BEQ loc_00A910
    JSR $&code_00A968
    SEC 
    RTS 

  loc_00A910:
    BIT #$02
    BEQ loc_00A919
    JSR $&code_00A994
    SEC 
    RTS 

  loc_00A919:
    BIT #$01
    BEQ loc_00A922
    JSR $&code_00A988
    SEC 
    RTS 

  loc_00A922:
    LDA $1B
    CMP #$05
    BCC loc_00A933
    LDA $18
    BIT #$80
    BEQ loc_00A933
    JSR $&code_00A980
    SEC 
    RTS 

  loc_00A933:
    LDA $1B
    CMP #$05
    BCC loc_00A944
    LDA $18
    BIT #$40
    BEQ loc_00A944
    JSR $&code_00A978
    SEC 

  code_00A943:
    RTS 

  loc_00A944:
    LDA $1B
    CMP #$05
    BCC loc_00A955
    LDA $18
    BIT #$04
    BEQ loc_00A966
    JSR $&code_00A9A0
    SEC 
    RTS 

  loc_00A955:
    LDA $1B
    CMP #$05
    BCC loc_00A966
    LDA $18
    BIT #$08
    BEQ loc_00A966
    JSR $&code_00A9AC
    SEC 
    RTS 

  loc_00A966:
    CLC 
    RTS 
}

code_00A968 {
    JSR $&code_00B38B
    LDA #$10
    TRB $18
    RTS 
}

code_00A970 {
    JSR $&code_00B3BF
    LDA #$20
    TRB $18
    RTS 
}

code_00A978 {
    JSR $&code_00B3F3
    LDA #$40
    TRB $18
    RTS 
}

code_00A980 {
    JSR $&code_00B427
    LDA #$80
    TRB $18
    RTS 
}

code_00A988 {
    LDX $5C
    STX $50
    JSR $&code_00B38B
    LDA #$01
    TRB $18
    RTS 
}

code_00A994 {
    LDX $5D
    STX $52
    JSR $&code_00B3BF
    LDA #$02
    TRB $18
    RTS 
}

code_00A9A0 {
    LDX $5E
    STX $54
    JSR $&code_00B3F3
    LDA #$04
    TRB $18
    RTS 
}

code_00A9AC {
    LDX $60
    STX $56
    JSR $&code_00B427
    LDA #$08
    TRB $18
    RTS 
}

code_00A9B8 {
    LDA $04
    BIT #$0040
    BNE loc_00A9C1
    BRA loc_00A9EB

  loc_00A9C1:
    BRL loc_00AA78
}

code_00A9C4 {
    LDA $04
    BIT #$0040
    BNE loc_00A9CE
    BRL loc_00AB06

  loc_00A9CE:
    BRL loc_00AB8C
}

code_00A9D1 {
    LDA $04
    BIT #$0040
    BNE loc_00A9DB
    BRL loc_00AC16

  loc_00A9DB:
    BRL loc_00ACA0
}

code_00A9DE {
    LDA $04
    BIT #$0040
    BNE loc_00A9E8
    BRL loc_00AD2B

  loc_00A9E8:
    BRL loc_00ADAE

  loc_00A9EB:
    LDX #$0020
    LDA $AE
    PHA 
    PHY 

  loc_00A9F2:
    PHX 
    JSR $&code_00AA01
    INC $AE
    PLX 
    DEX 
    BNE loc_00A9F2
    PLY 
    PLA 
    STA $AE
    RTS 
}

code_00AA01 {
    LDA $AE
    BIT #$0080
    BNE loc_00AA56
    TYA 
    BIT #$0080
    BNE loc_00AA56
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A000
    STA $A4
    CMP #$A040
    BCC loc_00AA2D
    LDX #$A000
    STX $A4

  loc_00AA2D:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BPL loc_00AA49

  loc_00AA37:
    LDA $E6
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    ORA #$2000
    STA ($A4)
    RTS 

  loc_00AA49:
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AA56:
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A000
    STA $A4
    CMP #$A040
    BCC loc_00AA6C
    LDX #$A000
    STX $A4

  loc_00AA6C:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BPL loc_00AA49
    BRA loc_00AA37

  loc_00AA78:
    LDX #$0020
    LDA $AE
    PHA 
    PHY 

  loc_00AA7F:
    PHX 
    JSR $&code_00AA8E
    INC $AE
    PLX 
    DEX 
    BNE loc_00AA7F
    PLY 
    PLA 
    STA $AE
    RTS 
}

code_00AA8E {
    LDA $AE
    BIT #$0080
    BNE loc_00AAE4
    TYA 
    BIT #$0080
    BNE loc_00AAE4
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A000
    STA $A4
    CMP #$A040
    BCC loc_00AABA
    LDX #$A000
    STX $A4

  loc_00AABA:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BMI loc_00AAD6

  loc_00AAC4:
    LDA $E7
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    ORA #$2000
    STA ($A4)
    RTS 

  loc_00AAD6:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AAE4:
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A000
    STA $A4
    CMP #$A040
    BCC loc_00AAFA
    LDX #$A000
    STX $A4

  loc_00AAFA:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BMI loc_00AAD6
    BRA loc_00AAC4

  loc_00AB06:
    LDX #$0020
    LDA $AE
    PHA 
    PHY 

  loc_00AB0D:
    PHX 
    JSR $&code_00AB1C
    INC $AE
    PLX 
    DEX 
    BNE loc_00AB0D
    PLY 
    PLA 
    STA $AE
    RTS 
}

code_00AB1C {
    LDA $AE
    BIT #$0080
    BNE loc_00AB66
    TYA 
    BIT #$0080
    BNE loc_00AB66
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A080
    STA $A4
    CMP #$A0C0
    BCC loc_00AB48
    LDX #$A080
    STX $A4

  loc_00AB48:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BNE loc_00AB54
    LDA #$7F

  loc_00AB54:
    BPL loc_00AB58

  loc_00AB56:
    LDA #$7F

  loc_00AB58:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AB66:
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A080
    STA $A4
    CMP #$A0C0
    BCC loc_00AB7C
    LDX #$A080
    STX $A4

  loc_00AB7C:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BNE loc_00AB88
    LDA #$7F

  loc_00AB88:
    BPL loc_00AB58
    BRA loc_00AB56

  loc_00AB8C:
    LDX #$0020
    LDA $AE
    PHA 
    PHY 

  loc_00AB93:
    PHX 
    JSR $&code_00ABA2
    INC $AE
    PLX 
    DEX 
    BNE loc_00AB93
    PLY 
    PLA 
    STA $AE
    RTS 
}

code_00ABA2 {
    LDA $AE
    BIT #$0080
    BNE loc_00ABEE
    TYA 
    BIT #$0080
    BNE loc_00ABEE
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A080
    STA $A4
    CMP #$A0C0
    BCC loc_00ABCE
    LDX #$A080
    STX $A4

  loc_00ABCE:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BNE loc_00ABDC
    LDA #$7F
    BRA loc_00ABE0

  loc_00ABDC:
    BMI loc_00ABE0

  loc_00ABDE:
    LDA #$7F

  loc_00ABE0:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00ABEE:
    LDA $AE
    AND #$001F
    ASL 
    CLC 
    ADC #$A080
    STA $A4
    CMP #$A0C0
    BCC loc_00AC04
    LDX #$A080
    STX $A4

  loc_00AC04:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BNE loc_00AC12
    LDA #$7F
    BRA loc_00ABDE

  loc_00AC12:
    BMI loc_00ABE0
    BRA loc_00ABDE

  loc_00AC16:
    PHY 
    LDA $AE
    PHA 
    LDX #$0020

  loc_00AC1D:
    PHX 
    JSR $&code_00AC2B
    INY 
    PLX 
    DEX 
    BNE loc_00AC1D
    PLA 
    STA $AE
    PLY 
    RTS 
}

code_00AC2B {
    LDA $AE
    BIT #$0080
    BNE loc_00AC7F
    TYA 
    BIT #$0080
    BNE loc_00AC7F
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A040
    STA $A4
    CMP #$A080
    BCC loc_00AC56
    LDX #$A040
    STX $A4

  loc_00AC56:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BPL loc_00AC72

  loc_00AC60:
    LDA $E6
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    ORA #$2000
    STA ($A4)
    RTS 

  loc_00AC72:
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AC7F:
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A040
    STA $A4
    CMP #$A080
    BCC loc_00AC94
    LDX #$A040
    STX $A4

  loc_00AC94:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BPL loc_00AC72
    BRA loc_00AC60

  loc_00ACA0:
    PHY 
    LDA $AE
    PHA 
    LDX #$0020

  loc_00ACA7:
    PHX 
    JSR $&code_00ACB5
    INY 
    PLX 
    DEX 
    BNE loc_00ACA7
    PLA 
    STA $AE
    PLY 
    RTS 
}

code_00ACB5 {
    LDA $AE
    BIT #$0080
    BNE loc_00AD0A
    TYA 
    BIT #$0080
    BNE loc_00AD0A
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A040
    STA $A4
    CMP #$A080
    BCC loc_00ACE0
    LDX #$A040
    STX $A4

  loc_00ACE0:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BMI loc_00ACFC

  loc_00ACEA:
    LDA $E7
    REP #$20
    AND $0D
    ASL 
    TAX 
    LDA $7EA800, X
    ORA #$2000
    STA ($A4)
    RTS 

  loc_00ACFC:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AD0A:
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A040
    STA $A4
    CMP #$A080
    BCC loc_00AD1F
    LDX #$A040
    STX $A4

  loc_00AD1F:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BMI loc_00ACFC
    BRA loc_00ACEA

  loc_00AD2B:
    PHY 
    LDA $AE
    PHA 
    LDX #$0020

  loc_00AD32:
    PHX 
    JSR $&code_00AD40
    INY 
    PLX 
    DEX 
    BNE loc_00AD32
    PLA 
    STA $AE
    PLY 
    RTS 
}

code_00AD40 {
    LDA $AE
    BIT #$0080
    BNE loc_00AD89
    TYA 
    BIT #$0080
    BNE loc_00AD89
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A0C0
    STA $A4
    CMP #$A100
    BCC loc_00AD6B
    LDX #$A0C0
    STX $A4

  loc_00AD6B:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BNE loc_00AD77
    LDA #$7F

  loc_00AD77:
    BPL loc_00AD7B

  loc_00AD79:
    LDA #$7F

  loc_00AD7B:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AD89:
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A0C0
    STA $A4
    CMP #$A100
    BCC loc_00AD9E
    LDX #$A0C0
    STX $A4

  loc_00AD9E:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BNE loc_00ADAA
    LDA #$7F

  loc_00ADAA:
    BPL loc_00AD7B
    BRA loc_00AD79

  loc_00ADAE:
    PHY 
    LDA $AE
    PHA 
    LDX #$0020

  loc_00ADB5:
    PHX 
    JSR $&code_00ADC3
    INY 
    PLX 
    DEX 
    BNE loc_00ADB5
    PLA 
    STA $AE
    PLY 
    RTS 
}

code_00ADC3 {
    LDA $AE
    BIT #$0080
    BNE loc_00AE0E
    TYA 
    BIT #$0080
    BNE loc_00AE0E
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A0C0
    STA $A4
    CMP #$A100
    BCC loc_00ADEE
    LDX #$A0C0
    STX $A4

  loc_00ADEE:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA ($A0)
    BNE loc_00ADFC
    LDA #$7F
    BRA loc_00AE00

  loc_00ADFC:
    BMI loc_00AE00

  loc_00ADFE:
    LDA #$7F

  loc_00AE00:
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    RTS 

  loc_00AE0E:
    TYA 
    AND #$001F
    ASL 
    CLC 
    ADC #$A0C0
    STA $A4
    CMP #$A100
    BCC loc_00AE23
    LDX #$A0C0
    STX $A4

  loc_00AE23:
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    LDA $D9
    BNE loc_00AE31
    LDA #$7F
    BRA loc_00AE00

  loc_00AE31:
    BMI loc_00AE00
    BRA loc_00ADFE
}

FUN_00ae35 {
    PHK 
    PLB 
    LDA #$1C04
    TSB $12
    LDX $46
    STX $VMADDL
    LDA #$8D80
    ORA $21, X
    LDA #$8D01
    JSR $&code_00A943
    CLC 
    STA $BBAD2
    LDX #$A000
    STX $A1T2L
    LDA #$8D7E
    BIT $43
    LDA #$8D40
    AND $43
    LDA #$8D00
    ROL $43
    LDA #$0C04
    TSB $12
    RTS 

  code_00AE6B:
    PHK 
    PLB 
    LDA #$08
    TRB $1204
    LDX $44
    STX $120A
    LDA #$C0
    STA $1209
    LDA #$01
    STA $DMAP3
    LDA #$18
    STA $BBAD3
    LDX #$A080
    STX $A1T3L
    LDA #$7E
    STA $A1B3
    LDA #$40
    STA $DAS3L
    LDA #$00
    STA $DAS3H
    LDA #$08
    TSB $1204
    RTS 
}

code_00AEA1 {
    PHK 
    PLB 
    LDA #$04
    TRB $1204
    LDX $46
    STX $VMADDL
    LDA #$81
    STA $VMAIN
    LDA #$01
    STA $DMAP2
    LDA #$18
    STA $BBAD2
    LDX #$A040
    STX $A1T2L
    LDA #$7E
    STA $A1B2
    LDA #$40
    STA $DAS2L
    LDA #$00
    STA $DAS2H
    LDA #$04
    TSB $1204
    RTS 

  loc_00AED7:
    PHK 
    PLB 
    LDA #$08
    TRB $1204
    LDX $44
    STX $120A
    LDA #$C1
    STA $1209
    LDA #$01
    STA $DMAP3
    LDA #$18
    STA $BBAD3
    LDX #$A0C0
    STX $A1T3L
    LDA #$7E
    STA $A1B3
    LDA #$40
    STA $DAS3L
    LDA #$00
    STA $DAS3H
    LDA #$08
    TSB $1204
    RTS 
}

code_00AF0D {
    PHK 
    PLB 
    LDA $46
    STA $VMADDL
    LDA $47
    STA $VMADDH
    LDA #$80
    STA $VMAIN
    LDX $0E

  loc_00AF20:
    LDA $7EA000, X
    STA $VMDATAL
    INX 
    LDA $7EA000, X
    STA $VMDATAH
    INX 
    CPX #$0040
    BCC loc_00AF20
    RTS 
}

code_00AF36 {
    PHK 
    PLB 
    LDA $44
    STA $VMADDL
    LDA $45
    STA $VMADDH
    LDA #$80
    STA $VMAIN
    LDX $0E

  loc_00AF49:
    LDA $7EA080, X
    STA $VMDATAL
    INX 
    LDA $7EA080, X
    STA $VMDATAH
    INX 
    CPX #$0040
    BCC loc_00AF49
    RTS 
}

code_00AF5F {
    REP #$20
    LDA $0E
    STA $02
    STA $A2
    STA $A4
    STA $A6
    LDA $E2
    STA $A0

  loc_00AF6F:
    LDX $A0
    LDA $@field_map_tables.field_tile_atlas_descriptors, X
    PHA 
    AND #$FC00
    LDX $A2
    STA $7EA800, X
    PLA 
    AND #$01FF
    BIT #$0100
    BEQ loc_00AF8B
    BRL loc_00AFDD

  loc_00AF8B:
    JSR $&code_00B053
    STA $A4
    LDA $02
    JSR $&code_00B053
    STA $A6
    LDY #$0020

  loc_00AF9A:
    LDX $A4
    LDA $@bank0a_field_tile_atlas, X
    LDX $A6
    STA $7EB000, X
    INC $A4
    INC $A4
    INC $A6
    INC $A6
    DEY 
    BNE loc_00AF9A
    LDA $A4
    CLC 
    ADC #$01C0
    STA $A4
    LDA $A6
    CLC 
    ADC #$01C0
    STA $A6
    LDY #$0020

  loc_00AFC4:
    LDX $A4
    LDA $@bank0a_field_tile_atlas, X
    LDX $A6
    STA $7EB000, X
    INC $A4
    INC $A4
    INC $A6
    INC $A6
    DEY 
    BNE loc_00AFC4
    BRA loc_00B02D

  loc_00AFDD:
    JSR $&code_00B053
    STA $A4
    LDA $02
    JSR $&code_00B053
    STA $A6
    LDY #$0020

  loc_00AFEC:
    LDX $A4
    LDA $@bank0b_field_tile_atlas, X
    LDX $A6
    STA $7EB000, X
    INC $A4
    INC $A4
    INC $A6
    INC $A6
    DEY 
    BNE loc_00AFEC
    LDA $A4
    CLC 
    ADC #$01C0
    STA $A4
    LDA $A6
    CLC 
    ADC #$01C0
    STA $A6
    LDY #$0020

  loc_00B016:
    LDX $A4
    LDA $@bank0b_field_tile_atlas, X
    LDX $A6
    STA $7EB000, X
    INC $A4
    INC $A4
    INC $A6
    INC $A6
    DEY 
    BNE loc_00B016

  loc_00B02D:
    LDA $02
    JSR $&code_00B077
    LDX $A2
    ORA $7EA800, X
    STA $7EA800, X
    INC $A0
    INC $A0
    INC $A2
    INC $A2
    INC $02
    LDA $02
    CMP #$0080
    BEQ loc_00B050
    BRL loc_00AF6F

  loc_00B050:
    SEP #$20
    RTS 
}

code_00B053 {
    JSR $&code_00B077
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    RTS 
}
---------------------------------------------

binary_00B05C {
    PHA 
    AND #$00F8
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $B4
    PLA 
    AND #$0007
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $B4
    RTS 
}
---------------------------------------------

code_00B077 {
    PHA 
    AND #$00F8
    ASL 
    ASL 
    STA $B4
    PLA 
    AND #$0007
    ASL 
    CLC 
    ADC $B4
    RTS 
}

code_00B088 {
    PHK 
    PLB 
    LDA #$80
    STA $VMAIN
    LDA #$00
    STA $VMADDL
    STA $VMADDH
    LDX $0E

  loc_00B099:
    LDA $7EB000, X
    STA $VMDATAL
    INX 
    LDA $7EB000, X
    STA $VMDATAH
    INX 
    CPX #$4000
    BCC loc_00B099
    RTS 
}

code_00B0AF {
    LDA #$A100
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B343
    STA $50
    SEP #$20
    LDA #$02
    STA $58
    LDA #$10
    TSB $18
    REP #$20
    RTS 
}

code_00B0D7 {
    LDA #$A100
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    SEP #$20
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    INC $A4
    INC $A4
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B343
    STA $50
    SEP #$20
    LDA #$04
    STA $58
    LDA #$10
    TSB $18
    REP #$20
    RTS 
}

code_00B114 {
    LDA #$A110
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    SEP #$20
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    INC $A4
    INC $A4
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B343
    STA $5C
    SEP #$20
    LDA #$04
    STA $58
    LDA #$01
    TSB $18
    REP #$20
    RTS 
}

code_00B151 {
    LDA #$A104
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B32B
    STA $52
    SEP #$20
    LDA #$02
    STA $59
    LDA #$20
    TSB $18
    REP #$20
    RTS 
}
---------------------------------------------

binary_00B179 {
    LDA #$A104
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B32B
    STA $52
    SEP #$20
    LDA #$04
    STA $59
    LDA #$20
    TSB $18
    REP #$20
    RTS 
}

code_00B1B4 {
    LDA #$A114
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B32B
    STA $5D
    SEP #$20
    LDA #$04
    STA $59
    LDA #$02
    TSB $18
    REP #$20
    RTS 
}
---------------------------------------------

code_00B1EF {
    LDA #$A108
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B343
    STA $54
    SEP #$20
    LDA #$02
    STA $5A
    LDA #$40
    TSB $18
    REP #$20
    RTS 
}

code_00B217 {
    LDA #$A108
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B343
    STA $54
    SEP #$20
    LDA #$04
    STA $5A
    LDA #$40
    TSB $18
    REP #$20
    RTS 
}

code_00B252 {
    LDA #$A118
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B343
    STA $5E
    SEP #$20
    LDA #$04
    STA $5A
    LDA #$04
    TSB $18
    REP #$20
    RTS 
}
---------------------------------------------

binary_00B28D {
    LDA #$A10C
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B32B
    STA $56
    SEP #$20
    LDA #$04
    STA $5B
    LDA #$80
    TSB $18
    REP #$20
    RTS 
}

code_00B2C8 {
    LDA #$A11C
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    LDA $95
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    INC $A4
    INC $A4
    STA ($A4)
    JSR $&code_00B32B
    STA $60
    SEP #$20
    LDA #$04
    STA $5B
    LDA #$08
    TSB $18
    REP #$20
    RTS 
}
---------------------------------------------

code_00B303 {
    LDA #$A10C
    STA $A4
    SEP #$20
    LDA $94
    REP #$20
    AND #$007F
    ASL 
    TAX 
    LDA $7EA800, X
    STA ($A4)
    JSR $&code_00B32B
    STA $56
    SEP #$20
    LDA #$02
    STA $5B
    LDA #$80
    TSB $18
    REP #$20
    RTS 
}

code_00B32B {
    TYA 
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $CA
    LDA $AE
    AND #$001F
    CLC 
    ADC $CA
    CLC 
    ADC #$4400
    RTS 
}

code_00B343 {
    TYA 
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $CA
    LDA $AE
    AND #$001F
    CLC 
    ADC $CA
    CLC 
    ADC #$4000
    RTS 
}

code_00B35B {
    TYA 
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$4400
    RTS 
}

code_00B369 {
    TYA 
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$4000
    RTS 
}

code_00B377 {
    LDA $AE
    AND #$001F
    CLC 
    ADC #$4400
    RTS 
}

code_00B381 {
    LDA $AE
    AND #$001F
    CLC 
    ADC #$4000
    RTS 
}

code_00B38B {
    LDA #$10
    TRB $1204
    LDX $50
    STX $120D
    LDA #$C0
    STA $120C
    LDA #$01
    STA $DMAP4
    LDA #$18
    STA $BBAD4
    LDX #$A100
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA $58
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    RTS 
}

code_00B3BF {
    LDA #$10
    TRB $1204
    LDX $52
    STX $120D
    LDA #$C0
    STA $120C
    LDA #$01
    STA $DMAP2
    LDA #$18
    STA $BBAD2
    LDX #$A104
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA $59
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    RTS 
}

code_00B3F3 {
    LDA #$10
    TRB $1204
    LDX $54
    STX $120D
    LDA #$C0
    STA $120C
    LDA #$01
    STA $DMAP4
    LDA #$18
    STA $BBAD4
    LDX #$A108
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA $5A
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    RTS 
}

code_00B427 {
    LDA #$10
    TRB $1204
    LDX $56
    STX $120D
    LDA #$C0
    STA $120C
    LDA #$01
    STA $DMAP4
    LDA #$18
    STA $BBAD4
    LDX #$A10C
    STX $A1T4L
    LDA #$7E
    STA $A1B4
    LDA $5B
    STA $DAS4L
    LDA #$00
    STA $DAS4H
    LDA #$10
    TSB $1204
    RTS 
}

code_00B45B {
    LDA $global_coord_x
    REP #$20
    AND $0D
    SEC 
    SBC #$0008
    STA $AE
    LDA $global_coord_y
    AND $0D
    SEC 
    SBC #$0008
    TAY 
    LDA #$0011
    STA $B4

  loc_00B477:
    LDA #$6000
    STA $81
    JSR $&code_00A9B8
    LDA #$2000
    STA $81
    JSR $&code_00A9C4
    JSR $&code_00B369
    STA $44
    JSR $&code_00B35B
    STA $46
    SEP #$20
    JSR $&code_00AF0D
    JSR $&code_00AF36
    REP #$20
    INY 
    DEC $B4
    BNE loc_00B477
    SEP #$20
    RTS 
}
---------------------------------------------

binary_00B4A3 {
    LDA $global_coord_x
    REP #$20
    AND $0D
    SEC 
    SBC #$0008
    STA $AE
    SEP #$20
    LDA $14
    BIT #$01
    BNE loc_00B4BF
    LSR 
    CLC 
    ADC $global_coord_y
    BRA loc_00B4C9

  loc_00B4BF:
    LSR 
    STA $B0
    LDA $global_coord_y
    SEC 
    SBC $B0
    DEC 

  loc_00B4C9:
    REP #$20
    AND $0D
    TAY 
    LDA #$6000
    STA $81
    JSR $&code_00A9B8
    LDA #$2000
    STA $81
    JSR $&code_00A9C4
    JSR $&code_00B369
    STA $44
    JSR $&code_00B35B
    STA $46
    SEP #$20
    JSR $&FUN_00ae35
    JSR $&code_00AE6B
    INC $14
    LDA $14
    CMP #$11
    BCC loc_00B508
    LDA $F6
    BEQ loc_00B503
    LDX #$0004
    STX $0A
    BRA loc_00B508

  loc_00B503:
    LDX #$0000
    STX $0A

  loc_00B508:
    RTS 
}
---------------------------------------------

code_00B509 {
    REP #$20
    LDA $global_coord_x
    AND #$001F
    SEC 
    SBC #$0008
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0008
    STA $10
    LDA $global_coord_y
    AND #$001F
    SEC 
    SBC #$0008
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$0010
    STA $12
    SEP #$20
    RTS 
}

code_00B536 {
    LDA $11AD
    BIT #$01
    BEQ loc_00B542
    JSR $&code_00B665
    BRA loc_00B549

  loc_00B542:
    BIT #$02
    BEQ loc_00B549
    JSR $&code_00B679

  loc_00B549:
    BIT #$04
    BEQ loc_00B552
    JSR $&code_00B68F
    CLC 
    RTS 

  loc_00B552:
    BIT #$08
    BEQ loc_00B559
    JSR $&code_00B6A0

  loc_00B559:
    CLC 
    RTS 
}
---------------------------------------------

binary_00B55B {
    LDA $05
    BEQ loc_00B57F
    LDA $07
    REP #$20
    AND #$000F
    EOR $0C
    INC 
    CLC 
    ADC $12
    CMP #$0400
    BCC loc_00B575
    CLC 
    ADC #$0400

  loc_00B575:
    STA $12
    SEP #$20
    JSR $&code_00B605
    BRL loc_00B5EB

  loc_00B57F:
    LDA $11AD
    BPL loc_00B587
    BRL code_00B605

  loc_00B587:
    RTS 
}

code_00B588 {
    LDA $05
    BEQ loc_00B57F
    LDA $07
    REP #$20
    AND #$000F
    CLC 
    ADC $12
    CMP #$0400
    BCC loc_00B59F
    SEC 
    SBC #$0400

  loc_00B59F:
    STA $12
    SEP #$20
    JSR $&code_00B605
    BRA loc_00B5EB
}

code_00B5A8 {
    LDA $05
    BEQ loc_00B57F
    LDA $07
    REP #$20
    AND #$000F
    EOR $0C
    INC 
    CLC 
    ADC $10
    CMP #$0400
    BCC loc_00B5C2
    CLC 
    ADC #$0400

  loc_00B5C2:
    STA $10
    SEP #$20
    JSR $&binary_00B632
    BRA loc_00B5EB
}

code_00B5CB {
    LDA $05
    BEQ loc_00B57F
    LDA $07
    REP #$20
    AND #$000F
    CLC 
    ADC $10
    CMP #$0400
    BCC loc_00B5E2
    SEC 
    SBC #$0400

  loc_00B5E2:
    STA $10
    SEP #$20
    JSR $&binary_00B632
    BRA loc_00B5EB

  loc_00B5EB:
    LDA $05
    SEC 
    SBC $07
    STA $05
    BNE loc_00B5FB
    STA $06
    LDA #$80
    TSB $04
    RTS 

  loc_00B5FB:
    SEC 
    SBC $07
    STA $06
    LDA #$80
    TRB $04
    RTS 
}
---------------------------------------------

code_00B605 {
    REP #$20
    LDA $10
    CLC 
    ADC $DD
    SEP #$20
    STA $BG2HOFS
    XBA 
    STA $BG2HOFS
    XBA 
    STA $BG1HOFS
    XBA 
    STA $BG1HOFS
    LDA $12
    STA $BG2VOFS
    LDA $13
    STA $BG2VOFS
    LDA $12
    STA $BG1VOFS
    LDA $13
    STA $BG1VOFS
    RTS 
}
---------------------------------------------

binary_00B632 {
    REP #$20
    LDA $10
    CLC 
    ADC $DD
    SEP #$20
    STA $BG2HOFS
    XBA 
    STA $BG2HOFS
    XBA 
    STA $BG1HOFS
    XBA 
    STA $BG1HOFS
    RTS 
}

code_00B64B {
    PHA 
    LDA $field_facing_speed
    AND #$F3
    ORA #$08
    STA $field_facing_speed
    PLA 
    RTS 
}

code_00B658 {
    PHA 
    LDA $field_facing_speed
    AND #$F7
    ORA #$04
    STA $field_facing_speed
    PLA 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Finishing banks 0 and 1".

code_00B665 {
    PHA 
    LDA $32
    BEQ loc_00B672
    DEC 
    STA $INIDISP
    STA $32
    BRA loc_00B677

  loc_00B672:
    LDA #$01
    TRB $11AD

  loc_00B677:
    PLA 
    RTS 
}

code_00B679 {
    PHA 
    LDA $32
    CMP #$0F
    BEQ loc_00B688
    INC 
    STA $INIDISP
    STA $32
    BRA loc_00B68D

  loc_00B688:
    LDA #$02
    TRB $11AD

  loc_00B68D:
    PLA 
    RTS 
}

code_00B68F {
    PHA 
    LDA $35
    BNE loc_00B69B
    JSR $&code_00B6B1
    LDA #$04
    BRA loc_00B69C

  loc_00B69B:
    DEC 

  loc_00B69C:
    STA $35
    PLA 
    RTS 
}

code_00B6A0 {
    PHA 
    LDA $35
    BNE loc_00B6AC
    JSR $&code_00B6C7
    LDA #$04
    BRA loc_00B6AD

  loc_00B6AC:
    DEC 

  loc_00B6AD:
    STA $35
    PLA 
    RTS 
}

code_00B6B1 {
    PHA 
    LDA $33
    CMP $0D
    BEQ loc_00B6C0
    INC 
    STA $COLDATA
    STA $33
    BRA loc_00B6C5

  loc_00B6C0:
    LDA #$04
    TRB $11AD

  loc_00B6C5:
    PLA 
    RTS 
}

code_00B6C7 {
    PHA 
    LDA $33
    CMP #$E0
    BEQ loc_00B6D6
    DEC 
    STA $COLDATA
    STA $33
    BRA loc_00B6DB

  loc_00B6D6:
    LDA #$08
    TRB $11AD

  loc_00B6DB:
    PLA 
    RTS 
}

code_00B6DD {
    PHA 
    LDA $11AD
    AND #$FD
    ORA #$01
    STA $11AD
    LDA #$0F
    STA $32
    PLA 
    RTS 
}

code_00B6EE {
    PHA 
    LDA $11AD
    AND #$FE
    ORA #$02
    STA $11AD
    LDA #$00
    STA $32
    PLA 
    RTS 

  code_00B6FF:
    LDA #$00
    STA $INIDISP

  loc_00B704:
    JSL $@engine_core.code_000003
    STA $INIDISP
    INC 
    CMP #$10
    BNE loc_00B704
    LDA #$02
    TRB $11AD
    RTS 
}

code_00B716 {
    LDA #$0F
    STA $INIDISP

  loc_00B71B:
    JSL $@engine_core.code_000003
    STA $INIDISP
    DEC 
    BNE loc_00B71B
    STA $INIDISP
    RTS 
}
---------------------------------------------

binary_00B729 {
    JSL $@engine_core.code_000003
    LDA #$E0
    STA $COLDATA
    LDX $0E
    STX $11AB
    RTS 
}

code_00B738 {
    LDX $15F6
    STX $11AB
    LDA $15F6
    AND #$1F
    STA $15EA
    LDA $15F6
    AND #$E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $15EB
    LDA $15F7
    AND #$03
    ASL 
    ASL 
    ASL 
    TSB $15EB
    LDA $15F7
    AND #$7C
    LSR 
    LSR 
    STA $15EC
    JSL $@engine_core.code_000003
    LDA #$03
    STA $CGADSUB
    STA $11A9
    LDA $15EA
    ORA #$20
    STA $COLDATA
    LDA $15EB
    ORA #$40
    STA $COLDATA
    LDA $15EC
    ORA #$80
    STA $COLDATA
    RTS 
}
---------------------------------------------

code_00B78D {
    LDX $15F6
    STX $11AB
    LDA $15F6
    AND #$1F
    STA $15EA
    LDA $15F6
    AND #$E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $15EB
    LDA $15F7
    AND #$03
    ASL 
    ASL 
    ASL 
    TSB $15EB
    LDA $15F7
    AND #$7C
    LSR 
    LSR 
    STA $15EC
    JSL $@engine_core.code_000003
    LDA #$83
    STA $CGADSUB
    STA $11A9
    LDA $15EA
    ORA #$20
    STA $COLDATA
    LDA $15EB
    ORA #$40
    STA $COLDATA
    LDA $15EC
    ORA #$80
    STA $COLDATA
    RTS 
}
---------------------------------------------

binary_00B7E2 {
    JSL $@engine_core.code_000003
    LDA #$E0
    STA $COLDATA
    LDA #$03
    STA $CGADSUB
    LDX $15F6
    STX $11AB
    BRA loc_00B80C

  code_00B7F8:
    JSL $@engine_core.code_000003
    LDA #$E0
    STA $COLDATA
    LDA #$83
    STA $CGADSUB
    LDX $15F6
    STX $11AB

  loc_00B80C:
    LDA $15F6
    AND #$1F
    STA $15EA
    STZ $15ED
    LDA $15F6
    AND #$E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $15EB
    LDA $15F7
    AND #$03
    ASL 
    ASL 
    ASL 
    TSB $15EB
    STZ $15EE
    LDA $15F7
    AND #$7C
    LSR 
    LSR 
    STA $15EC
    STZ $15EF
    LDA #$40

  loc_00B841:
    PHA 
    JSL $@engine_core.code_000003
    LDA $15ED
    ORA #$20
    STA $COLDATA
    LDA $15EE
    ORA #$40
    STA $COLDATA
    LDA $15EF
    ORA #$80
    STA $COLDATA
    LDA $15ED
    CMP $15EA
    BCS loc_00B869
    INC $15ED

  loc_00B869:
    LDA $15EE
    CMP $15EB
    BCS loc_00B874
    INC $15EE

  loc_00B874:
    LDA $15EF
    CMP $15EC
    BCS loc_00B87F
    INC $15EF

  loc_00B87F:
    JSR $&bank01_entry.code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    JSL $@engine_core.code_000003
    JSR $&bank01_entry.code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    PLA 
    DEC 
    BNE loc_00B841
    LDA $11A9
    STA $CGADSUB
    RTS 
}

code_00B8AC {
    JSL $@engine_core.code_000003
    LDA #$03
    STA $CGADSUB
    STA $11A9
    BRA loc_00B8C3

  code_00B8BA:
    JSL $@engine_core.code_000003
    LDA #$83
    STA $CGADSUB

  loc_00B8C3:
    LDA $15F6
    AND #$1F
    STA $15EA
    LDA $15F6
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$07
    STA $15EB
    LDA $15F7
    AND #$03
    ASL 
    ASL 
    ASL 
    TSB $15EB
    LDA $15F7
    AND #$7C
    LSR 
    LSR 
    STA $15EC
    LDA #$40

  loc_00B8EF:
    PHA 
    JSL $@engine_core.code_000003
    LDA $15EA
    ORA #$20
    STA $COLDATA
    LDA $15EB
    ORA #$40
    STA $COLDATA
    LDA $15EC
    ORA #$80
    STA $COLDATA
    LDA $15EA
    BEQ loc_00B914
    DEC $15EA

  loc_00B914:
    LDA $15EB
    BEQ loc_00B91C
    DEC $15EB

  loc_00B91C:
    LDA $15EC
    BEQ loc_00B924
    DEC $15EC

  loc_00B924:
    JSR $&bank01_entry.code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    JSL $@engine_core.code_000003
    JSR $&bank01_entry.code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    PLA 
    DEC 
    BNE loc_00B8EF
    JSL $@engine_core.code_000003
    LDA #$E0
    STA $COLDATA
    LDX $0E
    STX $11AB
    LDA $11A9
    STA $CGADSUB
    RTS 
}

code_00B95F {
    JSL $@engine_core.code_000003
    LDA #$2F
    STA $CGADSUB
    LDA #$FF
    STA $COLDATA
    LDA #$40

  loc_00B96F:
    PHA 
    JSL $@engine_core.code_000003
    BIT #$02
    BNE loc_00B97C
    LDA #$FF
    BRA loc_00B97E

  loc_00B97C:
    LDA #$E0

  loc_00B97E:
    STA $COLDATA
    JSR $&code_00B605
    JSR $&bank01_entry.code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    PLA 
    BEQ loc_00B999
    DEC 
    BRA loc_00B96F

  loc_00B999:
    LDX #$7FFF
    STX $15F6
    BRL code_00B8AC
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_00B9A2 {
    LDA $11A4
    STA $TM
    LDA $11A5
    STA $TS
    LDA $11A8
    STA $CGWSEL
    LDA $11A9
    STA $CGADSUB
    LDA $15DD
    BIT #$40
    BEQ code_00B9C7
    LDA #$E0
    STA $COLDATA
    RTS 

  code_00B9C7:
    LDA $11AB
    AND #$1F
    STA $15EA
    LDA $11AB
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$07
    STA $15EB
    LDA $11AC
    AND #$03
    ASL 
    ASL 
    ASL 
    TSB $15EB
    LDA $11AC
    AND #$7C
    LSR 
    LSR 
    STA $15EC
    LDA $15EA
    ORA #$20
    STA $COLDATA
    LDA $15EB
    ORA #$40
    STA $COLDATA
    LDA $15EC
    ORA #$80
    STA $COLDATA
    RTS 
}
---------------------------------------------

binary_00BA0A {
    LDA #$F0

  loc_00BA0C:
    PHA 
    ORA #$03
    JSL $@engine_core.code_000003
    STA $MOSAIC
    PLA 
    SEC 
    SBC #$10
    BNE loc_00BA0C
    ORA #$03
    STA $MOSAIC
    RTS 
}

code_00BA22 {
    LDA #$00

  loc_00BA24:
    PHA 
    ORA #$03
    JSL $@engine_core.code_000003
    STA $MOSAIC
    PLA 
    CLC 
    ADC #$10
    CMP #$F0
    BNE loc_00BA24
    ORA #$03
    STA $MOSAIC
    RTS 
}

code_00BA3C {
    PHA 
    PHD 
    LDX #$1800
    PHX 
    PLD 
    JSL $@engine_core.code_000003
    LDA #$0F
    STA $TM
    LDA #$00
    STA $TS
    LDA #$10
    STA $15EA
    STA $15EB
    STA $15EC
    LDA #$00
    STA $15ED
    STA $15EE
    STA $15EF
    LDA #$83
    STA $CGADSUB
    LDA #$00
    STA $CGWSEL
    LDA #$00

  loc_00BA73:
    PHA 
    JSL $@engine_core.code_000003
    STA $MOSAIC
    JSL $@engine_core.code_000003
    ORA #$03
    STA $MOSAIC
    LDA $15ED
    ORA #$20
    STA $COLDATA
    LDA $15EE
    ORA #$40
    STA $COLDATA
    LDA $15EF
    ORA #$80
    STA $COLDATA
    LDA $15ED
    CMP $15EA
    BCS loc_00BAA7
    INC $15ED

  loc_00BAA7:
    LDA $15EE
    CMP $15EB
    BCS loc_00BAB2
    INC $15EE

  loc_00BAB2:
    LDA $15EF
    CMP $15EC
    BCS loc_00BABD
    INC $15EF

  loc_00BABD:
    PLA 
    CLC 
    ADC #$10
    CMP #$F0
    BNE loc_00BA73
    JSL $@engine_core.code_000003
    LDA #$00
    STA $MOSAIC
    LDA #$80
    STA $INIDISP
    PLD 
    PLA 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.11 Runtime memory: the record-1 stat block (formerly the battle counter)"; rs1-baserom RUNBOOK.md "5.29 Save-screen area-name table and selector".

code_00BAD6 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDX #$1800
    PHX 
    PLD 
    LDA $80
    BIT #$02
    BNE loc_00BAF1
    JSR $&bank01_entry.code_00802F
    LDA #$02
    TSB $80

  loc_00BAF1:
    LDA #$18
    PHA 
    PLB 
    REP #$20
    LDA $15F0
    CMP #$08FF
    BEQ loc_00BB6D
    CMP #$08FE
    BEQ loc_00BB65
    LDA $80
    BIT #$0080
    BNE loc_00BB21
    LDA $global_map_id
    STA $111D
    LDA $global_coord_x
    STA $111F
    SEP #$20
    LDA $field_facing_speed
    STA $11A1
    REP #$20

  loc_00BB21:
    LDA $15F0
    STA $global_map_id
    SEC 
    SBC #$0500
    ASL 
    ASL 
    TAX 
    LDA $@field_map_tables.map_entrances, X
    STA $15E0
    LDA $80
    BIT #$0080
    BNE loc_00BBB1
    LDA $15E0
    AND #$B000
    XBA 
    SEP #$20
    PHA 
    LDA #$B0
    TRB $field_facing_speed
    PLA 
    TSB $field_facing_speed
    REP #$20
    INX 
    INX 
    LDA $@field_map_tables.map_entrances, X
    STA $global_coord_x
    LDA $15E0
    BIT #$4000
    BEQ loc_00BBB4
    BRL loc_00BD65

  loc_00BB65:
    SEP #$20
    LDA #$02
    TSB $04
    REP #$20

  loc_00BB6D:
    LDA $111D
    STA $global_map_id
    SEC 
    SBC #$0500
    ASL 
    ASL 
    TAX 
    LDA $@field_map_tables.map_entrances, X
    STA $15E0
    SEP #$20
    LDA $111F
    STA $global_coord_x
    LDA $1120
    STA $global_coord_y
    LDA $04
    BIT #$02
    BEQ loc_00BB9C
    AND #$FD
    STA $04
    INC $global_coord_y

  loc_00BB9C:
    LDA $11A1
    EOR #$10
    STA $field_facing_speed
    REP #$20
    LDA $15E0
    BIT #$4000
    BEQ loc_00BBB4
    BRL loc_00BD65

  loc_00BBB1:
    LDA $15E0

  loc_00BBB4:
    AND #$0FFF
    ASL 
    TAX 
    LDA $&map_record_index.bank18_pointer_table, X
    AND #$7FFF
    TAX 
    LDA $&map_record_index.bank18_pointer_table, X
    CMP $15E4
    BNE loc_00BBCF
    PHA 
    LDA #$0020
    TSB $04
    PLA 

  loc_00BBCF:
    STA $15E4
    INX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15E6
    INX 
    INX 
    SEP #$20
    LDA $&map_record_index.bank18_pointer_table, X
    CMP $D8
    BNE loc_00BBEB
    PHA 
    LDA #$10
    TSB $04
    PLA 

  loc_00BBEB:
    STA $D8
    REP #$20
    AND $0D
    XBA 
    STA $E2
    STA $E4
    SEP #$20
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $D9
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    CMP $DA
    BNE loc_00BC0C
    PHA 
    LDA #$08
    TSB $04
    PLA 

  loc_00BC0C:
    STA $DA
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $11A3
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15FE
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15FF
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $DE
    INX 
    BIT #$80
    BEQ loc_00BC5E
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15DD
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15DE
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $15DF
    INX 
    LDA $15DD
    BIT #$02
    BEQ loc_00BC5C
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    REP #$20
    AND $0D
    TAY 
    SEP #$20

  loc_00BC55:
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    DEY 
    BNE loc_00BC55

  loc_00BC5C:
    LDA $DE

  loc_00BC5E:
    BIT #$40
    BEQ loc_00BCC8
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    CMP #$00
    BEQ loc_00BCC8
    REP #$20
    AND $0D
    TAY 
    STZ $96
    SEP #$20

  loc_00BC73:
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    LDX $96
    STA $7EFF00, X
    STA $B4
    LDA #$00
    STA $7EFF01, X
    PLX 
    INX 
    LDA $B4
    AND #$F0
    CMP #$90
    BNE loc_00BC99
    LDA $&map_record_index.bank18_pointer_table, X
    STA $B6
    JSR $&module_01_D836.code_00ED74
    BRA loc_00BCAD

  loc_00BC99:
    CMP #$80
    BNE loc_00BCA7
    LDA $&map_record_index.bank18_pointer_table, X
    STA $B6
    JSR $&module_01_D836.code_00EE2B
    BRA loc_00BCAD

  loc_00BCA7:
    LDA $&map_record_index.bank18_pointer_table, X
    JSR $&module_01_D836.code_00ED55

  loc_00BCAD:
    INX 
    INC $96
    INC $96
    DEY 
    BNE loc_00BC73
    PHX 
    LDX $96
    LDA #$00

  loc_00BCBA:
    STA $7EFF00, X
    INX 
    INX 
    CPX #$0010
    BCC loc_00BCBA
    PLX 
    BRA loc_00BCCF

  loc_00BCC8:
    PHX 
    LDX $0E
    LDA #$00
    BRA loc_00BCBA

  loc_00BCCF:
    LDA #$06
    STA $7C
    LDA $DE
    BIT #$20
    BEQ loc_00BCE0
    STX $ED
    JSR $&command_pool_reader.code_00CF0D
    BRA loc_00BCE3

  loc_00BCE0:
    JSR $&command_pool_reader.code_00CF1B

  loc_00BCE3:
    LDA $DE
    BIT #$10
    BEQ loc_00BCF7
    LDA $&map_record_index.bank18_pointer_table, X
    STA $FE
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $FF
    INX 
    LDA $DE

  loc_00BCF7:
    BIT #$08
    BEQ loc_00BD14
    STX $E8
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    CMP #$00
    BEQ loc_00BD12
    REP #$20
    AND $0D
    TAY 
    SEP #$20

  loc_00BD0C:
    INX 
    INX 
    INX 
    DEY 
    BNE loc_00BD0C

  loc_00BD12:
    LDA $DE

  loc_00BD14:
    BIT #$04
    BEQ loc_00BD24
    LDA $&map_record_index.bank18_pointer_table, X
    STA $E6
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $E7
    INX 

  loc_00BD24:
    STX $EA
    JSR $&bank01_entry.code_00A8DF
    JSR $&command_pool_reader.code_00D18E
    JSR $&command_pool_reader.code_00D1EB
    JSR $&command_pool_reader.code_00D24C
    JSR $&command_pool_reader.code_00D169
    JSR $&command_pool_reader.code_00D299
    LDA $04
    BIT #$08
    BNE loc_00BD4C
    LDA $DA
    REP #$20
    AND $0D
    XBA 
    STA $DB
    SEP #$20
    JSR $&bank01_entry.code_00A899

  loc_00BD4C:
    LDA $04
    BIT #$10
    BNE loc_00BD58
    JSR $&code_00AF5F
    JSR $&code_00B088

  loc_00BD58:
    LDA $04
    BIT #$20
    BNE loc_00BD65
    STZ $8B
    STZ $8C
    JSR $&bank01_entry.code_009978

  loc_00BD65:
    LDA $DE
    BIT #$08
    BEQ loc_00BD6E
    JSR $&bank01_entry.code_00A81C

  loc_00BD6E:
    LDA $10FC
    AND #$0F
    BEQ loc_00BD93
    DEC 
    ASL 
    REP #$20
    AND $0D
    TAX 
    LDA $15E6
    STA $11AE, X
    TXA 
    ASL 
    TAX 
    LDA $global_map_id
    STA $global_unknown_100d, X
    LDA $global_coord_x
    STA $100F, X
    SEP #$20

  loc_00BD93:
    JSR $&bank01_entry.code_008060
    LDA $80
    BIT #$80
    BNE loc_00BD9F
    JSR $&command_pool_reader.code_00CECA

  loc_00BD9F:
    JSR $&bank01_entry.code_009318
    JSR $&module_01_D836.code_00EC1E
    JSR $&module_01_D836.code_00D836
    JSR $&code_00B45B
    JSR $&code_00BDC5
    JSR $&code_00B605
    JSR $&code_00BDD9
    LDA #$00
    STA $INIDISP
    JSR $&code_00B6EE
    STZ $F6
    LDA $80
    AND #$7F
    STA $80
    RTS 
}

code_00BDC5 {
    PHB 
    PHK 
    PLB 
    LDA #$31
    STA $BGMODE
    LDA #$44
    STA $BG2SC
    PLB 
    RTS 
}

code_00BDD4 {
    JSR $&code_00B9A2
    PLB 
    RTS 
}

code_00BDD9 {
    PHB 
    PHK 
    PLB 
    LDA $80
    BMI code_00BDD4
    LDA $DE
    BPL loc_00BE60
    LDA $15DD
    BIT #$40
    BNE loc_00BE23
    AND #$0C
    LSR 
    LSR 
    STA $11A9
    LDA $15DD
    AND #$90
    ORA $11A9
    STA $11A9
    STA $CGADSUB
    LDA #$00
    STA $CGWSEL
    STA $11A8
    LDX $15DE
    STX $11AB
    JSR $&code_00B9C7
    LDA #$1F
    STA $TM
    STA $11A4
    LDA #$00
    STA $TS
    STA $11A5
    PLB 
    RTS 

  loc_00BE23:
    AND #$0C
    LSR 
    LSR 
    STA $11A9
    LDA $15DD
    AND #$90
    ORA #$40
    ORA $11A9
    STA $11A9
    STA $CGADSUB
    LDA #$02
    STA $CGWSEL
    STA $11A8
    LDA $15DE
    STA $TM
    STA $11A4
    LDA $15DF
    STA $TS
    STA $11A5
    LDA #$E0
    STA $COLDATA
    LDX $0E
    STX $11AB
    PLB 
    RTS 

  loc_00BE60:
    LDA #$20
    STA $CGWSEL
    STA $11A8
    LDA #$00
    STA $CGADSUB
    STA $11A9
    LDA #$1F
    STA $TM
    STA $11A4
    LDA #$00
    STA $TS
    STA $11A5
    LDA #$E0
    STA $COLDATA
    LDX $0E
    STX $11AB
    PLB 
    RTS 
}
---------------------------------------------

binary_00BE8C [
  &code_00C0C4   ;00
  &code_00C0C4   ;01
  &code_00C0C4   ;02
  &code_00C0C4   ;03
  &code_00BEF7   ;04
  &code_00BAD6   ;05
  &code_00BAD6   ;06
  &code_00BAD6   ;07
  &code_00BAD6   ;08
  &binary_00C0FF   ;09
  &binary_00C0FF   ;0A
  &binary_00C0AA   ;0B
  &binary_00C0FF   ;0C
  &binary_00BECC   ;0D
  &code_00C11A   ;0E
  &code_00BEFC   ;0F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.4 Opcodes $04-$0F: the entry command"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_00BEAC {
    PHB 
    PHK 
    PLB 
    PHD 
    REP #$20
    LDA #$1800
    PHA 
    PLD 
    LDA $0C
    STA $2E
    LDA $15F0
    XBA 
    AND #$000F
    ASL 
    TAX 
    SEP #$20
    JSR ($&binary_00BE8C, X)
    PLD 
    PLB 
    RTL 
}
---------------------------------------------

binary_00BECC {
    LDA #$00
    STA $CGADSUB
    LDA #$1F
    STA $TM
    LDA #$00
    STA $TS
    LDA #$10
    TRB $80
    STZ $15F2
    LDA #$00
    XBA 
    LDA $15F0
    JSL $@engine_core.binary_00182D
    LDA $15F2
    BEQ loc_00BEF2
    RTS 

  loc_00BEF2:
    STZ $F6
    BRL code_00C164
}

code_00BEF7 {
    STZ $F6
    BRL code_00C164
}

code_00BEFC {
    LDA $15F0
    LSR 
    LSR 
    LSR 
    REP #$20
    AND #$00FE
    TAX 
    SEP #$20
    JMP ($&code_list_00BF0D, X)
}

code_list_00BF0D [
  &code_00BFF4   ;00
  &code_00C03D   ;01
  &code_00C03D   ;02
  &code_00C03D   ;03
  &code_00C03D   ;04
  &code_00C03D   ;05
  &code_00C03D   ;06
  &code_00C03D   ;07
  &code_00C03D   ;08
  &code_00C056   ;09
  &code_00BF2D   ;0A
  &code_00BF2D   ;0B
  &code_00BF30   ;0C
  &code_00BF2D   ;0D
  &code_00BFCA   ;0E
  &code_00BF54   ;0F
]

code_00BF2D {
    STZ $F6
    RTS 
}

code_00BF30 {
    LDA #$0C
    TRB $field_facing_speed
    LDA $15F0
    AND #$03
    BEQ loc_00BF48
    ASL 
    ASL 
    TSB $field_facing_speed
    STZ $F6
    LDA #$20
    TRB $04
    RTS 

  loc_00BF48:
    LDA #$04
    TSB $field_facing_speed
    LDA #$20
    TSB $04
    STZ $F6
    RTS 
}

code_00BF54 {
    LDA $15F0
    CMP #$F0
    BNE loc_00BF60
    JSR $&code_00B6FF
    BRA loc_00BFC7

  loc_00BF60:
    CMP #$F1
    BNE loc_00BF69
    JSR $&code_00B716
    BRA loc_00BFC7

  loc_00BF69:
    CMP #$F2
    BNE loc_00BF72
    JSR $&code_00B8AC
    BRA loc_00BFC7

  loc_00BF72:
    CMP #$F3
    BNE loc_00BF7B
    JSR $&binary_00B7E2
    BRA loc_00BFC7

  loc_00BF7B:
    CMP #$F4
    BNE loc_00BF84
    JSR $&code_00B8BA
    BRA loc_00BFC7

  loc_00BF84:
    CMP #$F5
    BNE loc_00BF8D
    JSR $&code_00B7F8
    BRA loc_00BFC7

  loc_00BF8D:
    CMP #$F8
    BNE loc_00BF96
    JSR $&binary_00BA0A
    BRA loc_00BFC7

  loc_00BF96:
    CMP #$F9
    BNE loc_00BF9F
    JSR $&code_00BA22
    BRA loc_00BFC7

  loc_00BF9F:
    CMP #$FA
    BNE loc_00BFAA
    LDA #$80
    TSB $11AD
    BRA loc_00BFC7

  loc_00BFAA:
    CMP #$FB
    BNE loc_00BFB7
    LDA #$80
    TRB $11AD
    STZ $DD
    BRA loc_00BFC7

  loc_00BFB7:
    CMP #$FE
    BNE loc_00BFC0
    JSR $&code_00BA3C
    BRA loc_00BFC7

  loc_00BFC0:
    CMP $0D
    BNE loc_00BFC7
    JSR $&code_00B95F

  loc_00BFC7:
    STZ $F6
    RTS 
}

code_00BFCA {
    LDA $15F0
    CMP #$E2
    BNE loc_00BFD6
    JSR $&binary_00B729
    BRA loc_00BFF1

  loc_00BFD6:
    CMP #$E3
    BNE loc_00BFDF
    JSR $&binary_00B7E2
    BRA loc_00BFF1

  loc_00BFDF:
    CMP #$E4
    BNE loc_00BFE8
    JSR $&code_00B78D
    BRA loc_00BFF1

  loc_00BFE8:
    CMP #$E5
    BNE loc_00BFF1
    JSR $&code_00B78D
    BRA loc_00BFF1

  loc_00BFF1:
    STZ $F6
    RTS 
}

code_00BFF4 {
    LDA $15F0
    CMP #$01
    BNE loc_00C000
    JSR $&bank01_entry.code_0082E2
    BRA loc_00C03A

  loc_00C000:
    CMP #$04
    BNE loc_00C010
    JSR $&command_pool_reader.code_00D2D0
    JSR $&module_01_D2DC.code_00D2DC
    JSL $@engine_core.code_000003
    BRA loc_00C03A

  loc_00C010:
    CMP #$05
    BNE loc_00C020
    JSR $&command_pool_reader.code_00D2D6
    JSR $&module_01_D2DC.code_00D2DC
    JSL $@engine_core.code_000003
    BRA loc_00C03A

  loc_00C020:
    CMP #$0B
    BNE loc_00C02D
    JSR $&binary_00C2DF
    JSL $@engine_core.code_000003
    BRA loc_00C03A

  loc_00C02D:
    CMP #$0C
    BNE loc_00C03A
    JSR $&code_00C367
    JSL $@engine_core.code_000003
    BRA loc_00C03A

  loc_00C03A:
    STZ $F6
    RTS 
}

code_00C03D {
    LDA #$11
    STA $7EA300
    LDA $15F0
    STA $7EA301
    LDA #$00
    STA $7EA302
    JSR $&bank01_entry.code_0082E2
    STZ $F6
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_00C056 {
    LDA $15F0
    CMP #$90
    BEQ loc_00C06D
    JSR $&code_00C07D
    LDA $15F0
    AND #$0F
    STA $10FC
    STA $10FB
    BRA loc_00C076

  loc_00C06D:
    STZ $10FC
    STZ $10FB
    JSR $&code_00C07D

  loc_00C076:
    LDX $2A
    STX $26
    STZ $F6
    RTS 
}

code_00C07D {
    LDA #$11
    STA $7EA300
    LDA $field_facing_speed
    AND #$30
    BIT #$20
    BNE loc_00C093
    CLC 
    ADC #$10
    ORA #$01
    BRA loc_00C09D

  loc_00C093:
    BIT #$10
    BNE loc_00C09B
    LDA #$41
    BRA loc_00C09D

  loc_00C09B:
    LDA #$31

  loc_00C09D:
    STA $7EA301
    LDA #$00
    STA $7EA302
    BRL bank01_entry.code_0082E2
}
---------------------------------------------

binary_00C0AA {
    LDA #$01
    STA $1700
    LDA $15F0
    STA $1701
    LDA #$11
    STA $1702
    LDA #$F8
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.24.4 Opcodes $04-$0F: the entry command".

code_00C0C4 {
    PHB 
    PHD 
    LDA #$20
    TSB $80
    REP #$20
    LDX $15F0
    SEP #$20
    LDY $0E
    LDA $15FA
    JSL $@engine_core.code_00180C
    PLD 
    PLB 
    LDA $FD
    BIT #$40
    BEQ loc_00C0FC
    AND #$03
    STA $FD
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA $FD
    STA $143E, X
    STZ $FD

  loc_00C0FC:
    STZ $F6
    RTS 
}
---------------------------------------------

binary_00C0FF {
    REP #$20
    LDA $15F0
    AND #$FF00
    XBA 
    SEP #$20
    JSL $@engine_core.binary_000021
    SEP #$20
    LDA $15F2
    BIT #$80
    BNE loc_00C13C
    STZ $F6
    RTS 
}

code_00C11A {
    LDA #$30
    TRB $80
    REP #$20
    STZ $15F2
    LDA $80
    BIT #$0040
    BNE code_00C137
    LDA $15F0
    AND #$FF00
    XBA 
    SEP #$20
    JSL $@engine_core.binary_000021
}

code_00C137 {
    SEP #$20
    LDA $15F2

  loc_00C13C:
    BIT #$01
    BEQ loc_00C15E
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA #$40
    ORA $1165, X
    STA $1165, X
    REP #$20
    TXA 
    ASL 
    TAX 
    LDA $0C
    STA $1127, X
    SEP #$20

  loc_00C15E:
    JSR $&code_00C164
    STZ $F6
    RTS 
}
---------------------------------------------

code_00C164 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    JSR $&bank01_entry.code_00A8DF
    JSR $&command_pool_reader.code_00D18E
    JSR $&command_pool_reader.code_00D1EB
    JSR $&command_pool_reader.code_00D24C
    JSR $&command_pool_reader.code_00D169
    JSR $&command_pool_reader.code_00D299
    LDA $DA
    REP #$20
    AND $0D
    XBA 
    STA $DB
    SEP #$20
    JSR $&bank01_entry.code_00A899
    JSR $&code_00B088
    JSR $&bank01_entry.code_009318
    JSR $&code_00B605
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&code_00B45B
    JSR $&code_00BDC5
    JSR $&code_00B9A2
    LDA #$00
    STA $INIDISP
    BRL code_00B6FF
}

code_00C1AD {
    REP #$20
    LDA $F0
    CMP #$0400
    BCC code_00C1D1
    CMP #$0500
    BCC loc_00C1EF
    CMP #$0900
    BCS loc_00C1EF
    CMP #$08FF
    BEQ loc_00C1C7
    SEP #$20

  loc_00C1C7:
    SEP #$20
    JSR $&code_00B6DD
    BRA loc_00C1EF
}
---------------------------------------------

binary_00C1CE {
    BRL binary_00C2A3
}
---------------------------------------------

code_00C1D1 {
    SEP #$20
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $145D, X
    BIT #$20
    BNE loc_00C1EF
    LDA $143E, X
    AND #$03
    ORA #$C0
    STA $FD
    BRA loc_00C1EF

  loc_00C1EF:
    SEP #$20
    LDA $F6
    BIT #$80
    BNE loc_00C1F8
    RTS 

  loc_00C1F8:
    LDA $15F9
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP $global_coord_y
    BCC loc_00C238
    BNE loc_00C25D
    LDA $1127, X
    CMP $global_coord_x
    BCS loc_00C23A
    LDA #$03
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $145D, X
    BIT #$20
    BNE loc_00C27E
    LDA $FD
    BPL loc_00C27E
    LDA $143E, X
    AND #$FC
    ORA #$03
    STA $143E, X
    BRA loc_00C27E

  loc_00C238:
    BRA code_00C282

  loc_00C23A:
    LDA #$01
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $145D, X
    BIT #$20
    BNE loc_00C27E
    LDA $FD
    BPL loc_00C27E
    LDA $143E, X
    AND #$FC
    ORA #$02
    STA $143E, X
    BRA loc_00C27E

  loc_00C25D:
    LDA #$02
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $145D, X
    BIT #$20
    BNE code_00C2A4
    LDA $FD
    BPL code_00C2A4
    LDA $143E, X
    AND #$FC
    ORA #$01
    STA $143E, X

  loc_00C27E:
    BRA code_00C2A4
}
---------------------------------------------

binary_00C280 {
    BRA binary_00C2A3
}
---------------------------------------------

code_00C282 {
    LDA #$00
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $145D, X
    BIT #$20
    BNE code_00C2A4
    LDA $FD
    BPL code_00C2A4
    LDA $143E, X
    AND #$FC
    STA $143E, X
    BRA code_00C2A4
}
---------------------------------------------

binary_00C2A3 {
    RTS 
}
---------------------------------------------

code_00C2A4 {
    LDA $field_facing_speed
    LSR 
    LSR 
    AND #$0C
    ORA $15FA
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@module_01_EF79.data_01FEC0, X
    STA $15FB
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$03
    ASL 
    ASL 
    ORA $15FA
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $@module_01_EF79.data_01FED0, X
    STA $15FC
    RTS 
}
---------------------------------------------

binary_00C2DF {
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$03
    ORA #$80
    STA $FD
    TXA 
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP $global_coord_y
    BCC loc_00C352
    BNE loc_00C33B
    LDA $1127, X
    CMP $global_coord_x
    BCS loc_00C324
    LDA #$03
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$03
    STA $143E, X
    RTS 

  loc_00C324:
    LDA #$01
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$02
    STA $143E, X
    RTS 

  loc_00C33B:
    LDA #$02
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$01
    STA $143E, X
    RTS 

  loc_00C352:
    LDA #$00
    STA $15FA
    REP #$20
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    STA $143E, X
    RTS 
}

code_00C367 {
    LDA $15F9
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    STA $143E, X
    LDA $FD
    AND #$03
    ORA $143E, X
    STA $143E, X
    RTS 
}