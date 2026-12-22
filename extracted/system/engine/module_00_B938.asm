?BANK 00

?INCLUDE 'audio_service'
?INCLUDE 'bank01_entry'
?INCLUDE 'display_objects'
?INCLUDE 'engine_core'
?INCLUDE 'module_00_C708'
?INCLUDE 'name_tables'

!party_record0_name_lo          0000
!party_record0_character_id     000A
!party_record0_sex_hand         000B
!party_record0_status_flags     000C
!party_roster_hp                000E
!party_record0_stats_mirror_lo  001E
!party_record0_levels_fire_wind 0026
!party_record0_levels_max_fire_wind 0030
!party_record0_spell_masks_fire_wind 003A
!party_placement_member_1       1687
!INIDISP                        2100
!CGADD                          2121
!CGDATA                         2122

---------------------------------------------

code_003938 {
    LDA $1614, Y
    JSR $&engine_core.code_003925
    STX $DF
    JSR $&code_003947
    PLX 
    JMP $&engine_core.code_0020D2
}

code_003947 {
    PHY 
    PHX 
    JSR $&code_003D14
    LDA $19
    CMP #$10
    BCC loc_00398A
    JSR $&code_003ADA
    LDA $1615, Y
    BNE loc_003980
    LDA $161E, Y
    BEQ loc_003980
    LDA $1614, Y
    STA $1C
    PHX 
    LDX $161A, Y
    LDA #$3E
    JSR $&module_00_C708.code_004CBB
    STX $1C
    LDA $1C
    STA $161C, Y
    LDA $1D
    STA $161D, Y
    LDA $party_record0_name_lo, X
    STA $1619, Y
    PLX 

  loc_003980:
    LDA $1613, Y
    AND #$0F
    ORA #$80
    STA $1613, Y

  loc_00398A:
    JSR $&code_003D5D
    PLX 
    PLY 
    RTS 
}

code_003990 {
    PLX 
    JSR $&engine_core.code_002334
    LDA #$00
    STA $1672
    STA $1614, Y
    INC 
    STA $1685
    JSR $&code_003A7A
    STZ $1685
    JMP $&engine_core.code_0020D2
}

code_0039A9 {
    PLX 
    JSR $&engine_core.code_002334
    LDA #$00
    STA $1672
    STA $1614, Y
    JSR $&code_003A7A
    JMP $&engine_core.code_0020D2
}

code_0039BB {
    PLX 
    LDA #$00
    STA $19
    JSR $&engine_core.code_002334
    LDA #$00
    STA $1672
    STA $1614, Y
    JSR $&code_003A7A
    JMP $&engine_core.code_0020D2
}

code_0039D1 {
    PLX 
    JSR $&engine_core.code_002334
    JSR $&code_003A7A
    JMP $&engine_core.code_0020D2
}

code_0039DB {
    PLX 
    LDA $1614, Y
    STA ($ED)
    INC $ED
    JMP $&engine_core.code_0020D2
}

code_0039E6 {
    PLX 
    DEC $ED
    LDA ($ED)
    STA $1672
    STA $1614, Y
    JMP $&engine_core.code_0020D2
}

code_0039F4 {
    PLX 
    LDA $EF
    EOR #$01
    STA $EF
    JMP $&engine_core.code_0020D2
}

code_0039FE {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $1614, Y
    STA $1600, X
    PLX 
    JMP $&engine_core.code_0020D2
}

code_003A15 {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $1600, X
    PLX 
    CMP $1616, Y
    BCC loc_003A2D
    LDA #$00

  loc_003A2D:
    STA $1614, Y
    STA $1672
    JMP $&engine_core.code_0020D2
}

code_003A36 {
    PLX 
    JSR $&engine_core.code_00216B
    STA $1614, Y
    STA $1672
    JMP $&engine_core.code_0020D2
}

code_003A43 {
    PLX 
    JSR $&engine_core.code_00216B
    STA $7EA300
    JMP $&engine_core.code_0020D2
}

code_003A4E {
    PLX 
    JSR $&engine_core.code_003773
    LDA ($1C)
    STA $1614, Y
    STA $1672
    JMP $&engine_core.code_0020D2
}

code_003A5D {
    PLX 
    JSR $&engine_core.code_003773
    LDA $1614, Y
    STA ($1C)
    JMP $&engine_core.code_0020D2
}

code_003A69 {
    PLX 
    LDA $11A2
    CLC 
    ADC #$84
    STA $1700
    JSL $@audio_service.Bank04_Thunk_8004
    JMP $&engine_core.code_0020D2
}

code_003A7A {
    PHX 
    LDA $1613, Y
    AND #$0F
    CMP #$01
    BEQ loc_003AA1
    LDA #$01
    STA $1613, Y
    LDA $1608, Y
    STA $1610, Y
    LDA #$00
    STA $161E, Y
    STA $1616, Y
    LDA #$00
    STA $1614, Y
    LDA $1682
    PLX 
    RTS 

  loc_003AA1:
    LDA $1608, Y
    STA $1611, Y
    LDA $1672
    STA $1614, Y
    PHA 
    LDA $166C
    BEQ loc_003AC2
    LDA $1611, Y
    SEC 
    SBC $1610, Y
    STA $1670
    PHX 
    JSR $&engine_core.code_001DAB
    PLX 

  loc_003AC2:
    PLA 
    JSR $&engine_core.code_003925
    STX $DF
    PLX 
    JSR $&code_003947
    STZ $1672
    LDA $1613, Y
    AND #$F0
    ORA #$02
    STA $1613, Y
    RTS 
}

code_003ADA {
    LDA $1616, Y
    BNE loc_003AE5
    LDA #$FF
    STA $1615, Y
    RTS 

  loc_003AE5:
    LDX $DF
    LDA $1613, Y
    AND #$80
    BNE code_003AF1
    JSR $&code_003DBD

  code_003AF1:
    LDA #$14
    STA $F0
    STZ $F1

  code_003AF7:
    JSR $&module_00_C708.code_005D5B

  loc_003AFA:
    LDA $02
    BNE loc_003B15
    LDA $03
    BNE loc_003B15
    DEC $F0
    BNE code_003AF7
    JSR $&code_003DBD
    LDA $F1
    EOR #$01
    STA $F1
    LDA #$0A
    STA $F0
    BRA loc_003AFA

  loc_003B15:
    JSL $@engine_core.code_000009
    ASL 
    BCC loc_003B22
    JSR $&module_00_C708.code_005D42
    JMP $&code_003E81

  loc_003B22:
    ASL 
    ASL 
    BCC loc_003B29
    JMP $&code_003B9C

  loc_003B29:
    ASL 
    BCC loc_003B2F
    JMP $&code_003B6D

  loc_003B2F:
    JSL $@engine_core.code_00000C
    BIT #$80
    BEQ loc_003B3F
    LDA $1685
    BNE loc_003B3F
    JMP $&code_003E8E

  loc_003B3F:
    LSR 
    BCS loc_003B63
    LSR 
    BCS loc_003B92
    LSR 
    BCS loc_003BC0
    LSR 
    BCS loc_003B60
    LSR 
    BCC loc_003B5D
    LDA $1684
    AND #$02
    BEQ loc_003B5D
    LDA #$FE
    STA $1615, Y
    JMP $&code_003E93

  loc_003B5D:
    JMP $&code_003AF7

  loc_003B60:
    JMP $&code_003C4E

  loc_003B63:
    LDA $166C
    CMP #$01
    BNE loc_003B77
    JMP $&code_003E6F
}

code_003B6D {
    LDA $166C
    CMP #$01
    BNE loc_003B77
    JMP $&code_003E61

  loc_003B77:
    JSR $&code_003C46
    LDA $1614, Y
    INC 
    CMP $1616, Y
    BCC loc_003B8D
    LDA #$00
    JSR $&engine_core.code_003925
    LDA #$00
    JMP $&code_003CF5

  loc_003B8D:
    INX 
    INX 
    JMP $&code_003CF5

  loc_003B92:
    LDA $166C
    CMP #$01
    BNE loc_003BA6
    JMP $&code_003E79
}

code_003B9C {
    LDA $166C
    CMP #$01
    BNE loc_003B77
    JMP $&code_003E68

  loc_003BA6:
    JSR $&code_003C46
    LDA $1614, Y
    DEC 
    BPL loc_003BBB
    LDA $1616, Y
    DEC 
    PHA 
    JSR $&engine_core.code_003925
    PLA 
    JMP $&code_003CF5

  loc_003BBB:
    DEX 
    DEX 
    JMP $&code_003CF5

  loc_003BC0:
    JSR $&code_003C46
    LDA $7F0608, X
    STA $1C
    LDA $7F0609, X
    STA $1D
    STX $25
    LDA $1614, Y
    STA $1F
    LDA $1616, Y
    STA $22

  loc_003BDB:
    LDA $1F
    JSR $&code_003CD2
    STA $1F
    LDA $7F0609, X
    CMP $1D
    BNE loc_003BF9
    DEC $22
    BNE loc_003BDB
    LDA $1614, Y
    STX $25
    JSR $&code_003CD2
    JMP $&code_003CF5

  loc_003BF9:
    STA $29
    STX $31
    LDA #$01
    STA $2E

  loc_003C01:
    LDA $1616, Y
    STA $22
    LDX $31
    LDA $1F
    STA $2B

  loc_003C0C:
    LDA $7F0608, X
    CMP $1C
    BEQ loc_003C41
    LDA $2B
    JSR $&code_003CD2
    STA $2B
    LDA $7F0609, X
    CMP $29
    BNE loc_003C27
    DEC $22
    BNE loc_003C0C

  loc_003C27:
    LDA $2E
    BIT #$01
    BNE loc_003C36
    LDA $1C
    SEC 
    SBC $2E
    STA $1C
    BRA loc_003C3D

  loc_003C36:
    LDA $1C
    CLC 
    ADC $2E
    STA $1C

  loc_003C3D:
    INC $2E
    BRA loc_003C01

  loc_003C41:
    LDA $2B
    JMP $&code_003CF5
}

code_003C46 {
    LDA $F1
    BNE loc_003C4D
    JSR $&code_003DBD

  loc_003C4D:
    RTS 
}

code_003C4E {
    JSR $&code_003C46
    LDA $7F0608, X
    STA $1C
    LDA $7F0609, X
    STA $1D
    STX $25
    LDA $1614, Y
    STA $1F
    LDA $1616, Y
    STA $22

  loc_003C69:
    LDA $1F
    JSR $&code_003CE3
    STA $1F
    LDA $7F0609, X
    CMP $1D
    BNE loc_003C86
    DEC $22
    BNE loc_003C69
    LDA $1614, Y
    STX $25
    JSR $&code_003CE3
    BRA code_003CF5

  loc_003C86:
    STA $29
    STX $31
    LDA #$01
    STA $2E

  loc_003C8E:
    LDA $1616, Y
    STA $22
    LDX $31
    LDA $1F
    STA $2B

  loc_003C99:
    LDA $7F0608, X
    CMP $1C
    BEQ loc_003CCE
    LDA $2B
    JSR $&code_003CE3
    STA $2B
    LDA $7F0609, X
    CMP $29
    BNE loc_003CB4
    DEC $22
    BNE loc_003C99

  loc_003CB4:
    LDA $2E
    BIT #$01
    BNE loc_003CC3
    LDA $1C
    SEC 
    SBC $2E
    STA $1C
    BRA loc_003CCA

  loc_003CC3:
    LDA $1C
    CLC 
    ADC $2E
    STA $1C

  loc_003CCA:
    INC $2E
    BRA loc_003C8E

  loc_003CCE:
    LDA $2B
    BRA code_003CF5
}

code_003CD2 {
    INC 
    CMP $1616, Y
    BCC loc_003CE0
    LDA #$00
    PHA 
    JSR $&engine_core.code_003925
    PLA 
    RTS 

  loc_003CE0:
    INX 
    INX 
    RTS 
}

code_003CE3 {
    DEC 
    BPL loc_003CF2
    LDA $1616, Y
    STA $5B
    DEC 
    PHA 
    JSR $&engine_core.code_003925
    PLA 
    RTS 

  loc_003CF2:
    DEX 
    DEX 
    RTS 
}

code_003CF5 {
    STA $1614, Y
    JSR $&code_003DBD
    LDA $7F0609, X
    JSR $&code_003D4F
    JSR $&code_003D5E
    JSR $&module_00_C708.code_005D3B
    LDA $F4
    BEQ loc_003D11
    PHX 
    JSR $&code_003F22
    PLX 

  loc_003D11:
    JMP $&code_003AF1
}

code_003D14 {
    LDA $19
    CMP #$34
    BEQ loc_003D40
    LDA $1608, Y
    SEC 
    SBC $160F, Y
    CLC 
    ADC #$40
    STA $1617, Y
    CLC 
    ADC $1606, Y
    STA $1618, Y
    LDA $1609, Y
    STA $12E1
    LDA $160A, Y
    STA $12E2
    LDA $1612, Y
    STA $12E3

  loc_003D40:
    PHX 
    LDX $DF
    LDA $7F0609, X
    PLX 
    JSR $&code_003D4F
    JSR $&code_003D5E
    RTS 
}

code_003D4F {
    CMP $1608, Y
    BEQ loc_003D56
    BCS loc_003D59

  loc_003D56:
    CLC 
    ADC #$40

  loc_003D59:
    STA $12CC
    RTS 
}

code_003D5D {
    RTS 
}

code_003D5E {
    PHX 
    LDA $FA
    BNE loc_003DBB

  loc_003D63:
    LDA $12CC
    CMP $1617, Y
    BCS loc_003D8F
    JSR $&engine_core.code_000BD7
    LDA $1617, Y
    DEC 
    STA $1617, Y
    LDA $1618, Y
    DEC 
    STA $1618, Y
    JSR $&engine_core.code_000BD7
    LDA $1617, Y
    DEC 
    STA $1617, Y
    LDA $1618, Y
    DEC 
    STA $1618, Y
    BRA loc_003D63

  loc_003D8F:
    LDA $12CC
    CMP $1618, Y
    BCC loc_003DBB
    JSR $&engine_core.code_000B74
    LDA $1617, Y
    INC 
    STA $1617, Y
    LDA $1618, Y
    INC 
    STA $1618, Y
    JSR $&engine_core.code_000B74
    LDA $1617, Y
    INC 
    STA $1617, Y
    LDA $1618, Y
    INC 
    STA $1618, Y
    BRA loc_003D8F

  loc_003DBB:
    PLX 
    RTS 
}

code_003DBD {
    PHX 
    LDA $7F0608, X
    STA $25
    LDA $7F0609, X
    STA $26
    JSR $&engine_core.code_0025D3
    JSR $&code_003DD2
    PLX 
    RTS 
}

code_003DD2 {
    REP #$20
    LDA $7F0B48, X
    AND #$03FF
    CMP #$0080
    BCC loc_003DE5
    CMP #$00FF
    BNE loc_003DEB

  loc_003DE5:
    SEP #$20
    JSR $&engine_core.code_002334
    RTS 

  loc_003DEB:
    SEP #$20
    INX 
    LDA $7F0B48, X
    AND #$FC
    CMP $98
    BNE loc_003E2C
    LDA $7F0B48, X
    AND #$03
    ORA #$24
    STA $7F0B48, X
    PHX 
    JSR $&engine_core.code_00257A
    LDA $7F0B48, X
    AND #$03
    BNE loc_003E22
    LDA $7F0B47, X
    CMP #$F4
    BEQ loc_003E1C
    CMP #$F5
    BNE loc_003E28

  loc_003E1C:
    LDA $7F0B48, X
    AND #$03

  loc_003E22:
    ORA #$24
    STA $7F0B48, X

  loc_003E28:
    PLX 
    INX 
    BRA code_003DD2

  loc_003E2C:
    LDA $7F0B48, X
    AND #$03
    ORA $98
    STA $7F0B48, X
    PHX 
    JSR $&engine_core.code_00257A
    LDA $7F0B48, X
    AND #$03
    BNE loc_003E56
    LDA $7F0B47, X
    CMP #$F4
    BEQ loc_003E50
    CMP #$F5
    BNE loc_003E5C

  loc_003E50:
    LDA $7F0B48, X
    AND #$03

  loc_003E56:
    ORA $98
    STA $7F0B48, X

  loc_003E5C:
    PLX 
    INX 
    JMP $&code_003DD2
}

code_003E61 {
    LDA #$FF
    STA $1614, Y
    BRA code_003E81
}

code_003E68 {
    LDA #$FE
    STA $1614, Y
    BRA code_003E81
}

code_003E6F {
    LDA #$FD
    STA $1614, Y
    JSR $&module_00_C708.code_005D3B
    BRA code_003E81
}

code_003E79 {
    LDA #$FC
    STA $1614, Y
    JSR $&module_00_C708.code_005D3B
}

code_003E81 {
    LDA $F1
    BEQ loc_003E88
    JSR $&code_003DBD

  loc_003E88:
    LDA #$00
    STA $1615, Y
    RTS 
}

code_003E8E {
    LDA #$FF
    STA $1615, Y
}

code_003E93 {
    LDA $F1
    BEQ loc_003E9A
    JSR $&code_003DBD

  loc_003E9A:
    RTS 
}

code_003E9B {
    PLX 
    LDA #$28
    STA $96
    JMP $&engine_core.code_0020D2
}

code_003EA3 {
    PLX 
    LDA $8C
    BNE loc_003EAD
    JSR $&module_00_C708.code_004744
    BRA loc_003EB3

  loc_003EAD:
    LDA #$00
    STA $1A
    STA $1B

  loc_003EB3:
    JSR $&engine_core.code_002334
    STZ $8C
    LDY #$0000
    BRA loc_003ED7
}

code_003EBD {
    PLX 
    LDA $8C
    BEQ loc_003EC7
    JSR $&module_00_C708.code_004744
    BRA loc_003ECD

  loc_003EC7:
    LDA #$00
    STA $1A
    STA $1B

  loc_003ECD:
    JSR $&engine_core.code_002334
    LDA #$01
    STA $8C
    LDY #$0020

  loc_003ED7:
    STZ $8E
    JMP $&engine_core.code_0020D2
}

code_003EDC {
    LDA $1607, Y
    STA $9A
    LDA $1608, Y
    CLC 
    ADC $1B
    ASL 
    ASL 
    ASL 
    STA $1D
    LDA $1607, Y
    CLC 
    ADC $1A
    ASL 
    ASL 
    ASL 
    STA $1C
    RTS 
}

code_003EF8 {
    LDA $7F2B62
    SEC 
    SBC $7F2B60
    SEP #$20
    PHA 
    LDA #$7F
    STA $61
    LDA #$7F
    STA $64
    PLA 
    LSR 
    REP #$20

  loc_003F10:
    PHA 
    LDA [$5F]
    STA [$62]
    INC $5F
    INC $5F
    INC $62
    INC $62
    PLA 
    DEC 
    BNE loc_003F10
    RTS 
}

code_003F22 {
    REP #$20
    LDA $7F2B60
    CLC 
    ADC #$0708
    STA $62
    LDA #$2B64
    STA $5F
    JSR $&code_003EF8

  code_003F36:
    REP #$20
    LDA $1614, Y
    AND #$00FF
    ASL 
    TAX 
    LDA $7F2B52, X
    STA $7F2B62
    LDA $7F2B50, X
    STA $7F2B60
    CLC 
    ADC #$0708
    STA $5F
    LDA #$2B64
    STA $62
    JSR $&code_003EF8
    SEP #$20
    JSR $&code_0040A4
    LDA $party_placement_member_1, X
    BIT #$80
    BNE loc_003F84
    REP #$20
    LDA $7F2B60
    TAX 

  loc_003F71:
    LDA #$E600
    STA $7F0708, X
    INX 
    INX 
    TXA 
    CMP $7F2B62
    BCC loc_003F71
    SEP #$20
    RTS 

  loc_003F84:
    REP #$20
    LDA $7F2B60
    TAX 

  loc_003F8B:
    LDA $7F070A, X
    AND #$F1FF
    ORA #$0C00
    STA $7F070A, X
    INX 
    INX 
    INX 
    INX 
    TXA 
    CMP $7F2B62
    BCC loc_003F8B
    SEP #$20
    RTS 
}

code_003FA7 {
    PLX 
    JSR $&engine_core.code_00216B
    STA $16B8
    JMP $&engine_core.code_0020D2
}

code_003FB1 {
    PHY 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    LDY #$003A
    LDX #$000A

  loc_003FBD:
    LDA ($1C), Y
    BNE loc_003FCD
    INY 
    DEX 
    BNE loc_003FBD
    JSR $&module_00_C708.code_005D34
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2

  loc_003FCD:
    PLY 
    PLX 
    JSR $&engine_core.code_0023D3
    JSR $&engine_core.code_0023D3
    JMP $&engine_core.code_0020D2
}

code_003FD8 {
    LDA $1614, Y
    REP #$20
    AND #$00FF
    TAX 
    LDA $7F2B50
    STA $E4
    SEP #$20
    LDA $party_placement_member_1, X
    ORA #$80
    STA $party_placement_member_1, X
    LDX $E4
    LDA #$36

  loc_003FF5:
    PHA 
    LDA #$00
    STA $7F0708, X
    STA $7F0928, X
    STA $001A00, X
    INX 
    LDA #$F0
    STA $001A00, X
    STA $7F0708, X
    STA $7F0928, X
    STA $7F0928, X
    INX 
    LDA #$00
    STA $001A00, X
    STA $7F0708, X
    INX 
    STA $001A00, X
    STA $7F0708, X
    STA $7F0928, X
    INX 
    PLA 
    DEC 
    BNE loc_003FF5
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004038 {
    LDX #$2B50
    STX $2E
    LDA #$7F
    STA $30
    REP #$20
    LDA $E4
    STA [$2E]
    SEP #$20
    LDA #$00
    STA $69
    LDX #$0000
    STX $1A

  loc_004052:
    PHX 
    LDA $party_placement_member_1, X
    PHA 
    REP #$20
    AND #$000F
    ASL 
    TAX 
    SEP #$20
    LDA $&module_00_C708.binary_005D60+A, X
    STA $1607, Y
    LDA $&module_00_C708.binary_005D60+B, X
    STA $1608, Y
    PLA 
    AND #$80
    BEQ loc_00407A
    LDA $&module_00_C708.binary_005D60+A, X
    CLC 
    ADC #$0E
    STA $1607, Y

  loc_00407A:
    JSR $&code_003EDC
    DEC $1C
    DEC $1D
    LDA $69
    AND #$0F
    JSR $&engine_core.code_0015BB
    REP #$20
    INC $2E
    INC $2E
    LDA $E4
    STA [$2E]
    SEP #$20
    PLX 
    INX 
    INC $69
    LDA $69
    CMP $119D
    BNE loc_004052
    LDA #$01
    STA $F3
    RTS 
}

code_0040A4 {
    LDA $1614, Y
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    RTS 
}

code_0040B0 {
    LDX #$0000

  loc_0040B3:
    LDA $party_placement_member_1, X
    AND #$0F
    STA $1000, X
    INX 
    CPX #$0006
    BNE loc_0040B3
    STZ $F4
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0040C7 {
    LDA #$01
    STA $F4
    JSR $&code_003F36
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0040D2 {
    LDA $party_placement_member_1, X
    JMP $&code_00420F
}

code_0040D8 {
    JSR $&module_00_C708.code_005D3B

  loc_0040DB:
    JSR $&module_00_C708.code_005D5B
    JSL $@engine_core.code_000009
    AND #$FF
    BNE loc_0040F0
    JSL $@engine_core.code_00000C
    AND #$FF
    BNE loc_0040F6
    BRA loc_0040DB

  loc_0040F0:
    BIT #$80
    BNE loc_00412A
    BRA code_0040D8

  loc_0040F6:
    BIT #$80
    BNE loc_004112
    LSR 
    BCC loc_004100
    JMP $&code_0041B5

  loc_004100:
    LSR 
    BCC loc_004106
    JMP $&code_0041CF

  loc_004106:
    LSR 
    BCC loc_00410C
    JMP $&code_0041FD

  loc_00410C:
    LSR 
    BCC code_0040D8
    JMP $&code_0041E9

  loc_004112:
    JSR $&code_0040A4
    LDA $1000, X
    AND #$0F
    STA $party_placement_member_1, X
    REP #$20
    LDA $7F2B50
    STA $E4
    SEP #$20
    JMP $&code_004177

  loc_00412A:
    LDX #$0000
    LDA #$00

  loc_00412F:
    STA $7F2BD0, X
    INX 
    CPX #$0009
    BNE loc_00412F
    LDX #$0000

  loc_00413C:
    LDA $party_placement_member_1, X
    BPL loc_004159
    PHX 
    REP #$20
    AND #$000F
    TAX 
    SEP #$20
    LDA $7F2BD0, X
    BNE loc_0041B1
    INC 
    STA $7F2BD0, X
    JSR $&module_00_C708.code_005D42
    PLX 

  loc_004159:
    INX 
    TXA 
    CMP $119D
    BNE loc_00413C
    LDX #$0000
    LDA #$FF
    PHA 

  loc_004166:
    PLA 
    AND $party_placement_member_1, X
    INX 
    PHA 
    TXA 
    CMP $119D
    BNE loc_004166
    PLA 
    BIT #$80
    BNE loc_004192
}

code_004177 {
    REP #$20
    LDA $7F2B50
    STA $E4
    SEP #$20
    JSR $&code_004038
    PLX 
    JSR $&engine_core.code_0023D3
    BEQ loc_0041AE
    JSR $&engine_core.code_0023D3
    BEQ loc_0041AE
    JMP $&engine_core.code_0020D2

  loc_004192:
    REP #$20
    LDA $7F2B60
    CLC 
    ADC #$0708
    STA $62
    LDA #$2B64
    STA $5F
    JSR $&code_003EF8
    STZ $F4
    SEP #$20
    PLX 
    JMP $&engine_core.code_0020D2

  loc_0041AE:
    JMP $&engine_core.code_0020D7

  loc_0041B1:
    PLX 
    JMP $&code_0040D8
}

code_0041B5 {
    JSR $&code_0040A4
    LDA $party_placement_member_1, X
    AND #$0F
    INC 
    CMP #$03
    BEQ loc_0041CA
    CMP #$06
    BEQ loc_0041CA
    CMP #$09
    BNE code_00420F

  loc_0041CA:
    SEC 
    SBC #$03
    BRA code_00420F
}

code_0041CF {
    JSR $&code_0040A4
    LDA $party_placement_member_1, X
    AND #$0F
    DEC 
    CMP #$FF
    BEQ loc_0041E4
    CMP #$02
    BEQ loc_0041E4
    CMP #$05
    BNE code_00420F

  loc_0041E4:
    CLC 
    ADC #$03
    BRA code_00420F
}

code_0041E9 {
    JSR $&code_0040A4
    LDA $party_placement_member_1, X
    AND #$0F
    SEC 
    SBC #$03
    CMP #$09
    BCC code_00420F
    CLC 
    ADC #$09
    BRA code_00420F
}

code_0041FD {
    JSR $&code_0040A4
    LDA $party_placement_member_1, X
    AND #$0F
    CLC 
    ADC #$03
    CMP #$09
    BCC code_00420F
    SEC 
    SBC #$09
}

code_00420F {
    ORA #$80
    STA $party_placement_member_1, X
    REP #$20
    LDA $7F2B50
    STA $E4
    SEP #$20
    JSR $&code_004038
    JSR $&code_003F36
    JMP $&code_0040D8
}

code_004227 {
    LDA #$01
    STA $F4
    JSR $&code_004235
    JSR $&code_004038
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004235 {
    LDX #$0000

  loc_004238:
    LDA $1000, X
    STA $party_placement_member_1, X
    INX 
    CPX #$0006
    BNE loc_004238
    RTS 
}

code_004245 {
    PLX 
    JSR $&engine_core.code_00216B
    STA $1C
    JSR $&engine_core.code_00216B
    STA $1D

  loc_004250:
    JSR $&module_00_C708.code_005D5B
    LDA #$00
    STA $CGADD
    LDA $1C
    STA $CGDATA
    LDA $1D
    STA $CGDATA
    LDA #$02
    STA $CGADD
    LDA $1C
    STA $CGDATA
    LDA $1D
    STA $CGDATA
    LDA #$06
    STA $CGADD
    LDA $1C
    STA $CGDATA
    LDA $1D
    STA $CGDATA
    JMP $&engine_core.code_0020D2
}

code_004283 {
    PLX 
    LDA $@engine_core.binary_001456+64
    STA $1C
    LDA $@engine_core.binary_001456+65
    STA $1D
    BRA loc_004250
}

code_004292 {
    PLX 
    STZ $120F
    JMP $&engine_core.code_0020D2
}

code_004299 {
    LDX #$0000

  loc_00429C:
    LDA #$7E
    STA $0071, X
    STZ $0072, X
    STZ $0073, X
    STZ $0074, X
    REP #$20
    TXA 
    CLC 
    ADC #$0080
    TAX 
    SEP #$20
    CPX #$0300
    BCC loc_00429C
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0042BD {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    PHY 
    PHA 
    JSR $&module_00_C708.code_004CDE
    LDX $1C
    BRA loc_0042F6
}

code_0042CB {
    PLX 
    JSR $&engine_core.code_00216B
    STA $1C
    PHX 
    PHY 
    LDX #$0000
    LDA #$00

  loc_0042D8:
    PHA 
    LDA $party_record0_character_id, X
    CMP $1C
    BEQ loc_0042F6
    REP #$20
    TXA 
    CLC 
    ADC #$0080
    TAX 
    SEP #$20
    PLA 
    INC 
    CMP $119D
    BNE loc_0042D8
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2

  loc_0042F6:
    PLA 
    PHA 
    PHX 
    CMP #$05
    BCS loc_004311
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20

  loc_004305:
    LDA $1001, X
    STA $1000, X
    INX 
    CPX #$0005
    BCC loc_004305

  loc_004311:
    STZ $1005
    PLX 
    STX $1C
    PHX 
    LDA $party_record0_character_id, X
    CMP #$17
    BCS loc_004335
    JSR $&module_00_C708.code_004CDE
    REP #$20
    LDA $1C
    CLC 
    ADC #$0300
    TAY 
    LDA #$007F
    PHB 
    MVN #$00, #$00
    PLB 
    SEP #$20

  loc_004335:
    PLX 
    PLA 
    CMP #$05
    BEQ loc_004354
    TXY 
    REP #$20
    TXA 
    CLC 
    ADC #$0080
    TAX 
    EOR #$FFFF
    INC 
    CLC 
    ADC #$0300
    DEC 
    PHB 
    MVN #$00, #$00
    PLB 
    SEP #$20

  loc_004354:
    LDA #$00
    STA $0280
    REP #$20
    PHB 
    LDX #$0280
    LDY #$0281
    LDA #$007E
    MVN #$00, #$00
    PLB 
    SEP #$20
    LDA #$80
    STA $028D
    DEC $119D
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004378 {
    PLX 
    JSR $&engine_core.code_00216B
    PHX 
    PHY 
    PHA 
    LDA $119D
    JSR $&module_00_C708.code_004CDE
    LDY $1C
    PLA 
    CMP #$17
    BCC loc_004394
    SEC 
    SBC #$17
    JSR $&code_004412
    BRA loc_0043AA

  loc_004394:
    JSR $&module_00_C708.code_004CDE
    REP #$20
    LDA $1C
    CLC 
    ADC #$0300
    TAX 
    LDA #$007F
    PHB 
    MVN #$00, #$00
    PLB 
    SEP #$20

  loc_0043AA:
    LDA #$09
    STA $1C
    LDY #$&binary_0043E9

  loc_0043B1:
    LDA $119D
    STA $1D
    LDX #$0000

  loc_0043B9:
    LDA $party_record0_name_lo, Y
    CMP $1000, X
    BEQ loc_0043C8
    INX 
    DEC $1D
    BNE loc_0043B9
    BRA loc_0043D0

  loc_0043C8:
    INY 
    DEC $1C
    BNE loc_0043B1
    LDY #$&binary_0043E9

  loc_0043D0:
    LDA $119D
    REP #$20
    AND #$000F
    TAX 
    SEP #$20
    LDA $party_record0_name_lo, Y
    STA $1000, X
    INC $119D
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}
---------------------------------------------

binary_0043E9 [
  #00   ;00
  #03   ;01
  #06   ;02
  #01   ;03
  #04   ;04
  #07   ;05
  #02   ;06
  #05   ;07
  #08   ;08
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks"; rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

code_0043F2 {
    PHY 
    LDY #$0300
    LDA #$00

  loc_0043F8:
    PHA 
    PHY 
    JSR $&code_004412
    REP #$20
    PLA 
    CLC 
    ADC #$0080
    TAY 
    SEP #$20
    PLA 
    INC 
    CMP #$17
    BCC loc_0043F8
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004412 {
    STA $1C
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    STA $1F
    TAX 
    SEP #$20
    PHY 
    LDA #$08

  loc_004424:
    PHA 
    LDA $@name_tables.template_names, X
    STA $party_record0_name_lo, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_004424
    LDA #$00
    STA $party_record0_name_lo, Y
    INY 
    STA $party_record0_name_lo, Y
    INY 
    LDA $1C
    STA $party_record0_name_lo, Y
    INY 
    PLY 
    REP #$20
    LDA $1F
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $@display_objects.character_table+1, X
    STA $party_roster_hp, Y
    STA $0010, Y
    LDA #$0000
    STA $party_record0_status_flags, Y
    SEP #$20
    LDA $@display_objects.character_table, X
    STA $party_record0_sex_hand, Y
    PHY 
    PHX 
    LDA #$0C

  loc_004468:
    PHA 
    LDA $@display_objects.character_table+3, X
    STA $0012, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_004468
    PLX 
    PLY 
    PHY 
    PHX 
    LDA #$08

  loc_00447C:
    PHA 
    LDA $@display_objects.character_table+7, X
    STA $party_record0_stats_mirror_lo, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_00447C
    PLX 
    PLY 
    PHY 
    PHX 
    LDA #$0A

  loc_004490:
    PHA 
    LDA $@display_objects.character_table+F, X
    STA $party_record0_levels_fire_wind, Y
    STA $party_record0_levels_max_fire_wind, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_004490
    PLX 
    PLY 
    PHY 
    PHX 
    LDA #$0A

  loc_0044A7:
    PHA 
    LDA $@display_objects.character_table+19, X
    STA $party_record0_spell_masks_fire_wind, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_0044A7
    PLX 
    PLY 
    PHY 
    PHX 
    LDA #$15

  loc_0044BB:
    PHA 
    LDA $@display_objects.character_table+23, X
    STA $0044, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_0044BB
    PLX 
    PLY 
    PHY 
    PHX 
    LDA #$05

  loc_0044CF:
    PHA 
    LDA #$FF
    STA $0059, Y
    LDA #$00
    STA $005A, Y
    INX 
    INX 
    INY 
    INY 
    PLA 
    DEC 
    BNE loc_0044CF
    PLX 
    PLY 
    LDA $@display_objects.character_table+38, X
    STA $0063, Y
    PHY 
    PHX 
    LDA #$08

  loc_0044EF:
    PHA 
    LDA $@display_objects.character_table+38, X
    STA $0064, Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_0044EF
    PLX 
    PLY 
    RTS 
}

code_004500 {
    PLX 
    LDA #$01
    XBA 
    LDA $70000B
    AND #$40
    STA $16DC
    LDA $700008
    PHX 
    PHY 
    JSR $&engine_core.code_00153D
    PLY 
    PLX 
    LDA #$01
    XBA 
    LDA $700A0B
    AND #$40
    STA $16DC
    LDA $700A08
    PHX 
    PHY 
    JSR $&engine_core.code_00153D
    PLY 
    PLX 
    LDA #$01
    XBA 
    LDA $70140B
    AND #$40
    STA $16DC
    LDA $701408
    PHX 
    PHY 
    JSR $&engine_core.code_00153D
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004549 {
    PLX 
    JSR $&engine_core.code_00216B
    PHA 
    JSR $&engine_core.code_00216B
    XBA 
    PLA 
    STZ $16DC
    PHX 
    PHY 
    JSR $&engine_core.code_00153D
    PLY 
    PLX 
    JSR $&code_003EDC
    LDA $16B1
    DEC 
    BRA loc_00457F
}

code_004566 {
    PLX 
    JSR $&code_003EDC
    JSR $&engine_core.code_00216B
    ASL 
    ASL 
    ASL 
    ASL 
    AND #$F0
    CLC 
    ORA $F2
    BRA loc_00457F
}

code_004578 {
    PLX 
    JSR $&code_003EDC
    JSR $&engine_core.code_00216B

  loc_00457F:
    AND #$0F
    JSR $&engine_core.code_0015BB
    LDA #$01
    STA $F3
    JMP $&engine_core.code_0020D2
}

code_00458B {
    PLX 
    JSR $&engine_core.code_00216B
    PHA 
    AND #$0F
    STA $1294
    PLA 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $1293
    JMP $&engine_core.code_0020D2
}

code_0045A0 {
    LDA #$01
    STA $12E9
    PLX 
    JSR $&engine_core.code_00216B
    JSR $&engine_core.code_002443
    JMP $&engine_core.code_0020D2
}

code_0045AF {
    PLX 
    LDA #$01
    STA $12E8
    JSR $&module_00_C708.code_004744
    JSR $&engine_core.code_002334
    JMP $&engine_core.code_0020D2
}

code_0045BE {
    PLX 
    PHX 
    PHY 
    JSR $&engine_core.code_002334
    JSL $@engine_core.code_00000C
    LDA #$3C
    STA $17

  loc_0045CC:
    JSL $@bank01_entry.Bank01_Thunk_8008
    JSR $&module_00_C708.code_005D5B
    JSL $@engine_core.code_00000C
    BIT #$10
    BEQ loc_0045CC
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0045E0 {
    PLX 
    PHX 
    PHY 
    JSR $&engine_core.code_002334
    LDA $1122
    REP #$20
    AND #$000F
    INC 
    CMP #$0001
    BEQ loc_0045F8
    ASL 
    ASL 
    ASL 
    ASL 

  loc_0045F8:
    TAX 
    SEP #$20
    LDA $1600, Y
    CMP #$01
    BNE loc_004607
    LDA #$FF
    STA $1600, Y

  loc_004607:
    JSR $&module_00_C708.code_005D5B
    JSL $@engine_core.code_00000C
    AND #$FF
    BNE loc_00461D
    JSL $@engine_core.code_000009
    AND #$F0
    BNE loc_00461D
    DEX 
    BNE loc_004607

  loc_00461D:
    PLY 
    PLX 
    LDA $1600, Y
    CMP #$FF
    BNE loc_004663
    LDA #$01
    STA $1600, Y
    PHX 
    PHY 
    JSR $&engine_core.code_001A40
    PLY 
    PLX 
    BRA loc_004663
}

code_004634 {
    PLX 
    PHX 
    PHY 
    JSR $&engine_core.code_002334
    LDA $120F
    BNE loc_00464B
    LDA $1600, Y
    CMP #$01
    BNE loc_00464B
    LDA #$FF
    STA $1600, Y

  loc_00464B:
    JSR $&module_00_C708.code_005CF1
    PLY 
    PLX 
    LDA $1600, Y
    CMP #$FF
    BNE loc_004663
    LDA #$01
    STA $1600, Y
    PHX 
    PHY 
    JSR $&engine_core.code_001A40
    PLY 
    PLX 

  loc_004663:
    JMP $&engine_core.code_0020D2
}

code_004666 {
    PLX 
    JSR $&module_00_C708.code_004744
    JSR $&engine_core.code_002334
    LDA #$01
    STA $8E
    JSR $&engine_core.code_00216B
    STA $82
    LDA $8C
    PHX 
    JSR $&engine_core.code_00186D
    PLX 
    JMP $&engine_core.code_0020D2
}

code_004680 {
    PLX 
    JSR $&engine_core.code_00216B
    ASL 
    STA $16BC
    JMP $&engine_core.code_0020D2
}

code_00468B {
    PLX 
    STZ $16BC
    JMP $&engine_core.code_0020D2
}

code_004692 {
    PLX 
    BRA loc_004699
}

code_004695 {
    PLX 
    JSR $&engine_core.code_002334

  loc_004699:
    JSR $&engine_core.code_00216B
    PHX 
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    SEP #$20

  loc_0046A6:
    JSR $&module_00_C708.code_005D5B
    DEX 
    BNE loc_0046A6
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0046B0 {
    LDA #$00
    STA $INIDISP
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0046B9 {
    PHY 
    LDX #$0000
    STX $E4
    JSR $&engine_core.code_00001E
    JSR $&engine_core.code_0014D6
    JSR $&engine_core.code_0014F5
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0046CD {
    PHY 
    LDX #$0000
    STX $E4
    JSR $&engine_core.code_00001E
    PLY 
    PLX 
    JMP $&engine_core.code_0020D2
}

code_0046DB {
    LDA $120F
    BEQ loc_0046F0
    JSR $&engine_core.code_000C97
    LDA $1600
    ORA $1620
    BNE loc_0046F0
    LDX #$0000
    STX $E4

  loc_0046F0:
    PLX 
    PHX 
    LDA $128C
    JSR $&engine_core.code_00186D
    PLX 
    JSR $&engine_core.code_001FC1
    JSR $&module_00_C708.code_004708
    JSR $&module_00_C708.code_004A0B
    JSR $&engine_core.code_002334
    JMP $&engine_core.code_0020D2
}