; Module (Phase 9, scripts/import/code-modules.mjs): party-record readers among them (code_0051A8).
---------------------------------------------

?BANK 00

?INCLUDE 'audio_service'
?INCLUDE 'bank01_entry'
?INCLUDE 'display_object_spawn'
?INCLUDE 'engine_core'
?INCLUDE 'event_scripts'
?INCLUDE 'map_screen'
?INCLUDE 'module_00_B938'
?INCLUDE 'name_tables'

!party_record0_name_lo          0000
!party_record0_character_id     000A
!party_record0_status_flags     000C
!party_record0_state_gate       0014
!region_unlock_word             109D
!script_pageSel                 1300
!INIDISP                        2100
!BGMODE                         2105
!BG1HOFS                        210D
!BG1VOFS                        210E
!BG2HOFS                        210F
!BG2VOFS                        2110
!BG3HOFS                        2111
!BG3VOFS                        2112
!VMAIN                          2115
!VMADDL                         2116
!VMDATAL                        2118
!VMDATAH                        2119
!CGADD                          2121
!CGDATA                         2122
!WOBJSEL                        2125
!CGDATAREAD                     213B
!NMITIMEN                       4200
!WRDIVL                         4204
!WRDIVB                         4206
!RDDIVL                         4214

---------------------------------------------

code_004708 {
    PHY 
    PHX 
    LDX #$0B48
    LDA $8C
    BEQ loc_004714
    LDX #$1348

  loc_004714:
    PHX 
    JSR $&code_004728
    REP #$20
    PLA 
    CLC 
    ADC #$1000
    TAX 
    SEP #$20
    JSR $&code_004728
    PLX 
    PLY 
    RTS 
}

code_004728 {
    LDA $98
    STA $7F0001, X
    LDA #$FF
    STA $7F0000, X
    REP #$20
    TXY 
    INY 
    INY 
    PHB 
    LDA #$07FD
    MVN #$7F, #$7F
    PLB 
    SEP #$20
    RTS 
}

code_004744 {
    LDA $98
    STA $96
    LDA $166C
    BNE loc_004752
    LDA $1600, Y
    BEQ loc_00479E

  loc_004752:
    LDA $160F, Y
    CMP $1606, Y
    BCC loc_00476E
    PHX 
    JSR $&engine_core.code_0023EF
    JSR $&engine_core.code_002334
    JSR $&engine_core.code_000B74
    PLX 
    LDA $160F, Y
    DEC 
    STA $160F, Y
    BRA loc_004752

  loc_00476E:
    LDA #$00
    STA $1607, Y
    STA $9A
    LDA $12E8
    BEQ loc_00478C
    LDA $1608, Y
    INC 
    AND #$3F
    STA $1608, Y
    LDA $160F, Y
    INC 
    STA $160F, Y
    BRA loc_00479E

  loc_00478C:
    LDA $1608, Y
    INC 
    INC 
    AND #$3F
    STA $1608, Y
    LDA $160F, Y
    INC 
    INC 
    STA $160F, Y

  loc_00479E:
    STZ $9A
    STZ $12E8
    RTS 
}

code_0047A4 {
    STA $1C
    STZ $1D
    LSR $1C
    PHP 
    PHX 
    LDX $1C
    LDA $region_unlock_word, X
    PLX 
    PLP 
    BCS loc_0047BA
    LSR 
    LSR 
    LSR 
    LSR 
    RTS 

  loc_0047BA:
    AND #$0F
    RTS 
}

code_0047BD {
    AND #$0F
    STA $1F
    STZ $1D
    LSR $1C
    PHX 
    PHP 
    LDX $1C
    LDA $region_unlock_word, X
    PLP 
    BCS loc_0047E0
    AND #$0F
    ASL $1F
    ASL $1F
    ASL $1F
    ASL $1F
    ORA $1F
    STA $region_unlock_word, X
    PLX 
    RTS 

  loc_0047E0:
    AND #$F0
    ORA $1F
    STA $region_unlock_word, X
    PLX 
    RTS 
}

code_0047E9 {
    LDA $1607, Y
    STA $9A
    LDA #$0A
    BRA code_0047F9
}

code_0047F2 {
    LDA $1607, Y
    STA $9A
    LDA #$08
}

code_0047F9 {
    PHA 
    LDA $167F
    BNE loc_004807
    LDA [$38]
    BEQ loc_004817
    CMP #$FF
    BEQ loc_004817

  loc_004807:
    LDA [$38]
    JSR $&engine_core.code_002443
    PLA 
    REP #$20
    INC $38
    SEP #$20
    DEC 
    BNE code_0047F9
    RTS 

  loc_004817:
    PLA 
    DEC 
    BEQ loc_00482E
    PHA 
    REP #$20
    INC $38
    SEP #$20
    LDA [$38]
    BEQ loc_00482D
    CMP #$FF
    BEQ loc_00482D
    PLA 
    BRA code_0047F9

  loc_00482D:
    PLA 

  loc_00482E:
    RTS 
}

code_00482F {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    PHY 
    JSR $&map_screen.MapScreen_Load
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_00483D {
    PHY 
    JSR $&map_screen.code_006924
    JSR $&engine_core.code_001A5E
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $NMITIMEN
    LDX #$2000
    JSR $&code_004A8C
    JSL $@engine_core.Bank00_EntryJumps
    JSR $&engine_core.code_00001E
    JSR $&map_screen.code_006E13
    LDA #$00
    STA $INIDISP
    LDA #$81
    STA $NMITIMEN
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_00486D {
    PLX 
    LDA $F2
    JSR $&code_004CDE
    REP #$20
    LDA $1C
    STA $3E
    CLC 
    ADC #$0026
    STA $1C
    SEP #$20
    JSR $&engine_core.code_00216B
    STA $51
    STZ $52
    REP #$20
    LDA $1C
    CLC 
    ADC $51
    STA $41
    SEP #$20
    STX $7A
    JSR $&code_005686
    LDX $7A
    JMP $&engine_core.code_0020D2
}

code_00489D {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    PHY 
    JSR $&engine_core.code_000012
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0048AB {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    PHY 
    JSR $&engine_core.code_000015
    PLY 
    PLX 
    STA $F7
    JMP $&engine_core.code_0020D2
}

code_0048BB {
    PLX 
    JSR $&engine_core.code_00216B
    STA $166E
    JSR $&engine_core.code_00216B
    STA $166F
    JSR $&engine_core.code_00216B
    STA $1671
    JSR $&engine_core.code_00216B
    STA $1670
    PHX 
    JSR $&engine_core.code_001DAB
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0048DC {
    STZ $166C
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0048E3 {
    LDA #$02
    STA $166C
    PLX 
    LDA #$1F
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1613, Y
    STA $1607, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    JSR $&engine_core.code_00216B
    STA $166E
    JSR $&engine_core.code_00216B
    STA $166F
    JSR $&engine_core.code_00216B
    STA $1671
    JMP $&engine_core.code_0020D2
}

code_004915 {
    PLX 
    LDA #$FF
    STA $8F
    JMP $&engine_core.code_0020D2
}

code_00491D {
    LDA $120F
    BNE code_004938
    PHY 
    JSR $&code_00495C
    JSR $&engine_core.code_0014D6
    JSR $&engine_core.code_0014F5
    JSR $&code_004A0B
    JSR $&code_005D5B
    LDA #$0F
    STA $INIDISP
    PLY 

  code_004938:
    LDX #$0000
    STX $E4
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004941 {
    LDA $120F
    BNE code_004938
    PHY 
    JSR $&code_00495C
    JSR $&engine_core.code_0014D6
    JSR $&code_004A0B
    JSR $&code_005D5B
    LDA #$0F
    STA $INIDISP
    PLY 
    JMP $&code_004938
}

code_00495C {
    JSR $&code_005D5B
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $NMITIMEN
    LDA #$00
    STA $WOBJSEL
    LDA #$FF
    STA $120F
    LDA #$09
    STA $BGMODE
    JSR $&code_004A35
    LDX #$0000
    JSR $&code_004AF7
    LDX #$2000
    JSR $&code_004A8C
    JSR $&code_0049E9
    JSR $&engine_core.code_00001E
    JSR $&code_004A5C
    LDA #$00
    STA $CGADD
    LDX #$0000

  loc_004998:
    LDA $@engine_core.binary_001456, X
    STA $CGDATA
    INX 
    CPX #$0080
    BCC loc_004998
    LDA #$00
    STA $CGADD
    LDA $@engine_core.binary_001456+64
    STA $CGDATA
    LDA $@engine_core.binary_001456+65
    STA $CGDATA
    LDA #$02
    STA $CGADD
    LDA $@engine_core.binary_001456+64
    STA $CGDATA
    LDA $@engine_core.binary_001456+65
    STA $CGDATA
    LDA #$06
    STA $CGADD
    LDA $@engine_core.binary_001456+64
    STA $CGDATA
    LDA $@engine_core.binary_001456+65
    STA $CGDATA
    LDA #$00
    STA $INIDISP
    LDA #$81
    STA $NMITIMEN
    RTS 
}

code_0049E9 {
    LDA #$80
    STA $VMAIN
    LDX #$0000
    STX $VMADDL
    REP #$20
    LDX #$0000
    LDY #$0400

  loc_0049FC:
    LDA $@bank15_tiles_cfc0, X
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_0049FC
    SEP #$20
    RTS 
}

code_004A0B {
    PHX 
    LDA $120F
    BEQ loc_004A33
    LDA $8C
    BNE loc_004A33
    PHY 
    REP #$20
    PHB 
    LDA #$0C30
    STA $7F4B50
    LDX #$4B50
    LDY #$4B52
    LDA #$07FD
    MVN #$7F, #$7F
    PLB 
    SEP #$20
    PLY 
    JSR $&engine_core.code_00319E

  loc_004A33:
    PLX 
    RTS 
}

code_004A35 {
    LDA #$00
    STA $BG1HOFS
    STA $BG1HOFS
    STA $BG1VOFS
    STA $BG1VOFS
    STA $BG2HOFS
    STA $BG2HOFS
    STA $BG2VOFS
    STA $BG2VOFS
    STA $BG3HOFS
    STA $BG3HOFS
    STA $BG3VOFS
    STA $BG3VOFS
    RTS 
}

code_004A5C {
    LDA #$80
    STA $VMAIN
    LDX #$4000
    STX $VMADDL
    LDY #$0800
    LDX #$00FF

  loc_004A6D:
    STX $VMDATAL
    DEY 
    BNE loc_004A6D
    RTS 
}

code_004A74 {
    LDA #$80
    STA $VMAIN
    LDX #$5000
    STX $VMADDL
    LDY #$1000
    LDX #$00FF

  loc_004A85:
    STX $VMDATAL
    DEY 
    BNE loc_004A85
    RTS 
}

code_004A8C {
    LDA #$80
    STA $VMAIN
    STX $VMADDL
    LDX #$0000

  loc_004A97:
    LDA $@bank15_tiles_efc0, X
    STA $VMDATAL
    LSR 
    ORA $@bank15_tiles_efc0, X
    STA $VMDATAH
    INX 
    CPX #$0800
    BCC loc_004A97
    LDX #$0000

  loc_004AAF:
    LDA $@bank15_tiles_d7c0, X
    STA $VMDATAL
    LSR 
    ORA $@bank15_tiles_d7c0, X
    STA $VMDATAH
    INX 
    CPX #$1800
    BCC loc_004AAF
    RTS 
}

code_004AC5 {
    LDA #$80
    STA $VMAIN
    STX $VMADDL
    LDX #$0400

  loc_004AD0:
    LDY #$0008

  loc_004AD3:
    LDA $@bank15_tiles_efc0, X
    STA $VMDATAL
    LSR 
    ORA $@bank15_tiles_efc0, X
    STA $VMDATAH
    INX 
    DEY 
    BNE loc_004AD3
    LDA #$08

  loc_004AE8:
    STZ $VMDATAL
    STZ $VMDATAH
    DEC 
    BNE loc_004AE8
    CPX #$0800
    BCC loc_004AD0
    RTL 
}

code_004AF7 {
    LDA #$80
    STA $VMAIN
    STX $VMADDL
    LDX #$0000

  loc_004B02:
    LDY #$0008

  loc_004B05:
    LDA $@bank15_tiles_efc0, X
    STA $VMDATAL
    STA $VMDATAH
    INX 
    DEY 
    BNE loc_004B05
    LDA #$08

  loc_004B15:
    STZ $VMDATAL
    STZ $VMDATAH
    DEC 
    BNE loc_004B15
    CPX #$0800
    BCC loc_004B02
    LDX #$0000

  loc_004B26:
    LDY #$0008

  loc_004B29:
    LDA $@bank15_tiles_d7c0, X
    STA $VMDATAL
    STA $VMDATAH
    INX 
    DEY 
    BNE loc_004B29
    LDA #$08

  loc_004B39:
    STZ $VMDATAL
    STZ $VMDATAH
    DEC 
    BNE loc_004B39
    CPX #$0800
    BCC loc_004B26
    RTS 
}

code_004B48 {
    LDA $1614, Y
    JSR $&engine_core.code_003925
    STX $DF
    JSR $&module_00_B938.code_003DBD
    LDA $1613, Y
    EOR #$80
    STA $1613, Y
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004B5F {
    PLX 
    LDA $F2
    JSR $&code_004CDE
    LDA $1C
    CLC 
    ADC #$53
    STA $1C
    LDA $1C
    STA $6C
    LDA $1D
    STA $6D
    LDA #$08
    STA $12DE
    BRA loc_004B89
}

code_004B7B {
    PLX 
    LDA #$3E
    STA $12DE
    LDA #$1D
    STA $6C
    LDA #$10
    STA $6D

  loc_004B89:
    LDA $1600, Y
    BNE loc_004B95
    PHX 
    PHY 
    JSR $&engine_core.code_002498
    PLY 
    PLX 

  loc_004B95:
    LDA $6C
    STA $161A, Y
    LDA $6D
    STA $161B, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    JSR $&code_004BB5
    JSR $&module_00_B938.code_003A7A
    JMP $&engine_core.code_0020D2
}

code_004BB5 {
    LDA #$00
    STA $3C

  code_004BB9:
    LDA $19
    CMP #$02
    BCC loc_004BC7
    CMP #$04
    BCS loc_004BC7
    LDA #$01
    BRA loc_004BC9

  loc_004BC7:
    LDA #$02

  loc_004BC9:
    STA $3D

  code_004BCB:
    LDA $3C
    STA $1C
    PHX 
    LDA $12DE
    LDX $161A, Y
    JSR $&code_004CBB
    LDA $1D
    BEQ loc_004C1E
    LDA $party_record0_name_lo, X
    INX 
    STX $69
    PLX 
    JSR $&code_004C20
    JSR $&code_004C97
    JSR $&code_0047E9
    LDA $9A
    CLC 
    ADC #$0A
    STA $1607, Y
    PHX 
    LDX $69
    STX $1C
    STZ $1E
    JSR $&code_004C46
    PLX 
    INC $3C
    LDA $3C
    CMP $12DE
    BEQ loc_004C1F
    DEC $3D
    BEQ loc_004C18
    LDA $1607, Y
    INC 
    INC 
    STA $1607, Y
    JMP $&code_004BCB

  loc_004C18:
    JSR $&code_004744
    JMP $&code_004BB9

  loc_004C1E:
    PLX 

  loc_004C1F:
    RTS 
}

code_004C20 {
    PHA 
    PHX 
    LDA $1616, Y
    JSR $&engine_core.code_003925
    LDA $1607, Y
    CLC 
    ADC $1A
    STA $7F0608, X
    LDA $1608, Y
    CLC 
    ADC $1B
    STA $7F0609, X
    LDA $1616, Y
    INC 
    STA $1616, Y
    PLX 
    PLA 
    RTS 
}

code_004C46 {
    LDA [$1C]

  code_004C48:
    REP #$20
    AND #$00FF
    CMP #$0064
    BCC loc_004C55
    LDA #$0063

  loc_004C55:
    STZ $22

  loc_004C57:
    INC $22
    SEC 
    SBC #$000A
    BCS loc_004C57
    CLC 
    ADC #$000A
    STA $12D0
    LDA $22
    DEC 
    SEP #$20
    BNE loc_004C6F
    LDA #$7F

  loc_004C6F:
    JSR $&engine_core.code_0037D2
    LDA $12D0
    JSR $&engine_core.code_0037D2
    RTS 
}

code_004C79 {
    LDA [$1C]
    STZ $22

  loc_004C7D:
    INC $22
    SEC 
    SBC #$0A
    BCS loc_004C7D
    CLC 
    ADC #$0A
    STA $12D0
    LDA $22
    DEC 
    JSR $&engine_core.code_0037D2
    LDA $12D0
    JSR $&engine_core.code_0037D2
    RTS 
}

code_004C97 {
    JSR $&code_004CA9
    REP #$20
    CLC 
    ADC #$&name_tables.item_technique_names
    STA $38
    SEP #$20
    LDA #$^name_tables.item_technique_names
    STA $3A
    RTS 
}

code_004CA9 {
    REP #$20
    AND #$00FF
    ASL 
    STA $38
    ASL 
    ASL 
    CLC 
    ADC $38
    STA $38
    SEP #$20
    RTS 
}

code_004CBB {
    STA $1D

  loc_004CBD:
    LDA $party_record0_name_lo, X
    CMP #$FF
    BEQ loc_004CCB
    LDA $1C
    BNE loc_004CC9
    RTS 

  loc_004CC9:
    DEC $1C

  loc_004CCB:
    INX 
    INX 
    DEC $1D
    BNE loc_004CBD
    RTS 
}

code_004CD2 {
    CLC 
    ADC #$60
    STA $1D
    STZ $1C
    LDA #$7F
    STA $1E
    RTS 
}

code_004CDE {
    REP #$20
    STZ $1C
    AND #$00FF
    BEQ loc_004CF4

  loc_004CE7:
    PHA 
    LDA $1C
    CLC 
    ADC #$0080
    STA $1C
    PLA 
    DEC 
    BNE loc_004CE7

  loc_004CF4:
    LDA $1C
    CLC 
    ADC #$0000
    STA $1C
    SEP #$20
    RTS 
}

code_004CFF {
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDX $1C
    STX $3E
    STX $41
    LDA $1E
    STA $40
    STA $43
    LDA $3E
    CLC 
    ADC #$72
    STA $41
    LDA [$41]
    STA $1672
    INC $41
    INC $41
    LDA [$41]
    ASL 
    CLC 
    ADC #$45
    STA $41
    JSR $&code_004EB9
    BCS loc_004D34
    JMP $&code_004DC5

  loc_004D34:
    LDA $41
    AND #$7F
    CMP #$63
    BNE loc_004D43
    LDA $41
    SEC 
    SBC #$1E
    STA $41

  loc_004D43:
    LDA [$41]
    JSR $&code_004EE2
    BCS loc_004DAC
    INC $41
    INC $41
    BRA loc_004D34

  code_004D50:
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDX $1C
    STX $3E
    STX $41
    LDA $1E
    STA $40
    STA $43
    LDA $3E
    CLC 
    ADC #$61
    STA $41
    JSR $&code_004EB9
    BCC loc_004DBF

  loc_004D71:
    LDA [$41]
    JSR $&code_004EE2
    BCS loc_004DAC
    DEC $41
    DEC $41
    BRA loc_004D71

  code_004D7E:
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDX $1C
    STX $3E
    STX $41
    LDA $1E
    STA $40
    STA $43
    LDA $3E
    CLC 
    ADC #$45
    STA $41
    JSR $&code_004EB9
    BCC code_004DC5

  loc_004D9F:
    LDA [$41]
    JSR $&code_004EE2
    BCS loc_004DAC
    INC $41
    INC $41
    BRA loc_004D9F

  loc_004DAC:
    LDX $1A
    STX $59
    JSR $&code_004EF7
    LDX $59
    STX $1A
    LDA $12F9
    BNE loc_004DBE
    BRA loc_004DAC

  loc_004DBE:
    RTS 

  loc_004DBF:
    LDA #$02
    STA $12F9
    RTS 
}

code_004DC5 {
    LDA #$03
    STA $12F9
    RTS 
}

code_004DCB {
    STZ $12F9
    LDX $1A
    STX $59
    LDA #$1F
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1607, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    LDA #$7E
    JSR $&code_004E48
    LDA #$7D
    JSR $&code_004E48
    LDA #$7C
    JSR $&code_004E48
    LDA #$7B
    JSR $&code_004E48
    LDA #$03
    STA $166E
    LDA #$30
    STA $1671
    LDA #$18
    STA $166F
    LDA #$00
    STA $1614, Y
    JSR $&module_00_B938.code_003A7A
    LDA $1614, Y
    CMP #$FC
    BCC loc_004E3B
    SEC 
    SBC #$FC
    INC 
    INC 
    STA $12F9
    JSR $&code_004FD0
    JSR $&engine_core.code_001FC1
    JSR $&code_005D5B
    LDX $59
    STX $1A
    RTS 

  loc_004E3B:
    JSR $&code_004FB6
    LDA #$01
    STA $12F9
    LDX $59
    STX $1A
    RTS 
}

code_004E48 {
    PHA 
    JSR $&code_004C20
    PLA 
    JSR $&code_004C97
    JSR $&code_0047E9
    JSR $&code_004744
    RTS 
}

code_004E57 {
    PLX 
    LDA $F2
    JSR $&code_004CDE
    STX $7A
    LDX $1C
    STX $3E
    LDA #$00
    STA $40
    LDA #$01
    STA $166C
    REP #$20
    LDA $3E
    CLC 
    ADC #$0045
    STA $41
    SEP #$20
    LDA #$00
    STA $43
    JSR $&code_004EB9
    BCC loc_004EB1

  loc_004E81:
    LDA $41
    AND #$7F
    CMP #$63
    BNE loc_004E90
    LDA $41
    SEC 
    SBC #$1E
    STA $41

  loc_004E90:
    LDA [$41]
    JSR $&code_004EE2
    BCS loc_004E9D
    INC $41
    INC $41
    BRA loc_004E81

  loc_004E9D:
    LDX $1A
    STX $59
    JSR $&code_004EF7
    LDX $59
    STX $1A
    LDA $12F9
    CMP #$01
    BEQ loc_004EB1
    BRA loc_004E9D

  loc_004EB1:
    LDX $7A
    STZ $166C
    JMP $&engine_core.code_0020D2
}

code_004EB9 {
    REP #$20
    LDA $3E
    CLC 
    ADC #$0045
    STA $4E
    SEP #$20
    LDA $43
    STA $50

  loc_004EC9:
    LDA $4E
    AND #$7F
    CMP #$63
    BNE loc_004ED3
    CLC 
    RTS 

  loc_004ED3:
    LDA [$4E]
    JSR $&code_004EE2
    BCS loc_004EE0
    INC $4E
    INC $4E
    BRA loc_004EC9

  loc_004EE0:
    SEC 
    RTS 
}

code_004EE2 {
    BMI loc_004EF5
    CMP #$FF
    BEQ loc_004EF5
    JSR $&code_00500D
    LDX $1C
    LDA $@event_scripts.event_record_table, X
    BPL loc_004EF5
    SEC 
    RTS 

  loc_004EF5:
    CLC 
    RTS 
}

code_004EF7 {
    LDA #$1F
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1607, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    JSR $&code_004C20
    LDA [$41]
    JSR $&code_004C97
    LDX $7A
    JSR $&code_0047E9
    STX $7A
    JSR $&code_00501F
    LDA #$03
    STA $166E
    LDA #$30
    STA $1671
    LDA #$18
    STA $166F
    JSR $&module_00_B938.code_003A7A
    LDA $1614, Y
    CMP #$FC
    BEQ loc_004F7D
    CMP #$FD
    BEQ loc_004F55
    CMP #$FE
    BCC loc_004FAD
    SEC 
    SBC #$FC
    INC 
    INC 
    STA $12F9
    BRA loc_004FB2

  loc_004F55:
    INC $41
    INC $41
    LDA $41
    AND #$7F
    CMP #$63
    BNE loc_004F74
    LDA $41
    SEC 
    SBC #$1E
    STA $41
    LDA $12F8
    BEQ loc_004F74
    LDA #$03
    STA $12F9
    BRA loc_004FA3

  loc_004F74:
    LDA [$41]
    JSR $&code_004EE2
    BCC loc_004F55
    BRA loc_004FA3

  loc_004F7D:
    DEC $41
    DEC $41
    LDA $41
    AND #$7F
    CMP #$43
    BNE loc_004F9C
    LDA $41
    CLC 
    ADC #$1E
    STA $41
    LDA $12F8
    BEQ loc_004F9C
    LDA #$02
    STA $12F9
    BRA loc_004FA3

  loc_004F9C:
    LDA [$41]
    JSR $&code_004EE2
    BCC loc_004F7D

  loc_004FA3:
    JSR $&code_004FD0
    JSR $&engine_core.code_001FC1
    JSR $&code_005D5B
    RTS 

  loc_004FAD:
    LDA #$01
    STA $12F9

  loc_004FB2:
    JSR $&code_004FB6
    RTS 
}

code_004FB6 {
    LDA #$00
    STA $1607, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    LDA #$FF
    STA $1610, Y
    STA $1611, Y
    LDX #$0000
    STX $1A
    RTS 
}

code_004FD0 {
    PHX 
    PHY 
    LDA #$00
    STA $1607, Y
    STA $1608, Y
    STA $160F, Y
    JSR $&engine_core.code_00259A
    LDA $96
    XBA 
    LDA #$FF
    REP #$20
    STA $22
    LDA #$0012

  loc_004FEC:
    PHA 
    PHX 
    LDA $22
    LDY #$000D

  loc_004FF3:
    PHY 
    STA $7F0B48, X
    INX 
    INX 
    PLY 
    DEY 
    BNE loc_004FF3
    PLA 
    CLC 
    ADC #$0040
    TAX 
    PLA 
    DEC 
    BNE loc_004FEC
    SEP #$20
    PLY 
    PLX 
    RTS 
}

code_00500D {
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    STA $1C
    ASL 
    CLC 
    ADC $1C
    STA $1C
    SEP #$20
    RTS 
}

code_00501F {
    REP #$20
    LDA [$41]
    AND #$00FF
    ASL 
    TAX 
    LDA $@event_scripts.event_word_table, X
    STA $1666
    AND #$00FF
    BNE loc_005037
    JMP $&code_0050AF

  loc_005037:
    INC $41
    LDA [$41]
    DEC $41
    AND #$000F
    INC 
    STA $1668
    STZ $166A
    LDA #$0001
    STA $44
    LDA [$41]
    AND #$00FF
    JSR $&code_0057D8
    STA $49
    CLC 
    ADC $1C
    STA $1664
    LDX $7A
    SEP #$20
    JSR $&code_004744
    REP #$20
    STX $7A

  loc_005067:
    LDA $1666
    AND #$000F
    CMP $1668
    BCS loc_0050AC
    LDA $44
    STA $166A
    JSR $&code_0050CD
    LDX $7A
    SEP #$20
    JSR $&code_004744
    REP #$20
    STX $7A
    LSR $1666
    LSR $1666
    LSR $1666
    LSR $1666
    LDA $49
    CLC 
    ADC #$000A
    STA $49
    LDA $1664
    CLC 
    ADC #$000C
    STA $1664
    INC $44
    LDA $44
    CMP #$0005
    BNE loc_005067

  loc_0050AC:
    SEP #$20
    RTS 
}

code_0050AF {
    SEP #$20
    LDA $9A
    CLC 
    ADC #$0A
    STA $1607, Y
    LDX $41
    INX 
    STX $1C
    LDX $7A
    LDA $43
    STA $1E
    JSR $&code_004C46
    JSR $&code_004744
    STX $7A
    RTS 
}

code_0050CD {
    LDA $49
    CLC 
    ADC #$&name_tables.item_technique_names+D20
    STA $38
    SEP #$20
    LDX $7A
    LDA #$^name_tables.item_technique_names
    STA $3A
    JSR $&code_004C20
    JSR $&code_0047E9
    STX $7A
    LDA $9A
    CLC 
    ADC #$0B
    STA $1607, Y
    REP #$20
    LDX $1664
    LDA $@event_scripts.event_block_table+4, X
    AND #$00FF
    PHY 
    CMP #$000A
    BNE loc_005106
    LDY #$0064
    LDA [$3E], Y
    BRA loc_00510D

  loc_005106:
    CLC 
    ADC #$0026
    TAY 
    LDA [$3E], Y

  loc_00510D:
    PLY 
    STZ $25
    AND #$00FF
    STA $WRDIVL
    BNE loc_00511D
    LDA #$0002
    STA $25

  loc_00511D:
    LDA $@event_scripts.event_block_table, X
    AND #$003F
    BNE loc_00512B
    LDA #$0001
    STA $25

  loc_00512B:
    SEP #$20
    STA $WRDIVB
    REP #$20
    LDA #$121F
    STA $1C
    SEP #$20
    LDA $RDDIVL
    STA $1F
    LDA $25
    BEQ loc_00514F
    DEC 
    BEQ loc_00514B
    LDA #$00
    STA $1F
    BRA loc_00514F

  loc_00514B:
    LDA #$63
    STA $1F

  loc_00514F:
    LDX $7A
    STZ $1E
    JSR $&code_004C46
    STX $7A
    REP #$20
    RTS 
}

code_00515B {
    PLX 
    STX $7A
    LDA #$01
    STA $12F8
    STA $166C
    JSR $&code_005A75
    STZ $12F8
    LDX $7A
    JMP $&engine_core.code_0020D2
}

code_005171 {
    LDA $12F9
    CMP #$04
    BEQ loc_00517D
    LDX #$037B
    BRA loc_005180

  loc_00517D:
    LDX #$027C

  loc_005180:
    PHX 
    JSR $&code_004FD0
    JSR $&code_005D5B
    JSR $&engine_core.code_001FC1
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA #$71
    STA $1C
    PLA 
    STA [$1C]
    LDA #$74
    STA $1C
    PLA 
    STA [$1C]
    LDA #$71
    STA $1C
    LDA [$1C]
    BRA loc_005221
}
---------------------------------------------

binary_0051A6 {
    BRA code_0051D4
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "The party record layout"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool"; rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD"; rs1-baserom RUNBOOK.md "Bank 1 entry points".

code_0051A8 {
    PLX 
    STX $7A
    PHD 
    PHB 
    PHX 
    PHY 
    PHP 
    JSL $@display_object_spawn.Bank02_Thunk_8040
    PLP 
    PLY 
    PLX 
    PLB 
    PLD 
    LDA #$80
    STA $16B7
    STZ $55
    STZ $56
    STZ $57
    STZ $58
    STZ $12F9
    STZ $1672
    LDA #$01
    STA $12F8
    STA $166C

  code_0051D4:
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA #$70
    STA $1C
    LDA [$1C]
    AND #$0F
    STA $FE
    LDA #$71
    STA $1C
    LDA [$1C]
    CMP #$7B
    BCC loc_00521B
    CMP #$7D
    BCC loc_0051FC
    CMP #$80
    BCC loc_005221
    JSR $&code_005474
    JMP $&code_005264

  loc_0051FC:
    PHY 
    LDY #$000A
    LDA [$1C], Y
    STA [$1C]
    INC $1C
    LDA [$1C], Y
    STA [$1C]
    INC $1C
    LDA [$1C], Y
    INC $1C
    STA [$1C]
    DEC $1C
    LDA #$00
    STA [$1C]
    PLY 
    BRA code_0051D4

  loc_00521B:
    JSR $&code_004CFF
    JMP $&code_00527F

  loc_005221:
    CMP #$7E
    BEQ loc_005229
    CMP #$7F
    BNE loc_00523B

  loc_005229:
    LDA #$7E
    STA [$1C]
    LDA #$00
    INC $1C
    STA [$1C]
    INC $1C
    STA [$1C]
    INC $1C
    STA [$1C]

  loc_00523B:
    LDA $script_pageSel
    JSR $&code_004CD2
    PHY 
    LDY #$0074
    LDA [$1C], Y
    STA $1672
    PLY 

  code_00524B:
    JSR $&code_004DCB
    LDA $12F9
    CMP #$04
    BCC loc_005258
    JMP $&code_005171

  loc_005258:
    DEC 
    BNE loc_00525E
    JMP $&code_005364

  loc_00525E:
    DEC 
    BEQ loc_005292
    JSR $&code_005515
}

code_005264 {
    LDA $12F9
    CMP #$04
    BCC loc_00526E
    JMP $&code_005171

  loc_00526E:
    DEC 
    BNE loc_005274
    JMP $&code_00532E

  loc_005274:
    DEC 
    BEQ code_00524B

  code_005277:
    LDA #$01
    STA $166C
    JSR $&code_004D7E
}

code_00527F {
    LDA $12F9
    CMP #$04
    BCC loc_005289
    JMP $&code_005171

  loc_005289:
    DEC 
    BEQ loc_0052C3
    DEC 
    BEQ loc_0052AD
    JMP $&code_00524B

  loc_005292:
    LDA #$01
    STA $166C
    JSR $&code_004D50
    LDA $12F9
    CMP #$04
    BCC loc_0052A4
    JMP $&code_005171

  loc_0052A4:
    DEC 
    BEQ loc_0052C3
    DEC 
    BEQ loc_0052AD
    JMP $&code_00524B

  loc_0052AD:
    JSR $&code_0054D8
    LDA $12F9
    CMP #$04
    BCC loc_0052BA
    JMP $&code_005171

  loc_0052BA:
    DEC 
    BEQ code_00532E
    DEC 
    BEQ code_00524B
    JMP $&code_005277

  loc_0052C3:
    LDA $1615, Y
    BEQ loc_0052CB
    JMP $&code_0053EA

  loc_0052CB:
    LDA [$41]
    STA $55
    LDA $41
    AND #$7F
    SEC 
    SBC #$45
    LSR 
    STA $58
    LDA $1614, Y
    STA $56
    BEQ loc_005321
    LDA $55
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    ASL 
    STA $1C
    ASL 
    CLC 
    ADC $1C
    STA $1F
    LDA $56
    DEC 
    JSR $&code_00500D
    REP #$20
    LDA $1C
    CLC 
    ADC $1F
    TAX 
    SEP #$20
    LDA #$64
    STA $41
    LDA $@event_scripts.event_block_table, X
    AND #$3F
    CMP [$41]
    BEQ loc_00531A
    BCC loc_00531A
    LDA #$FF
    STA $57
    JMP $&code_0053F4

  loc_00531A:
    LDA $@event_scripts.event_block_table+7, X
    JMP $&code_0053A2

  loc_005321:
    LDA $55
    JSR $&code_00500D
    LDX $1C
    LDA $@event_scripts.event_record_table+7, X
    BRA code_0053A2
}

code_00532E {
    LDA $1615, Y
    BEQ loc_005336
    JMP $&code_0053EA

  loc_005336:
    LDA $51
    STA $58
    ORA #$80
    STA $55
    LDA $1614, Y
    STA $56
    JSR $&code_005C4A
    CMP #$FF
    BNE loc_00534F
    STA $57
    JMP $&code_0053F4

  loc_00534F:
    LDA $55
    AND #$0F
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $56
    JSR $&code_00500D
    LDX $1C
    LDA $@event_scripts.spell_entry_table+7, X
    BRA code_0053A2
}

code_005364 {
    LDA $1615, Y
    BEQ loc_00536C
    JMP $&code_0053EA

  loc_00536C:
    LDA $1614, Y
    STA $58
    BEQ loc_005387
    DEC 
    BEQ loc_00538B
    DEC 
    BEQ loc_00538F
    JSR $&code_005D23
    CMP #$02
    BNE loc_005383

  loc_005380:
    JMP $&code_00524B

  loc_005383:
    LDA #$7B
    BRA loc_00539A

  loc_005387:
    LDA #$7E
    BRA loc_00539A

  loc_00538B:
    LDA #$7D
    BRA loc_00539A

  loc_00538F:
    JSR $&code_005D23
    CMP #$00
    BEQ loc_005380
    LDA #$7C
    BRA loc_00539A

  loc_00539A:
    STA $55
    STZ $56
    STZ $57
    BRA code_0053F4
}

code_0053A2 {
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$03
    CMP #$03
    BNE loc_0053AF
    LDA #$32

  loc_0053AF:
    STA $FD
    PLA 
    PHA 
    AND #$0C
    CMP #$04
    BEQ loc_0053E7
    PLA 
    AND #$03
    BIT #$02
    BNE loc_0053E8
    BIT #$01
    BNE loc_0053D1
    JSR $&code_005AE6
    LDA $1615, Y
    BEQ loc_0053E8
    JSR $&code_005416
    BRA loc_0053DC

  loc_0053D1:
    JSR $&code_0059E5
    LDA $1615, Y
    BEQ loc_0053E8
    JSR $&code_005416

  loc_0053DC:
    PHY 
    LDX #$0B48
    JSR $&code_004728
    PLY 
    JMP $&code_0051D4

  loc_0053E7:
    PLA 

  loc_0053E8:
    BRA code_0053F4
}

code_0053EA {
    STZ $55
    STZ $56
    STZ $57
    STZ $58
    BRA loc_0053F7
}

code_0053F4 {
    JSR $&code_005416

  loc_0053F7:
    STZ $12F8
    JSR $&engine_core.Bank00_Sub_9848
    JSR $&code_004708
    JSR $&engine_core.code_002334
    LDX $7A
    PHD 
    PHB 
    PHX 
    PHY 
    PHP 
    JSL $@display_object_spawn.Bank02_Thunk_8048
    PLP 
    PLY 
    PLX 
    PLB 
    PLD 
    JMP $&engine_core.code_0020D2
}

code_005416 {
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA $1C
    CLC 
    ADC #$71
    STA $1C
    LDX $1C
    LDA $55
    STA $7F0000, X
    LDA $56
    STA $7F0001, X
    LDA $57
    STA $7F0002, X
    LDA $58
    STA $7F0003, X
    LDA $55
    CMP #$7B
    BEQ loc_005473
    CMP #$7C
    BEQ loc_005473
    STA $7F000A, X
    LDA $56
    STA $7F000B, X
    LDA $58
    STA $7F000C, X
    LDA $script_pageSel
    JSR $&code_004CDE
    REP #$20
    LDA $1C
    TAX 
    SEP #$20
    LDA $55
    STA $007B, X
    LDA $56
    STA $007C, X
    LDA $58
    STA $007D, X

  loc_005473:
    RTS 
}

code_005474 {
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA $1C
    STA $41
    STA $3E
    LDA $1D
    STA $42
    STA $3F
    LDA $1E
    STA $43
    STA $40
    LDA $3E
    CLC 
    ADC #$71
    STA $41
    REP #$20
    LDA [$41]
    SEP #$20
    AND #$0F
    STA $51
    PHA 
    XBA 
    STA $1672
    PLA 
    CLC 
    ADC #$26
    CLC 
    ADC $3E
    STA $41
    JSR $&code_005628
    BCS loc_0054B6
    JMP $&code_005568

  loc_0054B6:
    LDA $51
    CMP #$0A
    BNE loc_0054C5
    LDA $41
    SEC 
    SBC #$0A
    STA $41
    STZ $51

  loc_0054C5:
    LDX $41
    JSR $&code_0057C6
    BCS loc_0054D5
    STZ $1672
    INC $51
    INC $41
    BRA loc_0054B6

  loc_0054D5:
    JMP $&code_005550
}

code_0054D8 {
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA $1C
    STA $3E
    STA $41
    LDA $1D
    STA $3F
    STA $42
    LDA $1E
    STA $40
    STA $43
    LDA $3E
    CLC 
    ADC #$2F
    STA $41
    LDA #$09
    STA $51
    JSR $&code_005628
    BCC loc_005562

  loc_005503:
    LDA $51
    LDX $41
    JSR $&code_0057C6
    BCS code_005550
    STZ $1672
    DEC $51
    DEC $41
    BRA loc_005503
}

code_005515 {
    STZ $12F9
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA $1C
    STA $41
    STA $3E
    LDA $1D
    STA $42
    STA $3F
    LDA $1E
    STA $43
    STA $40
    LDA $3E
    CLC 
    ADC #$26
    STA $41
    STZ $51
    JSR $&code_005628
    BCC code_005568

  loc_00553E:
    LDA $51
    LDX $41
    JSR $&code_0057C6
    BCS code_005550
    STZ $1672
    INC $51
    INC $41
    BRA loc_00553E
}

code_005550 {
    LDX $1A
    STX $59
    JSR $&code_005686
    LDX $59
    STX $1A
    LDA $12F9
    BNE loc_00556E
    BRA code_005550

  loc_005562:
    LDA #$02
    STA $12F9
    RTS 
}

code_005568 {
    LDA #$03
    STA $12F9
    RTS 

  loc_00556E:
    RTS 
}

code_00556F {
    STZ $16D3
    STZ $16D4
    PLX 
    JMP $&engine_core.code_0020D2
}

code_005579 {
    PLX 
    LDA #$C0
    STA $16B7
    STX $7A
    STZ $12F9
    LDA $F2
    JSR $&code_004CDE
    LDA $1C
    STA $3E
    LDA $1D
    STA $3F
    LDA #$01
    STA $166C
    REP #$20
    LDA $3E
    CLC 
    ADC #$0026
    STA $41
    SEP #$20
    LDA $41
    CLC 
    ADC $16D3
    STA $41
    LDA #$00
    STA $43
    LDA $16D3
    STA $51
    LDA $16D4
    STA $1672
    JSR $&code_005605
    BCC loc_0055EE

  loc_0055BE:
    LDA $51
    CMP #$0A
    BNE loc_0055CD
    LDA $41
    SEC 
    SBC #$0A
    STA $41
    STZ $51

  loc_0055CD:
    LDX $41
    JSR $&code_0057A3
    BCS loc_0055DA
    INC $51
    INC $41
    BRA loc_0055BE

  loc_0055DA:
    LDX $1A
    STX $59
    JSR $&code_005686
    LDX $59
    STX $1A
    LDA $12F9
    CMP #$01
    BEQ loc_0055EE
    BRA loc_0055DA

  loc_0055EE:
    LDA $1615, Y
    BNE loc_0055F8
    LDA $51
    STA $16D3

  loc_0055F8:
    LDX $7A
    STZ $166C
    LDA #$01
    STA $1600, Y
    JMP $&engine_core.code_0020D2
}

code_005605 {
    LDX $41
    STX $4E
    LDA $43
    STA $50
    LDA #$00
    STA $1F

  loc_005611:
    LDA $1F
    CMP #$0A
    BNE loc_005619
    CLC 
    RTS 

  loc_005619:
    LDX $4E
    JSR $&code_0057A3
    BCS loc_005626
    INC $4E
    INC $1F
    BRA loc_005611

  loc_005626:
    SEC 
    RTS 
}

code_005628 {
    LDA $3E
    CLC 
    ADC #$26
    STA $4E
    LDX $3F
    STX $4F
    LDA #$00
    STA $1F

  loc_005637:
    LDA $1F
    CMP #$0A
    BNE loc_005642
    STZ $1672
    CLC 
    RTS 

  loc_005642:
    LDX $4E
    JSR $&code_0057C6
    BCS loc_00564F
    INC $4E
    INC $1F
    BRA loc_005637

  loc_00564F:
    SEC 
    RTS 
}

code_005651 {
    LDA $1F
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $20
    JSR $&code_00500D
    LDX $1C
    LDA $@event_scripts.spell_entry_table, X
    BIT $16B7
    BEQ loc_005669
    SEC 
    RTS 

  loc_005669:
    CLC 
    RTS 
}

code_00566B {
    LDA #$00
    STA $1607, Y
    STA $9A
    STA $12E8
    LDA $1608, Y
    INC 
    INC 
    STA $1608, Y
    LDA $160F, Y
    INC 
    INC 
    STA $160F, Y
    RTS 
}

code_005686 {
    LDA #$1F
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1613, Y
    STA $1607, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    LDX $7A
    LDA $51
    CLC 
    ADC #$00
    INC $167F
    JSR $&engine_core.code_002443
    LDA $1607, Y
    CLC 
    ADC #$03
    STA $1607, Y
    LDA [$41]
    JSR $&code_004C48
    INC $12E9
    LDA #$FA
    JSR $&engine_core.code_002443
    PHY 
    LDY #$000A
    LDA [$41], Y
    PLY 
    JSR $&code_004C48
    JSR $&code_00566B
    JSR $&code_005D5B
    JSR $&code_0057E3
    LDA $1616, Y
    ASL 
    STA $1670
    LDA #$03
    STA $166E
    LDA #$30
    STA $1671
    LDA #$18
    STA $166F
    JSR $&module_00_B938.code_003A7A
    LDA $1614, Y
    CMP #$FC
    BEQ loc_005753
    CMP #$FD
    BEQ code_005711
    CMP #$FE
    BCS loc_005706
    JMP $&code_005797

  loc_005706:
    SEC 
    SBC #$FC
    INC 
    INC 
    STA $12F9
    JMP $&code_00579C

  code_005711:
    INC $41
    INC $51
    LDA $51
    CMP #$0A
    BNE loc_005730
    LDA $41
    SEC 
    SBC #$0A
    STA $41
    STZ $51
    LDA $12F8
    BEQ loc_005730
    LDA #$03
    STA $12F9
    BRA loc_00578D

  loc_005730:
    PHY 
    LDY #$000A
    LDA [$41], Y
    BEQ loc_00574E
    LDY #$0014
    LDA [$41], Y
    BNE loc_00574B
    PLY 
    STA $22
    STZ $20
    JSR $&code_0057B1
    BCC code_005711
    BRA loc_00578D

  loc_00574B:
    PLY 
    BRA loc_00578D

  loc_00574E:
    PLY 
    JMP $&code_005711
}

code_005752 {
    PLY 

  loc_005753:
    DEC $41
    DEC $51
    LDA $51
    CMP #$FF
    BNE loc_005774
    LDA $41
    CLC 
    ADC #$0A
    STA $41
    LDA #$09
    STA $51
    LDA $12F8
    BEQ loc_005774
    LDA #$02
    STA $12F9
    BRA loc_00578D

  loc_005774:
    PHY 
    LDY #$000A
    LDA [$41], Y
    BEQ code_005752
    LDY #$0014
    LDA [$41], Y
    BNE loc_00574B
    PLY 
    STA $22
    STZ $20
    JSR $&code_0057B1
    BCC loc_005753

  loc_00578D:
    JSR $&code_004FD0
    JSR $&code_005D5B
    JSR $&engine_core.code_001FC1
    RTS 
}

code_005797 {
    LDA #$01
    STA $12F9
}

code_00579C {
    JSR $&engine_core.code_001A5E
    JSR $&code_004FB6
    RTS 
}

code_0057A3 {
    LDA $party_record0_character_id, X
    BEQ loc_0057C2
    LDA $party_record0_state_gate, X
    BNE loc_0057C4
    STA $22
    STZ $20
}

code_0057B1 {
    LSR $22
    BCC loc_0057BA
    JSR $&code_005651
    BCS loc_0057C4

  loc_0057BA:
    INC $20
    LDA $20
    CMP #$08
    BNE code_0057B1

  loc_0057C2:
    CLC 
    RTS 

  loc_0057C4:
    SEC 
    RTS 
}

code_0057C6 {
    LDA $7F000A, X
    BEQ loc_0057C2
    LDA $7F0014, X
    BNE loc_0057C4
    STA $22
    STZ $20
    BRA code_0057B1
}

code_0057D8 {
    ASL 
    ASL 
    ASL 
    STA $1C
    ASL 
    ASL 
    CLC 
    ADC $1C
    RTS 
}

code_0057E3 {
    REP #$20
    LDA $51
    AND #$00FF
    JSR $&code_0057D8
    ASL 
    STA $49
    CLC 
    ADC $1C
    CLC 
    ADC $1C
    STA $1664
    STZ $44
    PHY 
    LDY #$0014
    LDA [$41], Y
    PLY 
    STA $53

  loc_005804:
    LSR $53
    BCC loc_005822
    LDX $1664
    LDA $@event_scripts.spell_entry_table, X
    BIT $16B7
    BEQ loc_005822
    JSR $&code_005854
    LDX $7A
    SEP #$20
    JSR $&code_00566B
    STX $7A
    BRA loc_005834

  loc_005822:
    SEP #$20
    LDA $1672
    CMP $1616, Y
    BCC loc_005834
    LDA $1672
    BEQ loc_005834
    DEC $1672

  loc_005834:
    REP #$20
    LDA $49
    CLC 
    ADC #$000A
    STA $49
    LDA $1664
    CLC 
    ADC #$000C
    STA $1664
    INC $44
    LDA $44
    CMP #$0008
    BNE loc_005804
    SEP #$20
    RTS 
}

code_005854 {
    LDA $49
    CLC 
    ADC #$20
    PEI ($85)
    SEC 
    SEP #$20
    LDX $7A
    LDA #$1C
    STA $3A
    JSR $&code_004C20
    JSR $&code_0047E9
    STX $7A
    LDA $9A
    CLC 
    ADC #$0B
    STA $1607, Y
    REP #$20
    LDX $1664
    STZ $25
    LDA [$41]
    AND #$00FF
    STA $WRDIVL
    BNE loc_00588A
    LDA #$0002
    STA $25

  loc_00588A:
    LDA $@event_scripts.spell_entry_table, X
    AND #$003F
    BNE loc_005898
    LDA #$0001
    STA $25

  loc_005898:
    SEP #$20
    STA $WRDIVB
    LDA $25
    BEQ loc_0058AC
    DEC 
    BEQ loc_0058A8
    LDA #$00
    BRA loc_0058B4

  loc_0058A8:
    LDA #$63
    BRA loc_0058B4

  loc_0058AC:
    NOP 
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $RDDIVL

  loc_0058B4:
    LDX $7A
    JSR $&code_004C48
    STX $7A
    REP #$20
    RTS 
}

code_0058BE {
    LDA $15FD
    REP #$20
    AND #$001F
    ASL 
    ASL 
    TAX 
    LDA $@engine_core.binary_000E7F+381, X
    STA $16C1
    LDA $@engine_core.binary_000E7F+383, X
    STA $16C3
    SEP #$20
    RTS 
}

code_0058DA {
    JSR $&code_005D5B
    LDA #$02
    STA $CGADD
    LDA #$00
    STA $CGDATA
    STA $CGDATA
    LDA $16C1
    STA $CGDATA
    LDA $16C2
    STA $CGDATA
    LDA #$06
    STA $CGADD
    LDA #$00
    STA $CGDATA
    STA $CGDATA
    LDA $16C3
    STA $CGDATA
    LDA $16C4
    STA $CGDATA
    RTS 
}

code_005910 {
    JSR $&code_005D5B
    LDA #$00
    STA $CGADD
    LDA $CGDATAREAD
    STA $16DA
    LDA $CGDATAREAD
    STA $16DB
    LDA #$02
    STA $CGADD
    LDA $16DA
    STA $CGDATA
    LDA $16DB
    STA $CGDATA
    LDA $@engine_core.binary_001456+6
    STA $CGDATA
    LDA $@engine_core.binary_001456+7
    STA $CGDATA
    LDA #$06
    STA $CGADD
    LDA $16DA
    STA $CGDATA
    LDA $16DB
    STA $CGDATA
    LDA $@engine_core.binary_001456+E
    STA $CGDATA
    LDA $@engine_core.binary_001456+F
    STA $CGDATA
    RTS 
}

code_005963 {
    PHY 
    LDA $1616
    LDX #$0000

  loc_00596A:
    PHA 
    LDA $7F0608, X
    STA $7F2B50, X
    INX 
    LDA $7F0608, X
    STA $7F2B50, X
    INX 
    PLA 
    DEC 
    BNE loc_00596A
    LDY #$0000
    STZ $1C

  loc_005986:
    STZ $1D

  loc_005988:
    LDX #$0000
    LDA $1616

  loc_00598E:
    PHA 
    LDA $1D
    CMP $7F2B50, X
    BNE loc_0059B9
    LDA $1C
    CMP $7F2B51, X
    BNE loc_0059B9
    PHX 
    TXA 
    LSR 
    TYX 
    STA $7F3B50, X
    LDA $1D
    STA $7F0608, X
    LDA $1C
    STA $7F0609, X
    INY 
    INY 
    PLX 
    PLA 
    BRA loc_0059BF

  loc_0059B9:
    INX 
    INX 
    PLA 
    DEC 
    BNE loc_00598E

  loc_0059BF:
    INC $1D
    LDA $1D
    CMP #$20
    BNE loc_005988
    INC $1C
    LDA $1C
    CMP #$20
    BNE loc_005986
    PLY 
    RTS 
}

code_0059D1 {
    LDA $1614
    ASL 
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $7F3B50, X
    STA $1614
    RTS 
}

code_0059E5 {
    JSR $&engine_core.code_000C97
    JSR $&engine_core.code_001A5E
    JSR $&code_004708
    JSR $&code_0058BE
    JSR $&code_0058DA
    STA $12FA
    LDA #$21
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    STZ $4B
    LDA #$7F
    STA $4D
    LDA #$60
    STA $4C
    STZ $46

  loc_005A18:
    JSR $&code_005B90
    LDA $4C
    INC 
    STA $4C
    SEC 
    SBC #$60
    CMP $1301
    BNE loc_005A18
    LDA $46
    BNE loc_005A3B
    LDA #$00
    STA $1615, Y
    LDA #$FF
    STA $1614, Y
    JSR $&code_005D34
    BRA loc_005A56

  loc_005A3B:
    LDA #$00
    JSR $&engine_core.code_003925
    STX $DF
    JSR $&engine_core.code_002334
    STZ $166C
    LDA #$09
    STA $BGMODE
    JSR $&code_005963
    JSR $&module_00_B938.code_003ADA
    JSR $&code_0059D1

  loc_005A56:
    STZ $12FA
    LDA #$01
    STA $166C
    LDA $1615, Y
    BEQ loc_005A69
    JSR $&code_004708
    JSR $&engine_core.code_002334

  loc_005A69:
    LDA #$01
    STA $BGMODE
    JSR $&code_005B72
    JSR $&code_005910
    RTS 
}

code_005A75 {
    JSR $&engine_core.code_000C97
    JSR $&engine_core.code_001A5E
    JSR $&code_004708
    LDA #$32
    STA $FD
    JSR $&code_0058BE
    JSR $&code_0058DA
    STA $12FA
    LDA #$21
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    STZ $4B
    LDA #$7F
    STA $4D
    LDA #$60
    STA $4C
    STZ $46

  loc_005AAC:
    JSR $&code_005B90
    LDA $4C
    INC 
    STA $4C
    SEC 
    SBC #$60
    CMP $1301
    BNE loc_005AAC
    LDA #$00
    JSR $&engine_core.code_003925
    STX $DF
    JSR $&engine_core.code_002334
    STZ $166C
    LDA #$09
    STA $BGMODE
    JSL $@engine_core.code_00000F
    LDA #$01
    STA $166C
    JSR $&code_004708
    JSR $&engine_core.code_002334
    LDA #$01
    STA $BGMODE
    JSR $&code_005910
    RTS 
}

code_005AE6 {
    JSR $&engine_core.code_000C97
    JSR $&engine_core.code_001A5E
    JSR $&code_004708
    STA $12FA
    JSR $&code_0058BE
    JSR $&code_0058DA
    LDA #$21
    STA $1605, Y
    STA $1606, Y
    LDA #$00
    STA $1613, Y
    JSR $&module_00_B938.code_003A7A
    LDA #$FF
    STA $161E, Y
    STZ $4B
    LDA #$7F
    STA $4D
    LDA #$7F
    STA $4C
    STZ $46

  loc_005B19:
    JSR $&code_005B90
    LDA $4C
    DEC 
    STA $4C
    CMP #$6F
    BNE loc_005B19
    LDA $46
    BNE loc_005B38
    LDA #$00
    STA $1615, Y
    LDA #$FF
    STA $1614, Y
    JSR $&code_005D34
    BRA loc_005B53

  loc_005B38:
    LDA #$00
    JSR $&engine_core.code_003925
    STX $DF
    JSR $&engine_core.code_002334
    STZ $166C
    LDA #$09
    STA $BGMODE
    JSR $&code_005963
    JSR $&module_00_B938.code_003ADA
    JSR $&code_0059D1

  loc_005B53:
    STZ $12FA
    LDA #$01
    STA $166C
    LDA $1615, Y
    BEQ loc_005B66
    JSR $&code_004708
    JSR $&engine_core.code_002334

  loc_005B66:
    LDA #$01
    STA $BGMODE
    JSR $&code_005B72
    JSR $&code_005910
    RTS 
}

code_005B72 {
    LDA $1615, Y
    BNE loc_005B8F
    LDA $1614, Y
    CMP #$FF
    BEQ loc_005B8D
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $7F2C50, X
    SEC 
    SBC #$60

  loc_005B8D:
    STA $57

  loc_005B8F:
    RTS 
}

code_005B90 {
    LDA $4B
    STA $38
    LDA $4C
    STA $39
    LDA $4D
    STA $3A
    LDX $4B
    LDA $7F0070, X
    BIT #$F0
    BNE loc_005BB0
    SEC 
    SBC $FE
    BPL loc_005BAE
    EOR #$FF
    INC 

  loc_005BAE:
    BRA loc_005BB6

  loc_005BB0:
    AND #$0F
    CLC 
    ADC $FE
    INC 

  loc_005BB6:
    CMP $FD
    BEQ loc_005BBC
    BCS loc_005BCE

  loc_005BBC:
    LDA $7F000D, X
    AND #$F8
    BNE loc_005BCE
    LDA $4C
    CMP #$70
    BCS loc_005BD1
    LDA #$14
    BRA loc_005BE9

  loc_005BCE:
    JMP $&code_005C49

  loc_005BD1:
    LDA $7F006C, X
    PHA 
    DEC 
    STA $1607, Y
    LDA $7F006F, X
    DEC 
    DEC 
    STA $1608, Y
    LDA #$FF
    JSR $&engine_core.code_002443
    PLA 

  loc_005BE9:
    STA $1607, Y
    LDA $7F006F, X
    DEC 
    DEC 
    STA $1608, Y
    JSR $&code_004C20
    JSR $&code_0047E9
    LDA #$16
    STA $1607, Y
    LDA $7F006F, X
    DEC 
    STA $1608, Y
    LDA $4C
    CMP #$70
    BCS loc_005C37
    LDA $4B
    CLC 
    ADC #$0E
    STA $1C
    LDA $4C
    STA $1D
    LDA $4D
    STA $1E
    JSR $&engine_core.code_0036D1
    LDA #$FA
    JSR $&engine_core.code_002443
    LDA $4B
    CLC 
    ADC #$10
    STA $1C
    LDA $4C
    STA $1D
    LDA $4D
    STA $1E
    JSR $&engine_core.code_0036D1

  loc_005C37:
    LDA $46
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $4C
    STA $7F2C50, X
    INC $46
}

code_005C49 {
    RTS 
}

code_005C4A {
    LDA $script_pageSel
    JSR $&code_004CD2
    LDA $55
    AND #$0F
    CLC 
    ADC $1C
    CLC 
    ADC #$26
    CLC 
    STA $41
    REP #$20
    LDA $1D
    STA $42
    LDA $55
    AND #$000F
    JSR $&code_0057D8
    ASL 
    CLC 
    ADC $1C
    CLC 
    ADC $1C
    CLC 
    ADC #$&event_scripts.spell_entry_table
    STA $1C
    SEP #$20
    LDA #$^event_scripts.spell_entry_table
    STA $1E
    LDA $56
    INC 
    STA $44
    STZ $45
    PHY 
    LDY #$0014
    LDA [$41], Y
    PLY 
    STA $53

  loc_005C8E:
    LSR $53
    BCC loc_005C9C
    LDA [$1C]
    BIT #$80
    BEQ loc_005C9C
    DEC $44
    BEQ loc_005CAC

  loc_005C9C:
    INC $45
    REP #$20
    LDA $1C
    CLC 
    ADC #$000C
    STA $1C
    SEP #$20
    BRA loc_005C8E

  loc_005CAC:
    LDA $45
    STA $56
    LDA [$1C]
    AND #$3F
    CMP [$41]
    BEQ loc_005CBD
    BCC loc_005CBD
    LDA #$FF
    RTS 

  loc_005CBD:
    LDA #$00
    RTS 
}

code_005CC0 {
    LDX #$0000

  loc_005CC3:
    STZ $party_record0_name_lo, X
    INX 
    INX 
    CPX #$1200
    BCC loc_005CC3
    LDX #$0080
    LDA #$0005

  loc_005CD3:
    PHA 
    LDA #$8000
    STA $party_record0_status_flags, X
    TXA 
    CLC 
    ADC #$0080
    TAX 
    PLA 
    DEC 
    BNE loc_005CD3
    STZ $party_record0_status_flags
    SEP #$20
    LDA #$01
    STA $119D
    REP #$20
    RTS 
}

code_005CF1 {
    PHP 
    PHA 
    LDA #$30
    STA $17
    JSL $@engine_core.code_00000C
    JSL $@engine_core.code_000009

  loc_005CFF:
    JSL $@bank01_entry.Bank01_Thunk_8008
    JSR $&code_005D5B
    JSL $@engine_core.code_00000C
    AND #$FF
    BNE loc_005D1B
    JSL $@engine_core.code_000009
    AND #$F0
    BEQ loc_005CFF
    STZ $16BE
    BRA loc_005D20

  loc_005D1B:
    AND #$80
    STA $16BE

  loc_005D20:
    PLA 
    PLP 
    RTS 
}

code_005D23 {
    PHY 
    LDA $script_pageSel
    JSR $&code_004CD2
    LDY #$0070
    LDA [$1C], Y
    PLY 
    RTS 
}
---------------------------------------------

binary_005D31 [
  #20   ;00
  #34   ;01
  #DD   ;02
]
---------------------------------------------

code_005D34 {
    LDA #$80
    STA $1701
    BRA loc_005D47
}

code_005D3B {
    LDA #$81
    STA $1701
    BRA loc_005D47
}

code_005D42 {
    LDA #$83
    STA $1701

  loc_005D47:
    LDA #$01
    STA $1700
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    RTS 
}

code_005D5B {
    JSL $@engine_core.code_000003
    RTS 
}
---------------------------------------------

binary_005D60 [
  #F6   ;00
  #F6   ;01
  #F6   ;02
  #F6   ;03
  #F6   ;04
  #F6   ;05
  #F6   ;06
  #F6   ;07
  #F6   ;08
  #F6   ;09
  #05   ;0A
  #11   ;0B
  #08   ;0C
  #11   ;0D
  #0B   ;0E
  #11   ;0F
  #05   ;10
  #14   ;11
  #08   ;12
  #14   ;13
  #0B   ;14
  #14   ;15
  #05   ;16
  #17   ;17
  #08   ;18
  #17   ;19
  #0B   ;1A
  #17   ;1B
]