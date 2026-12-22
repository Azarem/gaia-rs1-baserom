?BANK 01

?INCLUDE 'field_map'
?INCLUDE 'field_map_tables'
?INCLUDE 'module_01_EF79'

!global_map_id                  1009
!global_coord_x                 100B
!global_coord_y                 100C
!global_unknown_100d            100D
!field_facing_speed             11A0

---------------------------------------------

code_00D836 {
    LDX $AE
    PHX 
    LDX $0E
    STZ $00

  loc_00D83D:
    LDA $00
    CMP #$1F
    BCS loc_00D84C
    JSR $&code_00D850
    INC $00
    INX 
    INX 
    BRA loc_00D83D

  loc_00D84C:
    PLX 
    STX $AE
    RTS 
}

code_00D850 {
    PHX 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $1165, X
    BIT #$40
    BNE loc_00D876
    PLX 
    LDA $1127, X
    SEC 
    SBC $global_coord_x
    CLC 
    ADC #$09
    REP #$20
    AND $0D
    CMP #$0013
    BCC loc_00D87C
    BRL loc_00DA0F

  loc_00D876:
    PLX 
    REP #$20
    BRL loc_00DA0F

  loc_00D87C:
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$0008
    STA $AE
    LDA $08
    BIT #$0004
    BEQ loc_00D8AA
    BIT #$0002
    BEQ loc_00D89E
    LDA $06
    AND $0D
    CLC 
    ADC $AE
    STA $AE
    BRA loc_00D8AA

  loc_00D89E:
    LDA $06
    AND $0D
    EOR $0C
    INC 
    CLC 
    ADC $AE
    STA $AE

  loc_00D8AA:
    PHX 
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    BIT #$04
    BNE loc_00D8D0
    LDA #$08
    STA $C8
    PLX 
    LDA $14F8, X
    BEQ loc_00D8C5
    DEC 
    STA $14F8, X

  loc_00D8C5:
    LDA $14F9, X
    BEQ loc_00D916
    DEC 
    STA $14F9, X
    BRA loc_00D916

  loc_00D8D0:
    BIT #$08
    BNE loc_00D8F3
    LDA #$08
    STA $C8
    PLX 
    LDA $1C
    AND #$01
    BEQ loc_00D916
    LDA $14F8, X
    BEQ loc_00D8E8
    DEC 
    STA $14F8, X

  loc_00D8E8:
    LDA $14F9, X
    BEQ loc_00D916
    DEC 
    STA $14F9, X
    BRA loc_00D916

  loc_00D8F3:
    LDA #$04
    STA $C8
    PLX 
    LDA $14F8, X
    BEQ loc_00D907
    DEC 
    STA $14F8, X
    BEQ loc_00D907
    DEC 
    STA $14F8, X

  loc_00D907:
    LDA $14F9, X
    BEQ loc_00D916
    DEC 
    STA $14F9, X
    BEQ loc_00D916
    DEC 
    STA $14F9, X

  loc_00D916:
    LDA $14F8, X
    REP #$20
    AND $0D
    CLC 
    ADC $AE
    STA $AE
    LDA $14F9, X
    AND $0D
    STA $C4
    LDA $AE
    SEC 
    SBC $C4
    CMP #$0100
    BNE loc_00D934
    INC 

  loc_00D934:
    STA $AE
    SEP #$20
    LDA $1128, X
    SEC 
    SBC $global_coord_y
    CLC 
    ADC #$08
    REP #$20
    AND $0D
    CMP #$0011
    BCC loc_00D94E
    BRL loc_00DA0F

  loc_00D94E:
    ASL 
    ASL 
    ASL 
    ASL 
    SEC 
    SBC #$0010
    STA $B0
    LDA $08
    BIT #$0004
    BNE loc_00D97B
    BIT #$0002
    BEQ loc_00D96F
    LDA $06
    AND $0D
    CLC 
    ADC $B0
    STA $B0
    BRA loc_00D97B

  loc_00D96F:
    LDA $06
    AND $0D
    EOR $0C
    INC 
    CLC 
    ADC $B0
    STA $B0

  loc_00D97B:
    PHX 
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143E, X
    BIT #$04
    BNE loc_00D99D
    PLX 
    LDA $14BA, X
    BEQ loc_00D992
    DEC 
    STA $14BA, X

  loc_00D992:
    LDA $14BB, X
    BEQ loc_00D9DB
    DEC 
    STA $14BB, X
    BRA loc_00D9DB

  loc_00D99D:
    BIT #$08
    BNE loc_00D9BC
    PLX 
    LDA $1C
    AND #$01
    BEQ loc_00D9DB
    LDA $14BA, X
    BEQ loc_00D9B1
    DEC 
    STA $14BA, X

  loc_00D9B1:
    LDA $14BB, X
    BEQ loc_00D9DB
    DEC 
    STA $14BB, X
    BRA loc_00D9DB

  loc_00D9BC:
    PLX 
    LDA $14BA, X
    BEQ loc_00D9CC
    DEC 
    STA $14BA, X
    BEQ loc_00D9CC
    DEC 
    STA $14BA, X

  loc_00D9CC:
    LDA $14BB, X
    BEQ loc_00D9DB
    DEC 
    STA $14BB, X
    BEQ loc_00D9DB
    DEC 
    STA $14BB, X

  loc_00D9DB:
    LDA $14BA, X
    REP #$20
    AND $0D
    CLC 
    ADC $B0
    STA $B0
    LDA $14BB, X
    AND $0D
    STA $C4
    LDA $B0
    SEC 
    SBC $C4
    STA $B0
    REP #$20
    LDA $B0
    CMP #$00F0
    BCS loc_00DA0B

  loc_00D9FE:
    CLC 
    ADC #$0010
    BMI loc_00DA0F
    DEC $B0
    JSR $&code_00DA41
    BRA loc_00DA3E

  loc_00DA0B:
    BMI loc_00D9FE
    BRA loc_00DA0F

  loc_00DA0F:
    SEP #$20
    LDA $14BA, X
    BEQ loc_00DA1C
    DEC 
    STA $14BA, X
    BRA loc_00DA3B

  loc_00DA1C:
    LDA $14BB, X
    BEQ loc_00DA27
    DEC 
    STA $14BB, X
    BRA loc_00DA3B

  loc_00DA27:
    LDA $14F8, X
    BEQ loc_00DA32
    DEC 
    STA $14F8, X
    BRA loc_00DA3B

  loc_00DA32:
    LDA $14F9, X
    BEQ loc_00DA3B
    DEC 
    STA $14F9, X

  loc_00DA3B:
    JSR $&code_00E3E4

  loc_00DA3E:
    SEP #$20
    RTS 
}

code_00DA41 {
    PHX 
    LDA $00
    REP #$20
    AND $0D
    STA $CE
    TAX 
    LDA $145D, X
    AND #$001F
    CMP #$0018
    BCS loc_00DA7C
    PHA 
    CLC 
    ADC #$0006
    ASL 
    ASL 
    ASL 
    ASL 
    STA $FA
    PLA 
    ASL 
    CLC 
    ADC $2C
    TAX 
    LDA $@field_map_tables.tilesets, X
    PHA 
    AND #$1C00
    LSR 
    STA $72
    PLA 
    AND #$0380
    ASL 
    ASL 
    STA $74
    BRA loc_00DAA1

  loc_00DA7C:
    SEC 
    SBC #$0018
    PHA 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $FA
    PLA 
    CLC 
    ADC #$0035
    ASL 
    TAX 
    LDA $@field_map_tables.single_tile_blocks, X
    PHA 
    AND #$1C00
    LSR 
    STA $72
    PLA 
    AND #$0380
    ASL 
    ASL 
    STA $74

  loc_00DAA1:
    LDX $CE
    LDA $1400, X
    BIT #$0080
    BEQ loc_00DABC
    LDA $1165, X
    BIT #$0080
    BNE loc_00DABC
    LDA #$3000
    STA $76
    STA $78
    BRA loc_00DAE0

  loc_00DABC:
    LDA $1400, X
    BIT #$0010
    BEQ loc_00DAC9
    LDA #$3000
    BRA loc_00DACC

  loc_00DAC9:
    LDA #$2000

  loc_00DACC:
    STA $76
    LDA $1400, X
    BIT #$0008
    BEQ loc_00DADB
    LDA #$1000
    BRA loc_00DADE

  loc_00DADB:
    LDA #$2000

  loc_00DADE:
    STA $78

  loc_00DAE0:
    LDA $143E, X
    BIT #$0080
    BNE loc_00DB0B
    BIT #$0002
    BNE loc_00DAFC
    BIT #$0001
    BNE loc_00DAF7
    JSR $&code_00DC3C
    BRA loc_00DB09

  loc_00DAF7:
    JSR $&code_00DD96
    BRA loc_00DB09

  loc_00DAFC:
    BIT #$0001
    BNE loc_00DB06
    JSR $&code_00DEF0
    BRA loc_00DB09

  loc_00DB06:
    JSR $&code_00DF18

  loc_00DB09:
    PLX 
    RTS 

  loc_00DB0B:
    BIT #$0002
    BNE loc_00DB1F
    BIT #$0001
    BNE loc_00DB1A
    JSR $&code_00E414
    BRA loc_00DB09

  loc_00DB1A:
    JSR $&code_00E56E
    BRA loc_00DB09

  loc_00DB1F:
    BIT #$0001
    BNE loc_00DB29
    JSR $&code_00E6C8
    BRA loc_00DB09

  loc_00DB29:
    JSR $&code_00E6EB
    BRA loc_00DB09

  code_00DB2E:
    LDA $1C
    BIT $C8
    BEQ loc_00DB36
    CLC 
    RTS 

  loc_00DB36:
    SEC 
    RTS 
}

code_00DB38 {
    TXA 
    ASL 
    TAX 
    LDA $14BB, X
    AND $0D
    BEQ loc_00DB4A
    LDA $1C
    BIT $C8
    BNE loc_00DB77
    BRA loc_00DB75

  loc_00DB4A:
    LDA $14BA, X
    AND $0D
    BEQ loc_00DB59
    LDA $1C
    BIT $C8
    BNE loc_00DB77
    BRA loc_00DB75

  loc_00DB59:
    LDA $14F8, X
    AND $0D
    BEQ loc_00DB68
    LDA $1C
    BIT $C8
    BNE loc_00DB77
    BRA loc_00DB75

  loc_00DB68:
    LDA $14F9, X
    AND $0D
    BEQ loc_00DB75
    LDA $1C
    BIT $C8
    BNE loc_00DB77

  loc_00DB75:
    CLC 
    RTS 

  loc_00DB77:
    SEC 
    RTS 
}

code_00DB79 {
    TXA 
    ASL 
    TAX 
    LDA $14BA, X
    AND $0D
    BEQ loc_00DB8B
    LDA $1C
    BIT $C8
    BNE loc_00DBB8
    BRA loc_00DBB6

  loc_00DB8B:
    LDA $14BB, X
    AND $0D
    BEQ loc_00DB9A
    LDA $1C
    BIT $C8
    BNE loc_00DBB8
    BRA loc_00DBB6

  loc_00DB9A:
    LDA $14F8, X
    AND $0D
    BEQ loc_00DBA9
    LDA $1C
    BIT $C8
    BNE loc_00DBB8
    BRA loc_00DBB6

  loc_00DBA9:
    LDA $14F9, X
    AND $0D
    BEQ loc_00DBB6
    LDA $1C
    BIT $C8
    BNE loc_00DBB8

  loc_00DBB6:
    CLC 
    RTS 

  loc_00DBB8:
    SEC 
    RTS 
}

code_00DBBA {
    TXA 
    ASL 
    TAX 
    LDA $14F8, X
    AND $0D
    BEQ loc_00DBCC
    LDA $1C
    BIT $C8
    BNE loc_00DBF9
    BRA loc_00DBF7

  loc_00DBCC:
    LDA $14F9, X
    AND $0D
    BEQ loc_00DBDB
    LDA $1C
    BIT $C8
    BNE loc_00DBF9
    BRA loc_00DBF7

  loc_00DBDB:
    LDA $14BB, X
    AND $0D
    BEQ loc_00DBEA
    LDA $1C
    BIT $C8
    BNE loc_00DBF9
    BRA loc_00DBF7

  loc_00DBEA:
    LDA $14BA, X
    AND $0D
    BEQ loc_00DBF7
    LDA $1C
    BIT $C8
    BNE loc_00DBF9

  loc_00DBF7:
    CLC 
    RTS 

  loc_00DBF9:
    SEC 
    RTS 
}

code_00DBFB {
    TXA 
    ASL 
    TAX 
    LDA $14F9, X
    AND $0D
    BEQ loc_00DC0D
    LDA $1C
    BIT $C8
    BNE loc_00DC3A
    BRA loc_00DC38

  loc_00DC0D:
    LDA $14F8, X
    AND $0D
    BEQ loc_00DC1C
    LDA $1C
    BIT $C8
    BNE loc_00DC3A
    BRA loc_00DC38

  loc_00DC1C:
    LDA $14BB, X
    AND $0D
    BEQ loc_00DC2B
    LDA $1C
    BIT $C8
    BNE loc_00DC3A
    BRA loc_00DC38

  loc_00DC2B:
    LDA $14BA, X
    AND $0D
    BEQ loc_00DC38
    LDA $1C
    BIT $C8
    BNE loc_00DC3A

  loc_00DC38:
    CLC 
    RTS 

  loc_00DC3A:
    SEC 
    RTS 
}

code_00DC3C {
    PHX 
    LDA $143E, X
    BIT #$0010
    BNE loc_00DCBF
    BIT #$0020
    BEQ loc_00DC4D
    BRL loc_00DD24

  loc_00DC4D:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DC67
    LDA $143E, X
    AND #$000C
    BNE loc_00DC62
    JSR $&code_00DB2E
    BRA loc_00DC65

  loc_00DC62:
    JSR $&code_00DB38

  loc_00DC65:
    BCS loc_00DC93

  loc_00DC67:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0001
    STA $6C
    LDA #$0002
    STA $6E
    LDA #$0003
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00DF40

  loc_00DC93:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0001
    STA $6C
    LDA #$0003
    STA $6E
    LDA #$0002
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00DF40

  loc_00DCBF:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DCCC
    JSR $&code_00DB2E
    BCS loc_00DCF8

  loc_00DCCC:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0000
    STA $6C
    LDA #$0001
    STA $6E
    LDA #$0001
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00DF40

  loc_00DCF8:
    PLX 
    LDA #$0002
    STA $6A
    LDA #$0002
    STA $6C
    LDA #$0003
    STA $6E
    LDA #$0003
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00DF40

  loc_00DD24:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DD3E
    LDA $143E, X
    AND #$000C
    BNE loc_00DD39
    JSR $&code_00DB2E
    BRA loc_00DD3C

  loc_00DD39:
    JSR $&code_00DB38

  loc_00DD3C:
    BCS loc_00DD6A

  loc_00DD3E:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0001
    STA $6C
    LDA #$0002
    STA $6E
    LDA #$0003
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00DF40

  loc_00DD6A:
    PLX 
    LDA #$0001
    STA $6A
    LDA #$0000
    STA $6C
    LDA #$0003
    STA $6E
    LDA #$0002
    STA $70
    LDA #$4000
    STA $62
    LDA #$4000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00DF40
}

code_00DD96 {
    PHX 
    LDA $143E, X
    BIT #$0010
    BNE loc_00DE19
    BIT #$0020
    BEQ loc_00DDA7
    BRL loc_00DE7E

  loc_00DDA7:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DDC1
    LDA $143E, X
    AND #$000C
    BNE loc_00DDBC
    JSR $&code_00DB2E
    BRA loc_00DDBF

  loc_00DDBC:
    JSR $&code_00DB79

  loc_00DDBF:
    BCS loc_00DDED

  loc_00DDC1:
    PLX 
    LDA #$0004
    STA $6A
    LDA #$0005
    STA $6C
    LDA #$0006
    STA $6E
    LDA #$0007
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E005

  loc_00DDED:
    PLX 
    LDA #$0004
    STA $6A
    LDA #$0005
    STA $6C
    LDA #$0007
    STA $6E
    LDA #$0006
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E005

  loc_00DE19:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DE26
    JSR $&code_00DB2E
    BCS loc_00DE52

  loc_00DE26:
    PLX 
    LDA #$0004
    STA $6A
    LDA #$0004
    STA $6C
    LDA #$0005
    STA $6E
    LDA #$0005
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E005

  loc_00DE52:
    PLX 
    LDA #$0006
    STA $6A
    LDA #$0006
    STA $6C
    LDA #$0007
    STA $6E
    LDA #$0007
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E005

  loc_00DE7E:
    LDA $145D, X
    BIT #$0020
    BNE loc_00DE98
    LDA $143E, X
    AND #$000C
    BNE loc_00DE93
    JSR $&code_00DB2E
    BRA loc_00DE96

  loc_00DE93:
    JSR $&code_00DB79

  loc_00DE96:
    BCS loc_00DEC4

  loc_00DE98:
    PLX 
    LDA #$0004
    STA $6A
    LDA #$0005
    STA $6C
    LDA #$0006
    STA $6E
    LDA #$0007
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E005

  loc_00DEC4:
    PLX 
    LDA #$0005
    STA $6A
    LDA #$0004
    STA $6C
    LDA #$0007
    STA $6E
    LDA #$0006
    STA $70
    LDA #$4000
    STA $62
    LDA #$4000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E005
}

code_00DEF0 {
    PHX 
    LDA $145D, X
    BIT #$0020
    BNE loc_00DF10
    LDA $143E, X
    BIT #$0010
    BNE loc_00DF06
    AND #$000C
    BNE loc_00DF0B

  loc_00DF06:
    JSR $&code_00DB2E
    BRA loc_00DF0E

  loc_00DF0B:
    JSR $&code_00DBBA

  loc_00DF0E:
    BCS loc_00DF14

  loc_00DF10:
    PLX 
    BRL loc_00E0C8

  loc_00DF14:
    PLX 
    BRL loc_00E18B
}

code_00DF18 {
    PHX 
    LDA $145D, X
    BIT #$0020
    BNE loc_00DF3C
    LDA $143E, X
    BIT #$0010
    BNE loc_00DF2E
    AND #$000C
    BNE loc_00DF33

  loc_00DF2E:
    JSR $&code_00DB2E
    BRA loc_00DF36

  loc_00DF33:
    JSR $&code_00DBFB

  loc_00DF36:
    BCS loc_00DF3C
    PLX 
    BRL loc_00E24A

  loc_00DF3C:
    PLX 
    BRL loc_00E319

  loc_00DF40:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA $6A
    CLC 
    ADC $FA
    ORA $62
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA $6C
    CLC 
    ADC $FA
    ORA $64
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA $6E
    CLC 
    ADC $FA
    ORA $66
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA $70
    CLC 
    ADC $FA
    ORA $68
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    REP #$20
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 

  loc_00E005:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA $6A
    CLC 
    ADC $FA
    ORA $62
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA $6C
    CLC 
    ADC $FA
    ORA $64
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA $6E
    CLC 
    ADC $FA
    ORA $66
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA $70
    CLC 
    ADC $FA
    ORA $68
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 

  loc_00E0C8:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    DEC 
    STA $1A01, X
    REP #$20
    LDA #$0008
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    DEC 
    STA $1A05, X
    REP #$20
    LDA #$0009
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    DEC 
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$000A
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    DEC 
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA #$000B
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 

  loc_00E18B:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA #$000C
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA #$000D
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$000E
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA #$000F
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 

  loc_00E24A:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    DEC 
    STA $1A01, X
    REP #$20
    LDA #$0009
    CLC 
    ADC $FA
    ORA #$4000
    ORA $76
    ORA $72
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    DEC 
    STA $1A05, X
    REP #$20
    LDA #$0008
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    DEC 
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$000B
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    DEC 
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA #$000A
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 

  loc_00E319:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA #$000D
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0008
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA #$000C
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0008
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$000F
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$08
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$08
    STA $1A0D, X
    REP #$20
    LDA #$000E
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    STA $1C00, X
    RTS 
}

code_00E3E4 {
    PHX 
    LDA $00
    REP #$20
    AND $0D
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA #$F0
    STA $1A00, X
    STA $1A01, X
    LDA #$F0
    STA $1A04, X
    STA $1A05, X
    LDA #$F0
    STA $1A08, X
    STA $1A09, X
    LDA #$F0
    STA $1A0C, X
    STA $1A0D, X
    PLX 
    RTS 
}

code_00E414 {
    PHX 
    LDA $143E, X
    BIT #$0010
    BNE loc_00E497
    BIT #$0020
    BEQ loc_00E425
    BRL loc_00E4FC

  loc_00E425:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E43F
    LDA $143E, X
    AND #$000C
    BNE loc_00E43A
    JSR $&code_00DB2E
    BRA loc_00E43D

  loc_00E43A:
    JSR $&code_00DB38

  loc_00E43D:
    BCS loc_00E46B

  loc_00E43F:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0002
    STA $6C
    LDA #$0004
    STA $6E
    LDA #$0006
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E70E

  loc_00E46B:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0002
    STA $6C
    LDA #$0006
    STA $6E
    LDA #$0004
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E70E

  loc_00E497:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E4A4
    JSR $&code_00DB2E
    BCS loc_00E4D0

  loc_00E4A4:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0000
    STA $6C
    LDA #$0002
    STA $6E
    LDA #$0002
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E70E

  loc_00E4D0:
    PLX 
    LDA #$0004
    STA $6A
    LDA #$0004
    STA $6C
    LDA #$0006
    STA $6E
    LDA #$0006
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E70E

  loc_00E4FC:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E516
    LDA $143E, X
    AND #$000C
    BNE loc_00E511
    JSR $&code_00DB2E
    BRA loc_00E514

  loc_00E511:
    JSR $&code_00DB38

  loc_00E514:
    BCS loc_00E542

  loc_00E516:
    PLX 
    LDA #$0000
    STA $6A
    LDA #$0002
    STA $6C
    LDA #$0004
    STA $6E
    LDA #$0006
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E70E

  loc_00E542:
    PLX 
    LDA #$0002
    STA $6A
    LDA #$0000
    STA $6C
    LDA #$0006
    STA $6E
    LDA #$0004
    STA $70
    LDA #$4000
    STA $62
    LDA #$4000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E70E
}

code_00E56E {
    PHX 
    LDA $143E, X
    BIT #$0010
    BNE loc_00E5F1
    BIT #$0020
    BEQ loc_00E57F
    BRL loc_00E656

  loc_00E57F:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E599
    LDA $143E, X
    AND #$000C
    BNE loc_00E594
    JSR $&code_00DB2E
    BRA loc_00E597

  loc_00E594:
    JSR $&code_00DB79

  loc_00E597:
    BCS loc_00E5C5

  loc_00E599:
    PLX 
    LDA #$0008
    STA $6A
    LDA #$000A
    STA $6C
    LDA #$000C
    STA $6E
    LDA #$000E
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E7E5

  loc_00E5C5:
    PLX 
    LDA #$0008
    STA $6A
    LDA #$000A
    STA $6C
    LDA #$000E
    STA $6E
    LDA #$000C
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E7E5

  loc_00E5F1:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E5FE
    JSR $&code_00DB2E
    BCS loc_00E62A

  loc_00E5FE:
    PLX 
    LDA #$0008
    STA $6A
    LDA #$0008
    STA $6C
    LDA #$000A
    STA $6E
    LDA #$000A
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E7E5

  loc_00E62A:
    PLX 
    LDA #$000C
    STA $6A
    LDA #$000C
    STA $6C
    LDA #$000E
    STA $6E
    LDA #$000E
    STA $70
    LDA #$0000
    STA $62
    LDA #$4000
    STA $64
    LDA #$0000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E7E5

  loc_00E656:
    LDA $145D, X
    BIT #$0020
    BNE loc_00E670
    LDA $143E, X
    AND #$000C
    BNE loc_00E66B
    JSR $&code_00DB2E
    BRA loc_00E66E

  loc_00E66B:
    JSR $&code_00DB79

  loc_00E66E:
    BCS loc_00E69C

  loc_00E670:
    PLX 
    LDA #$0008
    STA $6A
    LDA #$000A
    STA $6C
    LDA #$000C
    STA $6E
    LDA #$000E
    STA $70
    LDA #$0000
    STA $62
    LDA #$0000
    STA $64
    LDA #$0000
    STA $66
    LDA #$0000
    STA $68
    BRL loc_00E7E5

  loc_00E69C:
    PLX 
    LDA #$000A
    STA $6A
    LDA #$0008
    STA $6C
    LDA #$000E
    STA $6E
    LDA #$000C
    STA $70
    LDA #$4000
    STA $62
    LDA #$4000
    STA $64
    LDA #$4000
    STA $66
    LDA #$4000
    STA $68
    BRL loc_00E7E5
}

code_00E6C8 {
    PHX 
    LDA $145D, X
    BIT #$0020
    BNE loc_00E6E3
    LDA $143E, X
    AND #$000C
    BNE loc_00E6DE
    JSR $&code_00DB2E
    BRA loc_00E6E1

  loc_00E6DE:
    JSR $&code_00DBBA

  loc_00E6E1:
    BCS loc_00E6E7

  loc_00E6E3:
    PLX 
    BRL loc_00E8BA

  loc_00E6E7:
    PLX 
    BRL loc_00E98F
}

code_00E6EB {
    PHX 
    LDA $145D, X
    BIT #$0020
    BNE loc_00E70A
    LDA $143E, X
    AND #$000C
    BNE loc_00E701
    JSR $&code_00DB2E
    BRA loc_00E704

  loc_00E701:
    JSR $&code_00DBFB

  loc_00E704:
    BCS loc_00E70A
    PLX 
    BRL loc_00EA60

  loc_00E70A:
    PLX 
    BRL loc_00EB41

  loc_00E70E:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA $6A
    CLC 
    ADC $FA
    ORA $62
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA $6C
    CLC 
    ADC $FA
    ORA $64
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA $6E
    CLC 
    ADC $FA
    ORA $66
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA $70
    CLC 
    ADC $FA
    ORA $68
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    REP #$20
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 

  loc_00E7E5:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA $6A
    CLC 
    ADC $FA
    ORA $62
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA $6C
    CLC 
    ADC $FA
    ORA $64
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA $6E
    CLC 
    ADC $FA
    ORA $66
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA $70
    CLC 
    ADC $FA
    ORA $68
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 

  loc_00E8BA:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    DEC 
    STA $1A01, X
    REP #$20
    LDA #$0020
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    DEC 
    STA $1A05, X
    REP #$20
    LDA #$0022
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    DEC 
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$0024
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    DEC 
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA #$0026
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 

  loc_00E98F:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA #$0028
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA #$002A
    CLC 
    ADC $FA
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$002C
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA #$002E
    CLC 
    ADC $FA
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 

  loc_00EA60:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    DEC 
    STA $1A01, X
    REP #$20
    LDA #$0022
    CLC 
    ADC $FA
    ORA #$4000
    ORA $76
    ORA $72
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    DEC 
    STA $1A05, X
    REP #$20
    LDA #$0020
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    DEC 
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$0026
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    DEC 
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA #$0024
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 

  loc_00EB41:
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $AE
    SEC 
    SBC #$0008
    STA $AE
    LDA $B0
    SEC 
    SBC #$0010
    STA $B0
    SEP #$20
    LDA $AF
    AND #$01
    STA $C4
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $AE
    CLC 
    ADC $DD
    STA $1A00, X
    LDA $B0
    STA $1A01, X
    REP #$20
    LDA #$002A
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A02, X
    LDA $AE
    CLC 
    ADC #$0010
    SEP #$20
    CLC 
    ADC $DD
    STA $1A04, X
    XBA 
    AND #$01
    ASL 
    ASL 
    PHA 
    ORA $C4
    STA $C4
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $C4
    STA $C4
    LDA $B0
    STA $1A05, X
    REP #$20
    LDA #$0028
    CLC 
    ADC $FA
    ORA #$4000
    ORA $72
    ORA $76
    STA $1A06, X
    SEP #$20
    LDA $AE
    CLC 
    ADC $DD
    STA $1A08, X
    REP #$20
    LDA $B0
    CLC 
    ADC #$0010
    SEP #$20
    STA $1A09, X
    REP #$20
    LDA #$002E
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0A, X
    SEP #$20
    LDA $AE
    CLC 
    ADC #$10
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA $B0
    CLC 
    ADC #$10
    STA $1A0D, X
    REP #$20
    LDA #$002C
    CLC 
    ADC $FA
    ORA #$4000
    ORA $74
    ORA $78
    STA $1A0E, X
    LDA $00
    AND #$001F
    TAX 
    SEP #$20
    LDA $C4
    ORA #$AA
    STA $1C00, X
    RTS 
}

code_00EC1E {
    LDA $100F
    STA $1127
    LDA $1010
    STA $1128
    LDA #$91
    STA $147C
    LDA #$0F
    STA $147D
    LDA #$6E
    STA $143E
    LDA #$58
    STA $145D
    LDX $global_map_id
    CPX $global_unknown_100d
    BNE loc_00EC4D

  loc_00EC46:
    LDA #$40
    TRB $1165
    BRA loc_00EC5A

  loc_00EC4D:
    LDX $15E6
    CPX $11AE
    BEQ loc_00EC46
    LDA #$40
    TSB $1165

  loc_00EC5A:
    LDA $1013
    STA $1129
    LDA $1014
    STA $112A
    LDA #$92
    STA $147E
    LDA #$0F
    STA $147F
    LDA #$5E
    STA $143F
    LDA #$59
    STA $145E
    LDX $global_map_id
    CPX $1011
    BNE loc_00EC89

  loc_00EC82:
    LDA #$40
    TRB $1166
    BRA loc_00EC96

  loc_00EC89:
    LDX $15E6
    CPX $11B0
    BEQ loc_00EC82
    LDA #$40
    TSB $1166

  loc_00EC96:
    LDA $1017
    STA $112B
    LDA $1018
    STA $112C
    LDA #$93
    STA $1480
    LDA #$0F
    STA $1481
    LDA #$5E
    STA $1440
    LDA #$5A
    STA $145F
    LDX $global_map_id
    CPX $1015
    BNE loc_00ECC5

  loc_00ECBE:
    LDA #$40
    TRB $1167
    BRA loc_00ECD2

  loc_00ECC5:
    LDX $15E6
    CPX $11B2
    BEQ loc_00ECBE
    LDA #$40
    TSB $1167

  loc_00ECD2:
    LDA $101B
    STA $112D
    LDA $101C
    STA $112E
    LDA #$94
    STA $1482
    LDA #$0F
    STA $1483
    LDA #$5E
    STA $1441
    LDA #$5B
    STA $1460
    LDX $global_map_id
    CPX $1019
    BNE loc_00ED01

  loc_00ECFA:
    LDA #$40
    TRB $1168
    BRA loc_00ED0E

  loc_00ED01:
    LDX $15E6
    CPX $11B4
    BEQ loc_00ECFA
    LDA #$40
    TSB $1168

  loc_00ED0E:
    LDA #$40
    TSB $1169
    TSB $116A
    LDA #$00
    STA $7EA400
    STA $7EA410
    STA $7EA420
    STA $7EA430
    STA $7EA440
    STA $7EA450
    LDA $10FC
    BEQ loc_00ED54
    DEC 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    STA $143E, X
    LDA $field_facing_speed
    AND #$30
    LSR 
    LSR 
    LSR 
    LSR 
    ORA $143E, X
    STA $143E, X

  loc_00ED54:
    RTS 
}

code_00ED55 {
    PHX 
    PHY 
    REP #$20
    AND $0D
    JSR $&field_map.code_00B053
    PHA 
    LSR 
    LDX $96
    STA $7EFF80, X
    PLA 
    CLC 
    ADC #$B000
    STA $7EFF40, X
    SEP #$20
    PLY 
    PLX 
    RTS 
}

code_00ED74 {
    PHX 
    PHY 
    REP #$20
    LDA $B4
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    LDX $96
    STA $7EFF80, X
    TXA 
    XBA 
    CLC 
    ADC #$F000
    STA $7EFF40, X
    LDA $DA
    AND $0D
    XBA 
    STA $DB
    LDX $96
    LDA $7EFF40, X
    TAY 
    LDA $B4
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $DB
    CLC 
    ADC #$&bank15_palette_b840
    TAX 
    LDA #$001F
    PHB 
    MVN #$7E, #$^bank15_palette_b840
    PLB 
    LDA $B6
    AND #$00F0
    LSR 
    LSR 
    LSR 
    STA $B4
    LDA $B6
    AND #$000F
    ASL 
    STA $B6
    STZ $B8
    LDX $96
    LDA $7EFF40, X
    STA $BA
    CLC 
    ADC #$0020
    STA $BC
    LDY #$0100
    PHB 
    LDA #$7E7E
    PHA 
    PLB 
    PLB 

  loc_00EDE5:
    LDA $BA
    AND #$001E
    CMP $B4
    BNE loc_00EDF3
    LDA #$0001
    STA $B8

  loc_00EDF3:
    LDA $B8
    BNE loc_00EE08
    LDA ($BA)
    STA ($BC)
    INC $BA
    INC $BA
    INC $BC
    INC $BC
    DEY 
    BNE loc_00EDE5
    BRA loc_00EE25

  loc_00EE08:
    LDA ($BA)
    JSR $&code_00EEF4
    STA ($BC)
    LDA $BA
    AND #$001E
    CMP $B6
    BNE loc_00EE1A
    STZ $B8

  loc_00EE1A:
    INC $BA
    INC $BA
    INC $BC
    INC $BC
    DEY 
    BNE loc_00EDE5

  loc_00EE25:
    PLB 
    SEP #$20
    PLY 
    PLX 
    RTS 
}

code_00EE2B {
    PHX 
    PHY 
    REP #$20
    LDA $B4
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    LDX $96
    STA $7EFF80, X
    TXA 
    XBA 
    CLC 
    ADC #$F000
    STA $7EFF40, X
    LDA $DA
    AND $0D
    XBA 
    STA $DB
    LDX $96
    LDA $7EFF40, X
    TAY 
    LDA $B4
    AND #$000F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $DB
    CLC 
    ADC #$&bank15_palette_b840
    TAX 
    LDA #$001F
    PHB 
    MVN #$7E, #$^bank15_palette_b840
    PLB 
    LDA $B6
    AND #$00F0
    LSR 
    LSR 
    LSR 
    STA $B4
    LDA $B6
    AND #$000F
    ASL 
    STA $B6
    STZ $B8
    LDX $96
    LDA $7EFF40, X
    STA $BA
    CLC 
    ADC #$0020
    STA $BC
    LDY #$0100
    PHB 
    LDA #$7E7E
    PHA 
    PLB 
    PLB 

  loc_00EE9C:
    LDA $BA
    AND #$001E
    CMP $B4
    BNE loc_00EEAA
    LDA #$0001
    STA $B8

  loc_00EEAA:
    LDA $B8
    BNE loc_00EEBF
    LDA ($BA)
    STA ($BC)
    INC $BA
    INC $BA
    INC $BC
    INC $BC
    DEY 
    BNE loc_00EE9C
    BRA loc_00EEEE

  loc_00EEBF:
    LDA $BA
    AND #$001E
    CMP $B6
    BNE loc_00EED9
    STZ $B8
    LDA $BC
    AND #$FFE1
    ORA $B4
    STA $BE
    LDA ($BA)
    STA ($BE)
    BRA loc_00EEE3

  loc_00EED9:
    LDA $BC
    INC 
    INC 
    STA $BE
    LDA ($BA)
    STA ($BE)

  loc_00EEE3:
    INC $BA
    INC $BA
    INC $BC
    INC $BC
    DEY 
    BNE loc_00EE9C

  loc_00EEEE:
    PLB 
    SEP #$20
    PLY 
    PLX 
    RTS 
}

code_00EEF4 {
    PHA 
    AND #$001F
    BEQ loc_00EEFB
    DEC 

  loc_00EEFB:
    STA $15EA
    PLA 
    PHA 
    AND #$03E0
    BEQ loc_00EF10
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 

  loc_00EF10:
    STA $15EC
    PLA 
    AND #$7C00
    BEQ loc_00EF20
    XBA 
    LSR 
    LSR 
    DEC 
    ASL 
    ASL 
    XBA 

  loc_00EF20:
    ORA $15EC
    ORA $15EA
    RTS 
}

code_00EF27 {
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDA $1D
    CMP #$08
    BCC loc_00EF36
    LDA $0E
    STA $1D

  loc_00EF36:
    REP #$20
    AND $0D
    ASL 
    TAX 
    STA $96
    SEP #$20
    LDA $FF00, X
    BEQ loc_00EF54
    LSR 
    LSR 
    LSR 
    LSR 
    ASL 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    JSR ($&binary_00EF58, X)

  loc_00EF54:
    INC $1D
    PLB 
    RTS 
}
---------------------------------------------

binary_00EF58 [
  &code_00EF78   ;00
  &module_01_EF79.code_00F2AD   ;01
  &module_01_EF79.code_00F2AA   ;02
  &module_01_EF79.code_00F2A7   ;03
  &module_01_EF79.code_00EF79   ;04
  &module_01_EF79.code_00EF79   ;05
  &module_01_EF79.binary_00F425   ;06
  &module_01_EF79.code_00F5F6   ;07
  &module_01_EF79.binary_00FA4C   ;08
  &module_01_EF79.binary_00FA4C   ;09
  &code_00EF78   ;0A
  &module_01_EF79.code_00F2E8   ;0B
  &module_01_EF79.code_00F2E5   ;0C
  &module_01_EF79.binary_00F2E2   ;0D
  &code_00EF78   ;0E
  &code_00EF78   ;0F
]
---------------------------------------------

code_00EF78 {
    RTS 
}