; Module (Phase 9, scripts/import/code-modules.mjs): sound service and SPC700 upload (code_020008).
---------------------------------------------

?BANK 04

?INCLUDE 'audio_tables'

!APUIO0                         2140
!APUIO1                         2141
!APUIO2                         2142
!APUIO3                         2143
!WRMPYA                         4202
!WRMPYB                         4203
!RDMPYL                         4216

---------------------------------------------

; Bank $04 code span, $8000-$8602 (file 0x020000-0x020602). 6 indexed routines cover 1,226 of 1,538 bytes (79.7%). Includes the $04:8000/$8004 thunks at the bank head; the sound service ends at $8602 and the rest of the bank is SPC700 data and pointer tables.
; rs1-baserom region `bank04_code` (code, partial): 0x020000..0x20602.

Bank04_Thunk_8000 {
    JSR $&code_020008
    RTL 
}

---------------------------------------------
; 4-byte thunk, `JSR $8139` (rs1-baserom RUNBOOK.md, Script CALL targets)

Bank04_Thunk_8004 {
    JSR $&code_020139
    RTL 
}

code_020008 {
    PHB 
    PHD 
    PHP 
    REP #$20
    REP #$10
    PHA 
    PHX 
    PHY 
    SEP #$20
    LDA #$04
    PHA 
    PLB 
    LDX #$1700
    PHX 
    PLD 
    REP #$20
    LDA #$4800
    CMP $60
    BNE loc_020060
    SEP #$20
    LDA #$F0
    CMP $00
    BNE loc_020060
    LDA #$08
    STA $APUIO1
    LDA #$00
    STA $APUIO0
    LDX #$0000

  loc_02003B:
    STA $1700, X
    STA $1F20, X
    INX 
    CPX #$00E0
    BNE loc_02003B

  loc_020047:
    STA $1700, X
    INX 
    CPX #$0100
    BNE loc_020047
    LDA #$FF
    STA $05
    LDA #$F0
    STA $00
    LDX #$4800
    STX $60
    JMP $&code_02014E

  loc_020060:
    REP #$20
    LDA #$BBAA

  loc_020065:
    CMP $APUIO0
    BNE loc_020065
    SEP #$20
    LDX #$0000
    LDA $&spc_driver+1, X
    XBA 
    LDA $&spc_driver, X
    REP #$20
    TAY 
    SEP #$20
    INX 
    INX 
    LDA $&spc_driver, X
    STA $APUIO2
    LDA $&spc_driver+1, X
    STA $APUIO3
    LDA #$01
    STA $APUIO1
    INX 
    INX 
    LDA #$CC
    STA $APUIO0

  loc_020095:
    CMP $APUIO0
    BNE loc_020095
    STZ $0C

  loc_02009C:
    LDA $&spc_driver, X
    STA $APUIO1
    LDA $0C
    STA $APUIO0
    INC $0C

  loc_0200A9:
    CMP $APUIO0
    BNE loc_0200A9
    INX 
    DEY 
    BNE loc_02009C
    INC $0C
    INC $0C
    INC $0C
    REP #$20
    LDA $&spc_driver, X
    INX 
    INX 
    TAY 
    BEQ loc_0200E5
    SEP #$20
    LDA $&spc_driver, X
    STA $APUIO2
    LDA $&spc_driver+1, X
    STA $APUIO3
    LDA #$01
    STA $APUIO1
    INX 
    INX 
    LDA $0C
    STA $APUIO0

  loc_0200DC:
    CMP $APUIO0
    BNE loc_0200DC
    STZ $0C
    BRA loc_02009C

  loc_0200E5:
    SEP #$20
    LDA $&spc_driver, X
    STA $APUIO2
    LDA $&spc_driver+1, X
    STA $APUIO3
    LDA #$00
    STA $APUIO1
    LDA $0C
    STA $APUIO0

  loc_0200FD:
    CMP $APUIO0
    BNE loc_0200FD
    STZ $APUIO0
    SEP #$20
    LDX #$0000

  loc_02010A:
    STZ $1700, X
    STZ $1F20, X
    INX 
    CPX #$00E0
    BNE loc_02010A

  loc_020116:
    STZ $1700, X
    INX 
    CPX #$0100
    BNE loc_020116
    LDA #$FF
    STA $05
    LDX #$4800
    STX $60
    LDX #$0800

  loc_02012B:
    DEX 
    BNE loc_02012B
    REP #$20
    REP #$10
    PLY 
    PLX 
    PLA 
    PLP 
    PLD 
    PLB 
    RTS 
}

code_020139 {
    PHB 
    PHD 
    PHP 
    REP #$20
    REP #$10
    PHA 
    PHX 
    PHY 
    SEP #$20
    LDA #$04
    PHA 
    PLB 
    LDX #$1700
    PHX 
    PLD 
}

code_02014E {
    SEP #$20
    LDA $00
    STZ $00
    BEQ code_020175
    BPL loc_02015B
    JMP $&code_020573

  loc_02015B:
    CMP #$01
    BNE loc_020161
    BRA loc_020180

  loc_020161:
    CMP #$70
    BNE code_020175
    LDA $0B
    STA $03
    LDA $0A
    STA $02
    LDA $09
    STA $01
    LDA #$01
    BRA loc_020180

  code_020175:
    REP #$20
    REP #$10
    PLY 
    PLX 
    PLA 
    PLP 
    PLD 
    PLB 
    RTS 

  loc_020180:
    SEP #$20
    XBA 
    LDA $01
    BPL loc_02018A
    JMP $&code_020545

  loc_02018A:
    CMP $05
    BNE loc_02019B
    LDA $02
    STA $01
    STA $06
    LDA #$81
    STA $00
    JMP $&code_020573

  loc_02019B:
    SEP #$20
    STA $0E
    LDA $05
    BMI loc_0201A9
    STA $09
    LDX $06
    STX $0A

  loc_0201A9:
    LDA $0E
    STA $APUIO1
    STA $05
    STA $WRMPYA
    LDA #$03
    STA $WRMPYB
    LDX $02
    STX $APUIO2
    STX $06
    XBA 

  loc_0201C0:
    CMP $APUIO0
    BEQ loc_0201C0
    STA $APUIO0

  loc_0201C8:
    CMP $APUIO0
    BNE loc_0201C8
    INC 
    XBA 
    LDA #$02
    STA $APUIO1
    LDX #$2000
    STX $APUIO2
    XBA 
    STA $APUIO0

  loc_0201DE:
    CMP $APUIO0
    BNE loc_0201DE
    INC 
    STA $0C
    LDX $RDMPYL
    LDA $&audio_tables.audio_sequence_pointers, X
    STA $20
    LDA $&audio_tables.audio_sequence_pointers+1, X
    STA $21
    LDA $&audio_tables.audio_sequence_pointers+2, X
    STA $22
    JSR $&code_0205B5
    LDA [$10]
    XBA 
    LDY $10
    INY 
    BNE loc_020208
    INC $12
    LDY #$8000

  loc_020208:
    STY $10
    LDA [$10]
    XBA 
    LDY $10
    INY 
    BNE loc_020217
    INC $12
    LDY #$8000

  loc_020217:
    STY $10
    REP #$20
    TAX 
    SEP #$20

  loc_02021E:
    LDA [$10]
    STA $APUIO2
    LDY $10
    INY 
    BNE loc_02022D
    INC $12
    LDY #$8000

  loc_02022D:
    STY $10
    LDA [$10]
    STA $APUIO3
    LDY $10
    INY 
    BNE loc_02023E
    INC $12
    LDY #$8000

  loc_02023E:
    STY $10
    LDA $0C
    STA $APUIO0

  loc_020245:
    CMP $APUIO0
    BNE loc_020245
    INC 
    BNE loc_02024E
    INC 

  loc_02024E:
    STA $0C
    DEX 
    DEX 
    BEQ loc_020256
    BPL loc_02021E

  loc_020256:
    LDA #$20
    STA $WRMPYB
    REP #$20
    LDX #$0000

  loc_020260:
    STZ $A0, X
    STZ $E0, X
    INX 
    CPX #$0020
    BNE loc_020260
    LDA $RDMPYL
    TAY 
    CLC 
    ADC #$0020
    STA $0E
    LDA #$17C0
    STA $10
    LDA #$17E0
    STA $12

  loc_02027E:
    LDA $&audio_tables.audio_table_c980, Y
    STA ($10)
    INC $10
    INC $10
    LDX #$0000

  loc_02028A:
    CMP $40, X
    BEQ loc_02029D
    INX 
    INX 
    CPX #$0020
    BNE loc_02028A
    STA ($12)
    INC $12
    INC $12
    BRA loc_02029F

  loc_02029D:
    STA $A0, X

  loc_02029F:
    INY 
    INY 
    CPY $0E
    BNE loc_02027E
    LDA $E0
    BNE code_0202AF
    JMP $&code_02044F
}
---------------------------------------------

binary_0202AC [
  #A2   ;00
  #1E   ;01
  #00   ;02
]
---------------------------------------------

code_0202AF {
    LDA $A0, X
    BNE loc_0202B7
    DEX 
    DEX 
    BPL code_0202AF

  loc_0202B7:
    INX 
    INX 
    STX $38
    LDX #$0000

  loc_0202BE:
    LDA $A0, X
    BEQ loc_0202C9
    INX 
    INX 
    CPX #$0020
    BNE loc_0202BE

  loc_0202C9:
    CPX $38
    BNE loc_0202D9

  loc_0202CD:
    STZ $40, X
    INX 
    INX 
    CPX #$0020
    BNE loc_0202CD
    JMP $&code_020368

  loc_0202D9:
    SEP #$20
    LDA #$07
    STA $APUIO1
    STZ $0C
    LDY #$0000

  loc_0202E5:
    REP #$20

  loc_0202E7:
    LDA $17A0, Y
    BEQ loc_0202F4
    INY 
    INY 
    CPY $38
    BNE loc_0202E7
    BRA loc_02035B

  loc_0202F4:
    TYX 
    BRA loc_0202FB

  loc_0202F7:
    LDA $A0, X
    BNE loc_020303

  loc_0202FB:
    INX 
    INX 
    CPX $38
    BNE loc_0202F7
    BRA loc_02035B

  loc_020303:
    STZ $A0, X
    STA $17A0, Y
    LDA $60, X
    STA $APUIO2
    STZ $60, X
    SEP #$20
    LDA $0C
    STA $APUIO0

  loc_020316:
    CMP $APUIO0
    BNE loc_020316
    INC 
    STA $0C
    REP #$20
    LDA $1760, Y
    STA $APUIO2
    SEP #$20
    LDA $0C
    STA $APUIO0

  loc_02032D:
    CMP $APUIO0
    BNE loc_02032D
    INC 
    STA $0C
    REP #$20
    LDA $80, X
    STA $APUIO2
    STA $1780, Y
    CLC 
    ADC $1760, Y
    STA $1762, Y
    SEP #$20
    LDA $0C
    STA $APUIO0

  loc_02034D:
    CMP $APUIO0
    BNE loc_02034D
    INC 
    STA $0C
    INY 
    INY 
    CPY $38
    BNE loc_0202E5

  loc_02035B:
    REP #$20
    LDX #$001E

  loc_020360:
    LDA $A0, X
    STA $40, X
    DEX 
    DEX 
    BPL loc_020360
}

code_020368 {
    SEP #$20
    LDA $E0
    BNE loc_020371
    JMP $&code_02044F

  loc_020371:
    LDA #$03
    STA $WRMPYA
    STA $APUIO1
    LDX #$0000

  loc_02037C:
    LDA $40, X
    BEQ loc_020389
    INX 
    INX 
    CPX #$0020
    BNE loc_02037C
    DEX 
    DEX 

  loc_020389:
    STX $38
    LDA $60, X
    STA $APUIO2
    LDA $61, X
    STA $APUIO3
    LDA #$00
    STA $APUIO0

  loc_02039A:
    CMP $APUIO0
    BNE loc_02039A
    INC 
    STA $0C
    LDX #$0000

  loc_0203A5:
    SEP #$20
    LDA $E0, X
    BNE loc_0203AE
    JMP $&code_02044F

  loc_0203AE:
    PHX 
    LDY $38
    STA $1740, Y
    DEC 
    STA $WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDY $RDMPYL
    LDA $&audio_tables.audio_sample_pointers, Y
    STA $20
    LDA $&audio_tables.audio_sample_pointers+1, Y
    STA $21
    LDA $&audio_tables.audio_sample_pointers+2, Y
    STA $22
    JSR $&code_0205B5
    LDA [$10]
    XBA 
    LDY $10
    INY 
    BNE loc_0203DE
    INC $12
    LDY #$8000

  loc_0203DE:
    STY $10
    LDA [$10]
    XBA 
    LDY $10
    INY 
    BNE loc_0203ED
    INC $12
    LDY #$8000

  loc_0203ED:
    STY $10
    REP #$20
    TAY 
    LDX $38
    STA $80, X
    CLC 
    ADC $60, X
    STA $62, X
    INX 
    INX 
    STX $38
    SEP #$20

  loc_020401:
    LDA [$10]
    STA $APUIO1
    LDX $10
    INX 
    BNE loc_020410
    INC $12
    LDX #$8000

  loc_020410:
    STX $10
    LDA [$10]
    STA $APUIO2
    LDX $10
    INX 
    BNE loc_020421
    INC $12
    LDX #$8000

  loc_020421:
    STX $10
    LDA [$10]
    STA $APUIO3
    LDX $10
    INX 
    BNE loc_020432
    INC $12
    LDX #$8000

  loc_020432:
    STX $10
    LDA $0C
    STA $APUIO0

  loc_020439:
    CMP $APUIO0
    BNE loc_020439
    INC 
    BNE loc_020442
    INC 

  loc_020442:
    STA $0C
    DEY 
    DEY 
    DEY 
    BNE loc_020401
    PLX 
    INX 
    INX 
    BRL loc_0203A5
}

code_02044F {
    REP #$20
    LDA $C0
    BNE loc_020458
    JMP $&code_020538

  loc_020458:
    LDA #$17C0
    STA $30
    LDA #$1F20
    STA $32
    LDA #$1F40
    STA $34
    LDA #$1FC0
    STA $36
    LDX #$0000

  loc_02046F:
    REP #$20
    LDA ($30)
    BEQ loc_0204C6
    INC $30
    INC $30
    LDX #$0000

  loc_02047C:
    CMP $40, X
    BEQ loc_020489
    INX 
    INX 
    CPX #$0020
    BNE loc_02047C
    BRA loc_0204C6

  loc_020489:
    DEC 
    TAY 
    ASL 
    PHA 
    SEP #$20
    LDA $D200, Y
    STA ($32)
    INC $32
    LDA $60, X
    STA ($34)
    INC $34
    LDA $61, X
    STA ($34)
    INC $34
    PLY 
    LDA $D180, Y
    CLC 
    ADC $60, X
    STA ($34)
    INC $34
    LDA $D181, Y
    ADC $61, X
    STA ($34)
    INC $34
    LDA $D240, Y
    STA ($36)
    INC $36
    LDA $D241, Y
    STA ($36)
    INC $36
    BRA loc_02046F

  loc_0204C6:
    SEP #$20
    LDA #$02
    STA $APUIO1
    LDX #$1F00
    PHX 
    PLD 
    LDX #$1E60
    STX $APUIO2
    LDA #$00
    LDX #$FFFE
    BRA loc_0204E4

  loc_0204DF:
    LDY $20, X
    STY $APUIO2

  loc_0204E4:
    STA $APUIO0

  loc_0204E7:
    CMP $APUIO0
    BNE loc_0204E7
    INC 
    INX 
    INX 
    CPX #$0020
    BNE loc_0204DF
    LDX #$1F80
    STX $APUIO2
    LDA #$00
    LDX #$FFFE
    BRA loc_020506

  loc_020501:
    LDY $40, X
    STY $APUIO2

  loc_020506:
    STA $APUIO0

  loc_020509:
    CMP $APUIO0
    BNE loc_020509
    INC 
    INX 
    INX 
    CPX #$0080
    BNE loc_020501
    LDX #$1EC0
    STX $APUIO2
    LDA #$00
    LDX #$FFFE
    BRA loc_020528

  loc_020523:
    LDY $C0, X
    STY $APUIO2

  loc_020528:
    STA $APUIO0

  loc_02052B:
    CMP $APUIO0
    BNE loc_02052B
    INC 
    INX 
    INX 
    CPX #$0040
    BNE loc_020523
}

code_020538 {
    SEP #$20
    LDA #$00
    STA $APUIO1
    STA $APUIO0
    JMP $&code_020175
}

code_020545 {
    SEP #$20
    LDA $03
    STA $APUIO3
    LDA $02
    STA $APUIO2
    LDA $01
    STA $APUIO1
    LDA $00
    XBA 

  loc_020559:
    CMP $APUIO0
    BEQ loc_020559
    STA $APUIO0

  loc_020561:
    CMP $APUIO0
    BNE loc_020561
    LDA #$00
    STA $APUIO1
    STA $APUIO0
    STA $00
    JMP $&code_020175
}

code_020573 {
    SEP #$20
    XBA 
    LDA $03
    STA $APUIO3
    LDA $02
    STA $APUIO2
    LDA $01
    STA $APUIO1
    XBA 

  loc_020586:
    CMP $APUIO0
    BEQ loc_020586
    STA $APUIO0
    CMP #$F0
    BCC loc_0205A6
    CMP #$F2
    BCS loc_0205A6
    XBA 
    LDA $05
    BMI loc_0205A1
    STA $09
    LDX $06
    STX $0A

  loc_0205A1:
    LDA #$FF
    STA $05
    XBA 

  loc_0205A6:
    CMP $APUIO0
    BNE loc_0205A6
    LDA #$00
    STA $APUIO0
    STA $00
    JMP $&code_020175
}

code_0205B5 {
    PHP 
    PHX 
    LDX #$0000

  loc_0205BA:
    REP #$20
    LDA $21, X
    CMP #$0500
    BCC loc_0205EF
    CMP #$0580
    BCS loc_0205CD
    ADC #$0080
    BRA loc_0205EF

  loc_0205CD:
    CMP #$0600
    BCS loc_0205D7
    ADC #$0100
    BRA loc_0205EF

  loc_0205D7:
    CMP #$0680
    BCS loc_0205E1
    ADC #$0180
    BRA loc_0205EF

  loc_0205E1:
    CMP #$0700
    BCS loc_0205EB
    ADC #$0200
    BRA loc_0205EF

  loc_0205EB:
    CLC 
    ADC #$0280

  loc_0205EF:
    STA $11, X
    SEP #$20
    LDA $20, X
    STA $10, X
    INX 
    INX 
    INX 
    CPX #$000F
    BCC loc_0205BA
    PLX 
    PLP 
    RTS 
}