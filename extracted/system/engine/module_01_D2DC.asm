; Module (Phase 9, scripts/import/code-modules.mjs): reads the field-map word (rs1 RUNBOOK 5.26).
---------------------------------------------

?BANK 01

!field_facing_speed             11A0

---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_00D2DC {
    LDX #$01F0
    STX $D6
    JSR $&code_00D39D
    LDX #$0050
    STX $D6
    JSR $&code_00D39D
    LDA $field_facing_speed
    BIT #$40
    BNE loc_00D2F8
    LDA $10FC
    BEQ loc_00D2F9

  loc_00D2F8:
    RTS 

  loc_00D2F9:
    REP #$20
    LDA #$01F0
    STA $36
    JSR $&code_00D7AA
    SEP #$20
    LDA $field_facing_speed
    BIT #$20
    BEQ loc_00D312
    BIT #$10
    BEQ loc_00D339
    BRA loc_00D32E

  loc_00D312:
    BIT #$10
    BEQ loc_00D323
    BRA loc_00D318

  loc_00D318:
    JSR $&code_00D34D
    BCC loc_00D320
    BRL loc_00D5B2

  loc_00D320:
    BRL loc_00D62D

  loc_00D323:
    JSR $&code_00D34D
    BCC loc_00D32B
    BRL loc_00D6AE

  loc_00D32B:
    BRL loc_00D729

  loc_00D32E:
    JSR $&code_00D34D
    BCC loc_00D336
    BRL loc_00D537

  loc_00D336:
    BRL loc_00D4BC

  loc_00D339:
    JSR $&code_00D34D
    BCC loc_00D341
    BRL loc_00D435

  loc_00D341:
    BRA loc_00D3AE
}
---------------------------------------------

binary_00D343 [
  #08   ;00
  #08   ;01
  #04   ;02
  #04   ;03
  #04   ;04
  #04   ;05
  #04   ;06
  #04   ;07
  #04   ;08
  #04   ;09
]
---------------------------------------------

code_00D34D {
    PHB 
    REP #$20
    LDA $07
    AND $0D
    TAX 
    SEP #$20
    LDA $@binary_00D343, X
    PHA 
    AND $10
    STA $C8
    PLA 
    AND $12
    EOR $C8
    BNE loc_00D36A
    PLB 
    SEC 
    RTS 

  loc_00D36A:
    PLB 
    CLC 
    RTS 
}
---------------------------------------------

binary_00D36D {
    PHB 
    REP #$20
    LDA $07
    AND $0D
    TAX 
    SEP #$20
    LDA $@binary_00D343, X
    AND $12
    BNE loc_00D382
    PLB 
    SEC 
    RTS 

  loc_00D382:
    PLB 
    CLC 
    RTS 
}

code_00D385 {
    PHB 
    REP #$20
    LDA $07
    AND $0D
    TAX 
    SEP #$20
    LDA $@binary_00D343, X
    AND $10
    BNE loc_00D39A
    PLB 
    SEC 
    RTS 

  loc_00D39A:
    PLB 
    CLC 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word"; rs1-baserom RUNBOOK.md "Finishing banks 0 and 1"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_00D39D {
    LDA #$F0
    LDX $D6
    STA $1A01, X
    STA $1A05, X
    STA $1A09, X
    STA $1A0D, X
    RTS 

  loc_00D3AE:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6E
    STA $1A01, X
    REP #$20
    LDA #$0009
    CLC 
    ADC $36
    ORA #$4000
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6E
    STA $1A05, X
    REP #$20
    LDA #$0008
    CLC 
    ADC $36
    ORA #$4000
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$76
    STA $1A09, X
    REP #$20
    LDA #$000B
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$76
    STA $1A0D, X
    REP #$20
    LDA #$000A
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D435:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$000D
    CLC 
    ADC $36
    ORA #$4000
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$000C
    CLC 
    ADC $36
    ORA #$4000
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$000F
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$000E
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D4BC:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6E
    STA $1A01, X
    REP #$20
    LDA #$0008
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6E
    STA $1A05, X
    REP #$20
    LDA #$0009
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$76
    STA $1A09, X
    REP #$20
    LDA #$000A
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$76
    STA $1A0D, X
    REP #$20
    LDA #$000B
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D537:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$000C
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$000D
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$000E
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$000F
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D5B2:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$0004
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$0005
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$0006
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$0007
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D62D:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$0004
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$0005
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$0007
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$0006
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D6AE:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$0000
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$0001
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$0002
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$0003
    CLC 
    ADC $36
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 

  loc_00D729:
    LDX $D6
    LDA #$78
    CLC 
    ADC $DD
    STA $1A00, X
    LDA #$6F
    STA $1A01, X
    REP #$20
    LDA #$0000
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A02, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A04, X
    LDA #$6F
    STA $1A05, X
    REP #$20
    LDA #$0001
    CLC 
    ADC $36
    ORA $38
    ORA $3C
    STA $1A06, X
    SEP #$20
    LDA #$78
    CLC 
    ADC $DD
    STA $1A08, X
    LDA #$77
    STA $1A09, X
    REP #$20
    LDA #$0003
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0A, X
    SEP #$20
    LDA #$80
    CLC 
    ADC $DD
    STA $1A0C, X
    LDA #$77
    STA $1A0D, X
    REP #$20
    LDA #$0002
    CLC 
    ADC $36
    ORA #$4000
    ORA $3A
    ORA $3E
    STA $1A0E, X
    SEP #$20
    RTS 
}

code_00D7AA {
    LDA $field_facing_speed
    BIT #$0080
    BNE loc_00D7B9
    LDA $1A
    BIT #$0080
    BNE loc_00D829

  loc_00D7B9:
    LDA $1A
    BIT #$0010
    BNE loc_00D7D7
    LDX $3C
    CPX #$3000
    BNE loc_00D7D0
    LDA $1B
    AND $0D
    CMP #$000F
    BCC loc_00D7DC

  loc_00D7D0:
    LDX #$2000
    STX $3C
    BRA loc_00D7DC

  loc_00D7D7:
    LDX #$3000
    STX $3C

  loc_00D7DC:
    LDA $1A
    BIT #$0008
    BNE loc_00D80E
    LDX $3E
    CPX #$3000
    BNE loc_00D7F5
    LDA $1B
    AND $0D
    CMP #$000F
    BCC loc_00D808
    BRA loc_00D803

  loc_00D7F5:
    CPX #$1000
    BNE loc_00D803
    LDA $1B
    AND $0D
    CMP #$0007
    BCC loc_00D808

  loc_00D803:
    LDX #$2000
    STX $3E

  loc_00D808:
    LDX #$01F0
    STX $D6
    RTS 

  loc_00D80E:
    LDX $3E
    CPX #$2000
    BNE loc_00D81E
    LDA $1B
    AND $0D
    CMP #$0007
    BCC loc_00D808

  loc_00D81E:
    LDX #$1000
    STX $3E
    LDX #$01F0
    STX $D6
    RTS 

  loc_00D829:
    LDX #$3000
    STX $3C
    STX $3E
    LDX #$0050
    STX $D6
    RTS 
}