; Module (Phase 9, scripts/import/code-modules.mjs): the command pool readers (rs1 RUNBOOK 5.24.9), $01:C384-$01:D2DB.
---------------------------------------------

?BANK 01

?INCLUDE 'bank01_entry'
?INCLUDE 'engine_core'
?INCLUDE 'field_map_tables'
?INCLUDE 'map_record_index'

!global_coord_x                 100B
!global_coord_y                 100C
!region_unlock_word             109D
!field_facing_speed             11A0
!VMAIN                          2115
!VMADDL                         2116
!VMDATAL                        2118
!VMDATAH                        2119

---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_00C384 {
    JSR $&code_00C38D
    JSR $&code_00C38D
    JSR $&code_00C38D
}

code_00C38D {
    LDA $7E
    CMP #$1F
    BCC loc_00C397
    LDA #$00
    STA $7E

  loc_00C397:
    REP #$20
    AND $0D
    STA $CE
    TAX 
    SEP #$20
    LDA $1165, X
    BIT #$40
    BNE loc_00C3FF
    LDA $143E, X
    AND #$0C
    BEQ loc_00C3FF
    REP #$20
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA $7EA400, X
    BEQ loc_00C3FF
    STA $98
    STX $9C
    LDX $CE
    LDA $1165, X
    AND #$0F
    BNE loc_00C3D5
    LDA #$01
    ORA $1165, X
    STA $1165, X
    AND #$0F

  loc_00C3D5:
    CMP $98
    BEQ loc_00C3DB
    BCS loc_00C402

  loc_00C3DB:
    REP #$20
    AND $0D
    CLC 
    ADC $9C
    STA $9C
    TAX 
    SEP #$20
    LDA $7EA400, X
    BEQ loc_00C402
    STA $CA
    REP #$20
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 
    ASL 
    TAX 
    SEP #$20
    JSR ($&binary_00C404, X)

  loc_00C3FF:
    INC $7E
    RTS 

  loc_00C402:
    BRA loc_00C3FF
}
---------------------------------------------

binary_00C404 [
  &code_00C425   ;00
  &code_00C46F   ;01
  &code_00C4DD   ;02
  &code_00C54D   ;03
  &code_00C5BD   ;04
  &code_00C62B   ;05
  &code_00C687   ;06
  &code_00C6E1   ;07
  &code_00C73B   ;08
  &code_00C424   ;09
  &code_00C456   ;0A
  &code_00C424   ;0B
  &code_00C424   ;0C
  &code_00C424   ;0D
  &code_00C424   ;0E
  &code_00C797   ;0F
]
---------------------------------------------

code_00C424 {
    RTS 
}

code_00C425 {
    LDA $CA
    CMP #$02
    BNE loc_00C455
    LDX $9C
    INX 
    REP #$20
    LDA $7EA400, X
    PHA 
    LDA $CE
    ASL 
    TAX 
    PLA 
    STA $1127, X
    LDX $CE
    SEP #$20
    LDA $1165, X
    AND #$0F
    INC 
    INC 
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X

  loc_00C455:
    RTS 
}

code_00C456 {
    LDX $CE
    LDA $143E, X
    BIT #$02
    BNE loc_00C465
    BIT #$01
    BNE code_00C4DD
    BRA code_00C46F

  loc_00C465:
    BIT #$01
    BNE loc_00C46C
    BRL code_00C54D

  loc_00C46C:
    BRL code_00C5BD
}

code_00C46F {
    LDA $CA
    AND #$0F
    BEQ loc_00C4C0
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00C4C0
    JSR $&code_00CAA6
    BCS loc_00C4B5
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C4B5:
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $143E, X
    RTS 

  loc_00C4C0:
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $143E, X
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C4DD {
    LDA $CA
    AND #$0F
    BEQ loc_00C52E
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00C52E
    JSR $&code_00CA8B
    BCS loc_00C521
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C521:
    LDX $CE
    LDA $143E, X
    AND #$FC
    ORA #$01
    STA $143E, X
    RTS 

  loc_00C52E:
    LDX $CE
    LDA $143E, X
    AND #$FC
    ORA #$01
    STA $143E, X
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C54D {
    LDA $CA
    AND #$0F
    BEQ loc_00C59E
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00C59E
    JSR $&code_00CAC1
    BCS loc_00C591
    LDA $1127, X
    STA $90
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C591:
    LDX $CE
    LDA $143E, X
    AND #$FC
    ORA #$02
    STA $143E, X
    RTS 

  loc_00C59E:
    LDX $CE
    LDA $143E, X
    AND #$FC
    ORA #$02
    STA $143E, X
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C5BD {
    LDA $CA
    AND #$0F
    BEQ loc_00C60E
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00C60E
    JSR $&code_00CADC
    BCS loc_00C603
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C603:
    LDX $CE
    LDA $143E, X
    ORA #$03
    STA $143E, X
    RTS 

  loc_00C60E:
    LDX $CE
    LDA $143E, X
    ORA #$03
    STA $143E, X
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C62B {
    LDA $CA
    AND #$0F
    BEQ loc_00C672
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00C672
    JSR $&code_00CAA6
    BCS loc_00C671
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C671:
    RTS 

  loc_00C672:
    LDX $CE
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C687 {
    LDA $CA
    AND #$0F
    BEQ loc_00C6CC
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00C6CC
    JSR $&code_00CA8B
    BCS loc_00C6CB
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C6CB:
    RTS 

  loc_00C6CC:
    LDX $CE
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C6E1 {
    LDA $CA
    AND #$0F
    BEQ loc_00C726
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00C726
    JSR $&code_00CAC1
    BCS loc_00C725
    LDA $1127, X
    STA $90
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C725:
    RTS 

  loc_00C726:
    LDX $CE
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}

code_00C73B {
    LDA $CA
    AND #$0F
    BEQ loc_00C782
    LDA $CE
    REP #$20
    AND $0D
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00C782
    JSR $&code_00CADC
    BCS loc_00C781
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X
    LDX $9C
    LDA $7EA400, X
    DEC 
    STA $7EA400, X

  loc_00C781:
    RTS 

  loc_00C782:
    LDX $CE
    LDA $1165, X
    AND #$0F
    INC 
    STA $98
    LDA $1165, X
    AND #$F0
    ORA $98
    STA $1165, X
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_00C797 {
    LDA $CA
    CMP #$F0
    BEQ loc_00C7AD
    CMP #$F1
    BEQ loc_00C7AF
    CMP #$F2
    BEQ loc_00C7CA
    CMP #$F3
    BEQ loc_00C7B1
    CMP #$F4
    BEQ loc_00C7C7

  loc_00C7AD:
    BRA loc_00C7E4

  loc_00C7AF:
    BRA loc_00C7CC

  loc_00C7B1:
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    BIT #$80
    BNE loc_00C7AF
    BRA loc_00C7C7

  loc_00C7C7:
    BRL loc_00C81D

  loc_00C7CA:
    BRA loc_00C7FD

  loc_00C7CC:
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    BRL code_00C850

  loc_00C7E4:
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    BRL code_00C850

  loc_00C7FD:
    JSR $&code_00C979
    BCC loc_00C81A
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    JSR $&code_00C850

  loc_00C81A:
    INC $7E
    RTS 

  loc_00C81D:
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    JSR $&code_00CAF7
    BCC loc_00C84F
    LDA #$00
    STA $1207
    LDA $0D
    STA $1208
    PHX 
    JSL $@engine_core.code_000018
    PLX 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    JSR $&code_00CAF7

  loc_00C84F:
    RTS 
}

code_00C850 {
    PHA 
    LDA $7E
    REP #$20
    AND $0D
    TAX 
    STA $CE
    SEP #$20
    PLA 
    BIT #$04
    BNE loc_00C872
    PHA 
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $C2
    PLA 
    ORA $C2
    STA $C2
    BRA loc_00C879

  loc_00C872:
    LDX $CE
    LDA $143E, X
    STA $C2

  loc_00C879:
    AND #$03
    BIT #$02
    BEQ loc_00C8FC
    BIT #$01
    BNE loc_00C8BA
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00C8FA
    STA $90
    JSR $&code_00CAC1
    BCS loc_00C8FA
    LDA $1127, X
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00C8FA
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    BRA loc_00C8F1

  loc_00C8BA:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00C8FA
    JSR $&code_00CADC
    BCS loc_00C8FA
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00C8FA
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X

  loc_00C8F1:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00C8FA:
    SEC 
    RTS 

  loc_00C8FC:
    BIT #$01
    BNE loc_00C939
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00C977
    JSR $&code_00CAA6
    BCS loc_00C977
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00C977
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    BRA loc_00C96E

  loc_00C939:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00C977
    JSR $&code_00CA8B
    BCS loc_00C977
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00C977
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X

  loc_00C96E:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00C977:
    SEC 
    RTS 
}

code_00C979 {
    LDA $7E
    REP #$20
    AND $0D
    TAX 
    STA $CE
    SEP #$20
    LDX $CE
    LDA $143E, X
    STA $C2
    AND #$03
    BIT #$02
    BEQ loc_00CA0E
    BIT #$01
    BNE loc_00C9CC
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00CA0C
    STA $90
    JSR $&code_00CAC1
    BCS loc_00CA0C
    LDA $1127, X
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CA0C
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    BRA loc_00CA03

  loc_00C9CC:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00CA0C
    JSR $&code_00CADC
    BCS loc_00CA0C
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CA0C
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X

  loc_00CA03:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CA0C:
    SEC 
    RTS 

  loc_00CA0E:
    BIT #$01
    BNE loc_00CA4B
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00CA89
    JSR $&code_00CAA6
    BCS loc_00CA89
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CA89
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    BRA loc_00CA80

  loc_00CA4B:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00CA89
    JSR $&code_00CA8B
    BCS loc_00CA89
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CA89
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X

  loc_00CA80:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CA89:
    SEC 
    RTS 
}

code_00CA8B {
    LDA $14BA, X
    CMP #$08
    BCS loc_00CAA5
    LDA $14BB, X
    CMP #$02
    BCS loc_00CAA5
    LDA $14F8, X
    CMP #$04
    BCS loc_00CAA5
    LDA $14F9, X
    CMP #$04

  loc_00CAA5:
    RTS 
}

code_00CAA6 {
    LDA $14BA, X
    CMP #$02
    BCS loc_00CAC0
    LDA $14BB, X
    CMP #$08
    BCS loc_00CAC0
    LDA $14F8, X
    CMP #$04
    BCS loc_00CAC0
    LDA $14F9, X
    CMP #$04

  loc_00CAC0:
    RTS 
}

code_00CAC1 {
    LDA $14BA, X
    CMP #$04
    BCS loc_00CADB
    LDA $14BB, X
    CMP #$04
    BCS loc_00CADB
    LDA $14F8, X
    CMP #$08
    BCS loc_00CADB
    LDA $14F9, X
    CMP #$02

  loc_00CADB:
    RTS 
}

code_00CADC {
    LDA $14BA, X
    CMP #$04
    BCS loc_00CAF6
    LDA $14BB, X
    CMP #$04
    BCS loc_00CAF6
    LDA $14F8, X
    CMP #$02
    BCS loc_00CAF6
    LDA $14F9, X
    CMP #$08

  loc_00CAF6:
    RTS 
}

code_00CAF7 {
    PHA 
    LDA $7E
    REP #$20
    AND $0D
    TAX 
    STA $CE
    SEP #$20
    PLA 
    BIT #$04
    BNE loc_00CB19
    PHA 
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $C2
    PLA 
    ORA $C2
    STA $C2
    BRA loc_00CB20

  loc_00CB19:
    LDX $CE
    LDA $143E, X
    STA $C2

  loc_00CB20:
    AND #$03
    BIT #$02
    BEQ loc_00CB66
    BIT #$01
    BNE loc_00CB68
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00CBAD
    CMP $global_coord_x
    BCC loc_00CBAD
    STA $90
    JSR $&code_00CAC1
    BCS loc_00CBAD
    LDA $1127, X
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CBAD
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    BRA loc_00CBA4

  loc_00CB66:
    BRA loc_00CBAF

  loc_00CB68:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00CBAD
    CMP $global_coord_x
    BCS loc_00CBAD
    JSR $&code_00CADC
    BCS loc_00CBAD
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CBAD
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X

  loc_00CBA4:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CBAD:
    SEC 
    RTS 

  loc_00CBAF:
    BIT #$01
    BNE loc_00CBF1
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00CC34
    CMP $global_coord_y
    BCS loc_00CC34
    JSR $&code_00CAA6
    BCS loc_00CC34
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CC34
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    BRA loc_00CC2B

  loc_00CBF1:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00CC34
    CMP $global_coord_y
    BCC loc_00CC34
    JSR $&code_00CA8B
    BCS loc_00CC34
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CC34
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X

  loc_00CC2B:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CC34:
    SEC 
    RTS 
}
---------------------------------------------

binary_00CC36 {
    PHA 
    LDA $7E
    REP #$20
    AND $0D
    TAX 
    STA $CE
    SEP #$20
    PLA 
    BIT #$04
    BNE loc_00CC58
    PHA 
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $C2
    PLA 
    ORA $C2
    STA $C2
    BRA loc_00CC5F

  loc_00CC58:
    LDX $CE
    LDA $143E, X
    STA $C2

  loc_00CC5F:
    AND #$03
    BIT #$02
    BEQ loc_00CCAA
    BIT #$01
    BNE loc_00CCAC
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00CCA8
    SEC 
    SBC $global_coord_x
    CMP #$03
    BCC loc_00CCA8
    JSR $&code_00CAC1
    BCS loc_00CCA8
    LDA $1127, X
    STA $90
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CCA8
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    BRA loc_00CCEF

  loc_00CCA8:
    BRA loc_00CCF8

  loc_00CCAA:
    BRA loc_00CCFA

  loc_00CCAC:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00CCF8
    STA $90
    LDA $global_coord_x
    SEC 
    SBC $90
    CMP #$03
    BCC loc_00CCF8
    JSR $&code_00CADC
    BCS loc_00CCF8
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CCF8
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X

  loc_00CCEF:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CCF8:
    SEC 
    RTS 

  loc_00CCFA:
    BIT #$01
    BNE loc_00CD43
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00CD89
    STA $92
    LDA $global_coord_y
    SEC 
    SBC $92
    CMP #$02
    BCC loc_00CD89
    JSR $&code_00CAA6
    BCS loc_00CD89
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CD89
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    BRA loc_00CD80

  loc_00CD43:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00CD89
    SEC 
    SBC $global_coord_y
    CMP #$02
    BCC loc_00CD89
    JSR $&code_00CA8B
    BCS loc_00CD89
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CD89
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X

  loc_00CD80:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CD89:
    SEC 
    RTS 
}

code_00CD8B {
    PHA 
    LDA $7E
    REP #$20
    AND $0D
    TAX 
    STA $CE
    SEP #$20
    PLA 
    BIT #$04
    BNE loc_00CDAD
    PHA 
    LDX $CE
    LDA $143E, X
    AND #$FC
    STA $C2
    PLA 
    ORA $C2
    STA $C2
    BRA loc_00CDB4

  loc_00CDAD:
    LDX $CE
    LDA $143E, X
    STA $C2

  loc_00CDB4:
    AND #$03
    BIT #$02
    BEQ loc_00CDFA
    BIT #$01
    BNE loc_00CDFC
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    BEQ loc_00CE41
    CMP $global_coord_x
    BCC loc_00CE41
    STA $90
    JSR $&code_00CAC1
    BCS loc_00CE41
    LDA $1127, X
    DEC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CE41
    LDA $1127, X
    DEC 
    STA $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    BRA loc_00CE38

  loc_00CDFA:
    BRA loc_00CE43

  loc_00CDFC:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1127, X
    CMP #$7F
    BCS loc_00CE41
    CMP $global_coord_x
    BCC loc_00CE41
    JSR $&code_00CADC
    BCS loc_00CE41
    LDA $1127, X
    STA $90
    INC 
    STA $AA
    LDA $1128, X
    STA $92
    STA $AC
    JSR $&bank01_entry.code_009661
    BCS loc_00CE41
    LDA $1127, X
    INC 
    STA $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X

  loc_00CE38:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CE41:
    SEC 
    RTS 

  loc_00CE43:
    BIT #$01
    BNE loc_00CE85
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    CMP #$7F
    BCS loc_00CEC8
    CMP $global_coord_y
    BCC loc_00CEC8
    JSR $&code_00CAA6
    BCS loc_00CEC8
    LDA $1128, X
    STA $92
    INC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CEC8
    LDA $1128, X
    INC 
    STA $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    BRA loc_00CEBF

  loc_00CE85:
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    LDA $1128, X
    BEQ loc_00CEC8
    CMP $global_coord_y
    BCS loc_00CEC8
    JSR $&code_00CA8B
    BCS loc_00CEC8
    LDA $1128, X
    STA $92
    DEC 
    STA $AC
    LDA $1127, X
    STA $90
    STA $AA
    JSR $&bank01_entry.code_009661
    BCS loc_00CEC8
    LDA $1128, X
    DEC 
    STA $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X

  loc_00CEBF:
    LDA $C2
    LDX $CE
    STA $143E, X
    CLC 
    RTS 

  loc_00CEC8:
    SEC 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks"; rs1-baserom RUNBOOK.md "5.32 The $09:AC00 event-battle conversation-table lead"; rs1-baserom RUNBOOK.md "Finishing banks 0 and 1".

code_00CECA {
    LDA #$00
    STA $7E

  loc_00CECE:
    REP #$20
    AND $0D
    STA $CE
    TAX 
    LDA $1165, X
    BIT #$0040
    BNE loc_00CF00
    LDA $0E
    STA $1400, X
    TXA 
    ASL 
    TAX 
    LDA $0E
    STA $14BA, X
    STA $14F8, X
    LDA $1127, X
    AND $0D
    STA $90
    LDA $1128, X
    AND $0D
    STA $92
    SEP #$20
    JSR $&bank01_entry.code_00939B

  loc_00CF00:
    SEP #$20
    INC $7E
    LDA $7E
    CMP $7C
    BCC loc_00CECE
    BEQ loc_00CECE
    RTS 
}

code_00CF0D {
    LDA $&map_record_index.bank18_pointer_table, X
    STA $EC
    INX 

  loc_00CF13:
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    CMP $0D
    BNE loc_00CF5C
}

code_00CF1B {
    LDA $80
    BIT #$80
    BEQ loc_00CF22
    RTS 

  loc_00CF22:
    PHX 
    LDA $7C

  loc_00CF25:
    BEQ loc_00CF3C
    PHA 
    DEC 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $1165, X
    AND #$B0
    STA $1165, X
    PLA 
    DEC 
    BRA loc_00CF25

  loc_00CF3C:
    LDA $7C

  loc_00CF3E:
    CMP #$1F
    BCS loc_00CF58
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $1165, X
    AND #$F0
    ORA #$40
    STA $1165, X
    PLA 
    INC 
    BRA loc_00CF3E

  loc_00CF58:
    PLX 
    LDA $7C
    RTS 

  loc_00CF5C:
    CMP #$FE
    BNE loc_00CF63
    BRL loc_00D065

  loc_00CF63:
    PHX 
    STA $BA
    LSR 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $region_unlock_word, X
    STA $B6
    LDA $BA
    BIT #$01
    BNE loc_00CF81
    LDA $B6
    LSR 
    LSR 
    LSR 
    LSR 
    BRA loc_00CF85

  loc_00CF81:
    LDA $B6
    AND #$0F

  loc_00CF85:
    STA $B6
    PLX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $B8
    AND #$0F
    CMP $B6
    BCC loc_00CFA9
    LDA $B8
    LSR 
    LSR 
    LSR 
    LSR 
    STA $B8
    LDA $B6
    CMP $B8
    BCC loc_00CFA9
    LDA $7C
    CMP #$1F
    BCS loc_00CFA9
    BRA loc_00CFAC

  loc_00CFA9:
    BRL loc_00D04A

  loc_00CFAC:
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    PHA 
    REP #$20
    LDA $7C
    AND $0D
    ASL 
    TAX 
    TAY 
    SEP #$20
    LDA $80
    BMI loc_00CFD1
    PLA 
    STA $1127, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    TYX 
    STA $1128, X
    BRA loc_00CFD5

  loc_00CFD1:
    PLA 
    PLX 
    INX 
    PHX 

  loc_00CFD5:
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    PHA 
    TYA 
    LSR 
    TAX 
    TAY 
    PLA 
    STA $143E, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    TYX 
    STA $145D, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    PHA 
    TYA 
    ASL 
    TAX 
    TAY 
    PLA 
    STA $147C, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    TYX 
    STA $147D, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    CMP #$00
    BNE loc_00D014
    BRL Bank01_Shared_D148

  loc_00D014:
    PHX 
    PHA 
    LDA $7C
    REP #$20
    AND $0D
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    PLA 
    STA $7EA400, X
    INX 
    STX $98
    PLX 
    REP #$20
    AND $0D
    TAY 
    SEP #$20

  loc_00D033:
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    LDX $98
    STA $7EA400, X
    INX 
    STX $98
    PLX 
    INX 
    DEY 
    BNE loc_00D033
    INC $7C
    BRL loc_00CF13

  loc_00D04A:
    INX 
    INX 
    INX 
    INX 
    INX 
    INX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    INX 
    REP #$20
    AND $0D
    STA $98
    TXA 
    CLC 
    ADC $98
    TAX 
    SEP #$20
    BRL loc_00CF13

  loc_00D065:
    PHX 
    LDA $BA
    LSR 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $region_unlock_word, X
    STA $B6
    LDA $BA
    BIT #$01
    BNE loc_00D083
    LDA $B6
    LSR 
    LSR 
    LSR 
    LSR 
    BRA loc_00D087

  loc_00D083:
    LDA $B6
    AND #$0F

  loc_00D087:
    STA $B6
    PLX 
    LDA $&map_record_index.bank18_pointer_table, X
    STA $B8
    AND #$0F
    CMP $B6
    BCC loc_00D0AB
    LDA $B8
    LSR 
    LSR 
    LSR 
    LSR 
    STA $B8
    LDA $B6
    CMP $B8
    BCC loc_00D0AB
    LDA $7C
    CMP #$1F
    BCS loc_00D0AB
    BRA loc_00D0AE

  loc_00D0AB:
    BRL loc_00D142

  loc_00D0AE:
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    PHA 
    LDA $7C
    REP #$20
    AND $0D
    ASL 
    TAX 
    TAY 
    SEP #$20
    LDA $80
    BMI loc_00D0D3
    PLA 
    STA $1127, X
    PLX 
    INX 
    LDA $&map_record_index.bank18_pointer_table, X
    PHX 
    TYX 
    STA $1128, X
    BRA loc_00D0D8

  loc_00D0D3:
    PLA 
    PLX 
    INX 
    PHX 
    TYX 

  loc_00D0D8:
    REP #$20
    LDA $147A, X
    STA $147C, X
    TXA 
    LSR 
    TAX 
    SEP #$20
    LDA $143D, X
    STA $143E, X
    LDA $145C, X
    STA $145D, X
    REP #$20
    TXA 
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    LDA $7EA3F0, X
    STA $7EA400, X
    LDA $7EA3F2, X
    STA $7EA402, X
    LDA $7EA3F4, X
    STA $7EA404, X
    LDA $7EA3F6, X
    STA $7EA406, X
    LDA $7EA3F8, X
    STA $7EA408, X
    LDA $7EA3FA, X
    STA $7EA40A, X
    LDA $7EA3FC, X
    STA $7EA40C, X
    LDA $7EA3FE, X
    STA $7EA40E, X
    SEP #$20
    PLX 
    INX 
    INC $7C
    BRL loc_00CF13

  loc_00D142:
    INX 
    INX 
    INX 
    BRL loc_00CF13

  Bank01_Shared_D148:
    PHX 
    LDA $7C
    REP #$20
    AND $0D
    ASL 
    ASL 
    ASL 
    ASL 
    TAX 
    SEP #$20
    LDA #$01
    STA $7EA400, X
    INX 
    LDA #$F1
    STA $7EA400, X
    PLX 
    INC $7C
    BRL loc_00CF13
}

code_00D169 {
    PHK 
    PLB 
    LDA #$80
    STA $VMAIN
    LDX #$6000
    STX $VMADDL
    LDX $0E

  loc_00D178:
    LDA $7FA000, X
    STA $VMDATAL
    INX 
    LDA $7FA000, X
    STA $VMDATAH
    INX 
    CPX #$4000
    BCC loc_00D178
    RTS 
}

code_00D18E {
    PHB 
    LDA $EC
    REP #$20
    AND $0D
    TAY 
    LDA $0E
    CPY $0E

  loc_00D19A:
    BEQ loc_00D1A3
    CLC 
    ADC #$0030
    DEY 
    BRA loc_00D19A

  loc_00D1A3:
    STA $2C
    TAX 
    LDY #$AC00

  loc_00D1A9:
    LDA $@field_map_tables.tilesets, X
    PHX 
    AND #$007F
    BIT #$0040
    BNE loc_00D1CF
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_00
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_00
    PLX 
    INX 
    INX 
    CPY #$DE00
    BCC loc_00D1A9
    SEP #$20
    PLB 
    RTS 

  loc_00D1CF:
    AND #$003F
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_40
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_40
    PLX 
    INX 
    INX 
    CPY #$DE00
    BCC loc_00D1A9
    SEP #$20
    PLB 
    RTS 
}

code_00D1EB {
    PHB 
    REP #$20
    LDY #$DE00
    LDX #$000A
    STX $A8
    LDA ($A8)
    AND $0D
    ASL 
    TAX 
    LDA $@field_map_tables.single_tile_blocks, X
    PHA 
    AND #$007F
    BIT #$0040
    BNE loc_00D220
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_00
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_00
    LDA $A8
    CLC 
    ADC #$0080
    STA $A8
    BRA loc_00D238

  loc_00D220:
    AND #$003F
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_40
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_40
    LDA $A8
    CLC 
    ADC #$0080
    STA $A8

  loc_00D238:
    PLA 
    PHA 
    AND #$0380
    ASL 
    ASL 
    STA $3A
    PLA 
    AND #$1C00
    LSR 
    STA $38
    SEP #$20
    PLB 
    RTS 
}

code_00D24C {
    PHB 
    REP #$20
    LDY #$A000
    LDA #$0035
    ASL 
    TAX 

  loc_00D257:
    PHX 
    LDA $@field_map_tables.single_tile_blocks, X
    AND #$007F
    BIT #$0040
    BNE loc_00D27D
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_00
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_00
    PLX 
    INX 
    INX 
    CPY #$A800
    BCC loc_00D257
    SEP #$20
    PLB 
    RTS 

  loc_00D27D:
    AND #$003F
    XBA 
    ASL 
    CLC 
    ADC #$&tile_block_40
    TAX 
    LDA #$01FF
    MVN #$7F, #$^tile_block_40
    PLX 
    INX 
    INX 
    CPY #$A800
    BCC loc_00D257
    SEP #$20
    PLB 
    RTS 
}

code_00D299 {
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDX #$01FF
    LDA #$00

  loc_00D2A3:
    STA $1A00, X
    DEX 
    BNE loc_00D2A3
    STA $1A00
    LDA #$00
    LDX #$001F

  loc_00D2B1:
    STA $1C00, X
    DEX 
    BNE loc_00D2B1
    STA $1C00
    PLB 
    RTS 
}
---------------------------------------------

binary_00D2BC {
    REP #$20
    LDX #$021E

  loc_00D2C1:
    STZ $1A00, X
    CPX #$0000
    BEQ loc_00D2CD
    DEX 
    DEX 
    BRA loc_00D2C1

  loc_00D2CD:
    SEP #$20
    RTS 
}

code_00D2D0 {
    LDA #$40
    TRB $field_facing_speed
    RTS 
}

code_00D2D6 {
    LDA #$40
    TSB $field_facing_speed
    RTS 
}