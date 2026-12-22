; Module (Phase 9, scripts/import/code-modules.mjs): bank $03 slot table at $8000 and its routines.
---------------------------------------------

?BANK 03

?INCLUDE 'audio_service'
?INCLUDE 'bank03_data_9df3'
?INCLUDE 'engine_core'
?INCLUDE 'field_map_tables'
?INCLUDE 'pool_index_1c'
?INCLUDE 'title_dc80_block'
?INCLUDE 'title_f0c0_block'
?INCLUDE 'title_fde0_block'

!party_record0_name_lo          0000
!L_party_record0_name_lo        000000
!INIDISP                        2100
!OBJSEL                         2101
!BGMODE                         2105
!MOSAIC                         2106
!BG1SC                          2107
!BG2SC                          2108
!BG3SC                          2109
!BG4SC                          210A
!BG12NBA                        210B
!BG34NBA                        210C
!BG1HOFS                        210D
!BG1VOFS                        210E
!BG2HOFS                        210F
!BG3HOFS                        2111
!BG3VOFS                        2112
!VMAIN                          2115
!VMADDL                         2116
!VMDATAL                        2118
!VMDATAH                        2119
!M7A                            211B
!M7B                            211C
!CGADD                          2121
!CGDATA                         2122
!W12SEL                         2123
!W34SEL                         2124
!WOBJSEL                        2125
!WH0                            2126
!WH1                            2127
!WH2                            2128
!WH3                            2129
!WBGLOG                         212A
!WOBJLOG                        212B
!TM                             212C
!TS                             212D
!TMW                            212E
!TSW                            212F
!CGWSEL                         2130
!CGADSUB                        2131
!COLDATA                        2132
!MPYL                           2134
!SLHV                           2137
!CGDATAREAD                     213B
!OPHCT                          213C
!DMAP1                          4310
!BBAD1                          4311
!A1T1L                          4312
!A1B1                           4314
!DASB1                          4317
!DMAP3                          4330
!BBAD3                          4331
!A1T3L                          4332
!A1B3                           4334
!DAS3L                          4335
!DMAP7                          4370
!BBAD7                          4371
!A1T7L                          4372
!A1B7                           4374
!DAS7L                          4375
!DASB7                          4377

---------------------------------------------

; Bank $03 code span, $8000-$BC77. 88 indexed routines in 15 body runs cover 6,956 of 15,479 bytes (44.9%). No CDL coverage, so every boundary is static.
; rs1-baserom region `bank03_code` (code, partial): 0x18000..0x1BC77.

Bank03_Slot_8000 {
    JMP $&code_018824
}

Bank03_Slot_8003 {
    JMP $&code_018028
}

Bank03_Slot_8006 {
    JMP $&code_018210
}

Bank03_Slot_8009 {
    JMP $&code_0199CD
}

Bank03_Slot_800C {
    JMP $&code_018D07
}

Bank03_Slot_800F {
    JMP $&code_018D63
}

Bank03_Slot_8012 {
    JMP $&code_019A6E
}

code_018015 {
    JSL $@engine_core.code_000003
    LDA $69
    INC 
    BEQ loc_018021
    JSR $&code_018AE3

  loc_018021:
    LDA $00
    ORA $01
    AND #$F0
    RTS 
}

code_018028 {
    TSX 
    STX $5D
    JSR $&code_01892C
    STZ $31
    JSR $&code_0187B0
    JSR $&code_0188F0
    LDA #$01
    STA $16BD
    LDX #$03C0
    STX $5B
    LDX #$0000
    LDA $@bank03_data_9df3.data_03B020, X
    STA $2E

  loc_018049:
    PHX 
    JSR $&code_0187C6
    JSR $&code_018015
    BEQ loc_018055
    JMP $&code_01821A

  loc_018055:
    JSR $&code_018015
    BEQ loc_01805D
    JMP $&code_01821A

  loc_01805D:
    JSR $&code_01878D
    LDX $5B
    DEX 
    STX $5B
    BNE loc_01806A
    JMP $&code_0180D4

  loc_01806A:
    PLX 
    DEC $2E
    BNE loc_018049
    INX 

  loc_018070:
    LDA $@bank03_data_9df3.data_03B020, X
    CMP #$FF
    BEQ loc_018089
    CMP #$FE
    BEQ loc_018084
    CMP #$FB
    BCS loc_0180AC
    STA $2E
    BRA loc_018049

  loc_018084:
    LDX #$000D
    BRA loc_018070

  loc_018089:
    INX 
    LDA #$01
    STA $1700
    LDA #$FE
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    JSL $@engine_core.code_000003
    LDA #$01
    STA $31
    BRA loc_018070

  loc_0180AC:
    INX 
    PHX 
    CMP #$FB
    BNE loc_0180BE
    LDA #$42
    STA $CGADSUB
    LDA #$10
    LDX #$0000
    BRA loc_0180CE

  loc_0180BE:
    CMP #$FC
    BNE loc_0180C9
    LDA #$40
    LDX #$0060
    BRA loc_0180CE

  loc_0180C9:
    LDA #$30
    LDX #$0040

  loc_0180CE:
    JSR $&code_01877B
    PLX 
    BRA loc_018070
}

code_0180D4 {
    PLX 
    JSR $&code_018B15
    LDA #$F2
    STA $1700
    JSL $@audio_service.Bank04_Thunk_8004
    JSR $&code_0185C5
    JSR $&code_018B72
    LDX #$0564

  loc_0180EA:
    PHX 
    JSR $&code_018015
    BEQ loc_0180F3
    JMP $&code_01821A

  loc_0180F3:
    PLX 
    DEX 
    BNE loc_0180EA
    JSR $&code_018AFB
    JSR $&code_0186A4
    JSR $&code_018BE9
    JSR $&code_018BAD
    JSR $&code_018BBF
    LDX #$0618

  loc_018109:
    PHX 
    JSR $&code_018BE9
    JSR $&code_018015
    BEQ loc_018115
    JMP $&code_01821A

  loc_018115:
    PLX 
    DEX 
    BNE loc_018109
    LDA #$80
    STA $1700
    LDA #$F0
    STA $1701
    JSL $@audio_service.Bank04_Thunk_8004
    JSR $&code_018B45
    JSR $&code_018B35
    JSR $&code_018379
    JSR $&code_018B8E

  code_018133:
    LDX #$1068
    JSR $&code_019A12
    LDA #$02
    STA $16BD
    STZ $16D8

  loc_018141:
    PHX 
    JSL $@engine_core.code_000003
    JSR $&code_0199EE
    JSR $&code_018255
    JSR $&code_01850F
    JSR $&code_01856B
    JSR $&code_018525
    JSL $@engine_core.code_000009
    CMP #$F0
    BEQ loc_01817F
    BIT #$80
    BNE loc_018183
    LDA $01
    BIT #$10
    BNE loc_018183
    PLX 
    DEX 
    BNE loc_018141
    LDA #$80
    STA $1700
    LDA #$50
    STA $1701
    JSL $@audio_service.Bank04_Thunk_8004
    JSR $&code_018AFB
    JMP $&code_018028

  loc_01817F:
    LDA #$02
    STA $59

  loc_018183:
    PLX 
    LDA $59
    PHA 
    LDA #$80
    STA $INIDISP
    JSL $@engine_core.code_000027
    JSL $@engine_core.code_00002A
    LDA #$20
    STA $1298
    LDA $SLHV
    LDA $OPHCT
    STA $10
    LDX #$0E10
    STX $F5
    JSL $@engine_core.Bank00_EntryJumps
    LDA #$00
    STA $INIDISP
    PLA 
    AND #$01
    BEQ code_018208
    REP #$20
    LDA $7009FE
    CMP #$CDCD
    BEQ loc_0181DB
    LDA $7013FE
    CMP #$CDCD
    BEQ loc_0181DB
    LDA $701DFE
    CMP #$CDCD
    BEQ loc_0181DB

  loc_0181D1:
    SEP #$20
    LDA #$00
    STA $701E00
    BRA code_018208

  loc_0181DB:
    LDX #$0000
    JSL $@engine_core.code_000030
    CMP $7009FC, X
    BEQ loc_018202
    LDX #$0A00
    JSL $@engine_core.code_000030
    CMP $7009FC, X
    BEQ loc_018202
    LDX #$1400
    JSL $@engine_core.code_000030
    CMP $7009FC, X
    BNE loc_0181D1

  loc_018202:
    SEP #$20
    JML $@engine_core.code_001833
}

code_018208 {
    JML $@engine_core.code_001836
}
---------------------------------------------

binary_01820C {
    JML $@engine_core.code_001842
}
---------------------------------------------

code_018210 {
    TSX 
    STX $5D
    STZ $31
    JSR $&code_0188F0
    BRA loc_01821D
}

code_01821A {
    LDX $5D
    TXS 

  loc_01821D:
    LDA #$F2
    STA $1700
    JSL $@audio_service.Bank04_Thunk_8004
    JSR $&code_018379
    STZ $53
    STZ $4E
    LDX #$0000

  loc_018230:
    LDA $@title_dc80_block.title_data_dc80, X
    STA $7F2B90, X
    INX 
    CPX #$0040
    BCC loc_018230
    JSL $@engine_core.code_000003
    JSR $&code_018291
    LDA #$0F
    STA $INIDISP
    LDA #$02
    STA $16BD
    JMP $&code_018133
}

code_018252 {
    JMP $&code_018304
}

code_018255 {
    LDA $59
    CMP #$80
    BCS code_018252
    CMP #$40
    BCS loc_018275
    LDA $46
    STA $BG2HOFS
    LDA $47
    STA $BG2HOFS
    REP #$20
    LDA $46
    CLC 
    ADC $55
    STA $46
    SEP #$20

  code_018274:
    RTS 

  loc_018275:
    INC $59
    LDA $59
    AND #$1F
    BEQ code_018291
    INC 
    STA $BG1VOFS
    PHA 
    LDA #$00
    STA $BG1VOFS
    PLA 
    STA $BG3VOFS
    LDA #$00
    STA $BG3VOFS
    RTS 
}

code_018291 {
    LDA #$01
    STA $TM
    LDA #$80
    STA $59
    LDA #$00
    STA $BG3VOFS
    STA $BG3VOFS
    LDA #$20
    STA $BG1VOFS
    LDA #$00
    STA $BG1VOFS
    REP #$20
    LDA $7009FE
    CMP #$CDCD
    BEQ code_0182F9
    LDA $7013FE
    CMP #$CDCD
    BEQ code_0182F9
    LDA $701DFE
    CMP #$CDCD
    BEQ code_0182F9
    SEP #$20
    LDA #$00
    STA $701E00
    RTS 
}
---------------------------------------------

binary_0182D2 [
  #A2   ;00
  #00   ;01
  #00   ;02
  #22   ;03
  #30   ;04
  #80   ;05
  #00   ;06
  #DF   ;07
  #FC   ;08
  #09   ;09
  #70   ;0A
  #F0   ;0B
  #1A   ;0C
  #A2   ;0D
  #00   ;0E
  #0A   ;0F
  #22   ;10
  #30   ;11
  #80   ;12
  #00   ;13
  #DF   ;14
  #FC   ;15
  #09   ;16
  #70   ;17
  #F0   ;18
  #0D   ;19
  #A2   ;1A
  #00   ;1B
  #14   ;1C
  #22   ;1D
  #30   ;1E
  #80   ;1F
  #00   ;20
  #DF   ;21
  #FC   ;22
  #09   ;23
  #70   ;24
  #D0   ;25
  #D0   ;26
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_0182F9 {
    SEP #$20
    LDA #$81
    STA $59
    BRA loc_01831B

  loc_018301:
    JMP $&code_018274
}

code_018304 {
    JSL $@engine_core.code_00000C
    BIT #$2F
    BEQ loc_018301
    LDA #$80
    STA $VMAIN
    LDA $59
    EOR #$01
    STA $59
    AND #$01
    BEQ loc_018333

  loc_01831B:
    LDX #$42CD
    STX $VMADDL
    LDX #$0000
    JSR $&code_018362
    LDX #$430D
    STX $VMADDL
    LDX #$0080
    JMP $&code_01834B

  loc_018333:
    LDX #$430D
    STX $VMADDL
    LDX #$0080
    JSR $&code_018362
    LDX #$42CD
    STX $VMADDL
    LDX #$0000
    JMP $&code_01834B
}

code_01834B {
    REP #$20
    LDY #$0010

  loc_018350:
    LDA $@title_map_d400+39A, X
    AND #$FBFF
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_018350
    SEP #$20
    RTS 
}

code_018362 {
    REP #$20
    LDY #$0010

  loc_018367:
    LDA $@title_map_d400+39A, X
    ORA #$0400
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_018367
    SEP #$20
    RTS 
}

code_018379 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $OBJSEL
    STA $BG2HOFS
    STA $BG2HOFS
    STA $BG3VOFS
    STA $BG3VOFS
    STA $BG1VOFS
    STA $BG1VOFS
    LDA #$09
    STA $BGMODE
    LDA #$40
    STA $BG1SC
    LDA #$44
    STA $BG2SC
    LDA #$50
    STA $BG3SC
    LDA #$30
    STA $BG4SC
    LDA #$00
    STA $BG12NBA
    LDA #$02
    STA $BG34NBA
    LDA #$00
    STA $W12SEL
    LDA #$00
    STA $W34SEL
    LDA #$00
    STA $WOBJSEL
    LDA #$01
    STA $WH0
    STA $WH2
    DEC 
    STA $WH1
    STA $WH3
    STA $WBGLOG
    STA $WOBJLOG
    STA $TSW
    LDA #$06
    STA $TM
    LDA #$01
    STA $TS
    LDA #$00
    STA $TMW
    LDA #$02
    STA $CGWSEL
    LDA #$02
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    STZ $59
    LDA #$02
    STA $16BD
    LDA #$FF
    STA $69
    LDA #$80
    STA $VMAIN
    JSR $&code_019BE1
    REP #$20
    STZ $46
    LDA #$0001
    STA $55
    LDX #$0000
    STX $VMADDL
    LDX #$0000

  loc_018426:
    LDA $@title_tiles_c000, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$1400
    BCC loc_018426
    LDX #$4000
    STX $VMADDL
    LDX #$0800
    LDA #$2000
    JSR $&code_018D00
    LDX #$4400
    STX $VMADDL
    LDX #$0800
    LDA #$2000
    JSR $&code_018D00
    LDX #$5000
    STX $VMADDL
    LDX #$0800
    LDA #$2000
    JSR $&code_018D00
    LDX #$4100
    STX $VMADDL
    LDX #$0000

  loc_01846A:
    LDA $@title_map_d400, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$0580
    BCC loc_01846A
    LDX #$4500
    STX $VMADDL
    LDX #$0000

  loc_018481:
    LDA $@title_map_d980, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$0300
    BCC loc_018481
    JSR $&code_019BC3
    SEP #$20
    LDA #$00
    STA $CGADD
    LDX #$0000
    LDA #$00

  loc_01849E:
    STA $CGDATA
    INX 
    CPX #$0040
    BCC loc_01849E
    LDA #$20
    STA $CGADD
    LDX #$0040

  loc_0184AF:
    LDA $@title_dc80_block.title_data_dc80, X
    STA $CGDATA
    INX 
    CPX #$0100
    BCC loc_0184AF
    LDX #$0000

  loc_0184BF:
    LDA $@title_dc80_block.title_data_dc80, X
    STA $7F2B50, X
    INX 
    CPX #$0040
    BCC loc_0184BF
    LDX #$0000
    LDA #$00

  loc_0184D2:
    STA $7F2B90, X
    INX 
    CPX #$0040
    BCC loc_0184D2
    LDA #$05
    STA $4E
    LDA #$78
    STA $4B
    STZ $53
    JSR $&code_01891A
    JSL $@engine_core.code_000024
    JSL $@engine_core.code_00183C
    LDA #$00
    STA $INIDISP
    LDA #$01
    STA $1700
    LDA #$18
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    RTS 
}

code_01850F {
    LDA #$00
    STA $CGADD
    LDX #$0000

  loc_018517:
    LDA $7F2B90, X
    STA $CGDATA
    INX 
    CPX #$0040
    BCC loc_018517
    RTS 
}

code_018525 {
    LDA $4E
    BEQ loc_01856A
    DEC $4B
    BNE loc_01856A
    DEC $4E
    BNE loc_018535
    LDA #$60
    STA $53

  loc_018535:
    LDA #$0D
    STA $4B
    LDA $4B
    REP #$20
    LDX #$0000

  loc_018540:
    LDA $7F2B90, X
    ASL 
    STA $49
    LDA $7F2B50, X
    AND #$4210
    LSR 
    LSR 
    LSR 
    LSR 
    ORA $49
    STA $7F2B90, X
    LDA $7F2B50, X
    ASL 
    STA $7F2B50, X
    INX 
    INX 
    CPX #$0040
    BCC loc_018540
    SEP #$20

  loc_01856A:
    RTS 
}

code_01856B {
    LDA $53
    BEQ loc_01856A
    DEC $53
    BEQ loc_0185BB
    LDA $53
    AND #$0F
    BNE loc_01856A
    LDA #$40
    STA $CGADD
    REP #$20
    STZ $6C
    LDA $53
    AND #$00F0
    LSR 
    LSR 
    LSR 
    LSR 

  loc_01858B:
    PHA 
    LDA $6C
    ASL 
    ORA #$0421
    STA $6C
    PLA 
    DEC 
    BNE loc_01858B
    SEP #$20
    LDX #$0000

  loc_01859D:
    LDA $@title_palette_dd00, X
    AND $6C
    STA $CGDATA
    INX 
    LDA $@title_palette_dd00, X
    AND $6D
    STA $CGDATA
    INX 
    CPX #$0012
    BCC loc_01859D
    LDA #$03
    STA $55
    RTS 

  loc_0185BB:
    LDA #$05
    STA $TM
    LDA #$40
    STA $59
    RTS 
}

code_0185C5 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$05
    STA $TM
    LDA #$11
    STA $TS
    LDA #$04
    STA $TMW
    LDA #$80
    STA $CGWSEL
    LDA #$00
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    LDA #$40
    STA $BG3VOFS
    LDA #$FF
    STA $BG3VOFS
    LDX #$FF40
    STX $5F
    LDA #$05
    STA $69
    LDA #$80
    STA $VMAIN
    REP #$20
    JSR $&code_018CF4
    JSR $&code_01868D
    LDX #$5000
    STX $VMADDL
    LDX #$0000

  loc_018615:
    LDY #$0010

  loc_018618:
    LDA $@title_map_ecc0, X
    ORA #$2000
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_018618
    LDY #$0010
    LDA $002000

  loc_01862E:
    STA $VMDATAL
    DEY 
    BNE loc_01862E
    CPX #$0200
    BCC loc_018615
    LDX #$40C0
    STX $VMADDL
    LDX #$0000

  loc_018642:
    LDA $@title_map_e580, X
    CLC 
    ADC #$0400
    STA $VMDATAL
    INX 
    INX 
    CPX #$0400
    BCC loc_018642
    SEP #$20
    LDA #$10
    STA $CGADD
    LDX #$0000

  loc_01865E:
    LDA $@bank15_palette_cbe0, X
    STA $CGDATA
    INX 
    CPX #$00E0
    BCC loc_01865E
    JSR $&code_018CE8
    LDA #$80
    STA $CGADD
    LDX #$0000

  loc_018676:
    LDA $@bank15_palette_cbe0, X
    STA $CGDATA
    INX 
    CPX #$0100
    BCC loc_018676
    JSL $@engine_core.code_000024
    LDA #$00
    STA $INIDISP
    RTS 
}

code_01868D {
    LDX #$5000
    STX $VMADDL
    LDX #$0000
    LDA #$2000

  loc_018699:
    STA $VMDATAL
    INX 
    INX 
    CPX #$0800
    BCC loc_018699
    RTS 
}

code_0186A4 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$15
    STA $TM
    LDA #$15
    STA $TS
    LDA #$04
    STA $TMW
    LDA #$80
    STA $CGWSEL
    LDA #$90
    STA $CGADSUB
    LDA #$FF
    STA $COLDATA
    LDA #$40
    STA $BG3VOFS
    LDA #$FF
    STA $BG3VOFS
    LDX #$FF40
    STX $5F
    LDA #$05
    STA $69
    LDA #$80
    STA $VMAIN
    REP #$20
    JSR $&code_018CF4
    LDX #$40E0
    STX $VMADDL
    LDX #$0000

  loc_0186F1:
    LDA $@title_map_e980, X
    CLC 
    ADC #$0400
    STA $VMDATAL
    INX 
    INX 
    CPX #$0340
    BCC loc_0186F1
    JSR $&code_01868D
    LDX #$5000
    STX $VMADDL
    LDX #$0000

  loc_01870F:
    LDY #$0010

  loc_018712:
    LDA $@title_map_eec0, X
    ORA #$2000
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_018712
    LDY #$0010
    LDA $002000

  loc_018728:
    STA $VMDATAL
    DEY 
    BNE loc_018728
    CPX #$0200
    BCC loc_01870F
    SEP #$20
    LDA #$10
    STA $CGADD
    LDX #$0000

  loc_01873D:
    LDA $@bank15_palette_ccc0+20, X
    STA $CGDATA
    INX 
    CPX #$00E0
    BCC loc_01873D
    JSR $&code_018CE8
    LDA #$80
    STA $CGADD
    JSR $&code_01876A
    LDA #$C0
    STA $CGADD
    JSR $&code_01876A
    JSL $@engine_core.code_000024
    JSR $&code_018BD6
    LDA #$00
    STA $INIDISP
    RTS 
}

code_01876A {
    LDX #$0000

  loc_01876D:
    LDA $@bank15_palette_ccc0+20, X
    STA $CGDATA
    INX 
    CPX #$0080
    BCC loc_01876D
    RTS 
}

code_01877B {
    LDY #$0020
    STA $CGADD

  loc_018781:
    LDA $@bank15_palette_cbe0, X
    STA $CGDATA
    INX 
    DEY 
    BNE loc_018781
    RTS 
}

code_01878D {
    LDA $31
    BNE loc_018792
    RTS 

  loc_018792:
    DEC 
    REP #$20
    AND #$00FF
    CLC 
    ADC #$B057
    TAX 
    SEP #$20
    LDA $030000, X
    STA $COLDATA
    AND #$1F
    BNE loc_0187AD
    STA $31
    RTS 

  loc_0187AD:
    INC $31
    RTS 
}

code_0187B0 {
    LDX #$0000
    LDY #$0005
    LDA #$00

  loc_0187B8:
    STA $7F2B50, X
    INX 
    STA $7F2B50, X
    INX 
    DEY 
    BNE loc_0187B8
    RTS 
}

code_0187C6 {
    LDA #$7F
    STA $2D
    LDA #$^bank03_data_9df3.data_03B020
    STA $21
    LDA #$^bank03_data_9df3.data_03B020
    STA $1E
    REP #$20
    LDA #$2B50
    STA $2B
    LDA #$&bank03_data_9df3.data_03B020+21
    STA $1C
    LDA [$1C]
    ASL 
    ASL 
    TAX 
    INC $1C
    INC $1C
    LDA #$&bank03_data_9df3.data_03B020+2D
    STA $1F
    LDA #$0005
    STA $28
    LDY #$0000

  loc_0187F4:
    LDA [$2B], Y
    CLC 
    ADC [$1F]
    STA [$2B], Y
    STA $22
    LDA [$1C]
    JSR $&code_018813
    INC $1F
    INC $1F
    INC $1C
    INC $1C
    INY 
    INY 
    DEC $28
    BNE loc_0187F4
    SEP #$20
    RTS 
}

code_018813 {
    STA $25

  loc_018815:
    LDA $22
    STA $7F0208, X
    INX 
    INX 
    INX 
    INX 
    DEC $25
    BNE loc_018815
    RTS 
}

code_018824 {
    LDA #$02
    TRB $05
    LDA #$43
    STA $DMAP1
    LDA #$0F
    STA $BBAD1
    LDX #$0200
    STX $A1T1L
    LDA #$7F
    STA $A1B1
    STA $DASB1
    LDA #$02
    TSB $05
    LDA #$80
    TRB $05
    LDA #$43
    STA $DMAP7
    LDA #$21
    STA $BBAD7
    LDX #$3B50
    STX $A1T7L
    LDA #$7F
    STA $A1B7
    STA $DASB7
    LDA #$80
    TSB $05
    RTL 
}

code_018865 {
    LDA #$E4
    STA $7F3B50
    LDA #$58
    STA $7F3B51
    LDA #$3B
    STA $7F3B52
    LDA #$FC
    STA $7F3B53
    LDA #$E8
    STA $7F3B54
    LDA #$3C
    STA $7F3B55
    LDA #$00
    STA $7F3B56
    PHX 
    REP #$20
    LDX #$0000

  loc_018895:
    LDA #$0202
    STA $7F3B58, X
    INX 
    INX 
    LDA #$0000
    STA $7F3B58, X
    INX 
    INX 
    CPX #$0380
    BCC loc_018895
    LDX #$0000
    LDA #$0000

  loc_0188B2:
    STA $7F3BFA, X
    INX 
    INX 
    INX 
    INX 
    CLC 
    ADC #$0421
    CLC 
    ADC #$0421
    CPX #$0040
    BCC loc_0188B2
    LDA #$7FFF

  loc_0188CA:
    STA $7F3BFA, X
    INX 
    INX 
    INX 
    INX 
    CPX #$0200
    BCC loc_0188CA

  loc_0188D7:
    STA $7F3BFA, X
    INX 
    INX 
    INX 
    INX 
    SEC 
    SBC #$0421
    SEC 
    SBC #$0421
    CPX #$0240
    BCC loc_0188D7
    SEP #$20
    PLX 
    RTS 
}

code_0188F0 {
    LDA #$E4
    STA $7F0200
    LDA #$08
    STA $7F0201
    LDA #$02
    STA $7F0202
    LDA #$FC
    STA $7F0203
    LDA #$98
    STA $7F0204
    LDA #$03
    STA $7F0205
    LDA #$00
    STA $7F0206
}

code_01891A {
    PHX 
    LDX #$0000

  loc_01891E:
    LDA #$00
    STA $7F0208, X
    INX 
    CPX #$0380
    BCC loc_01891E
    PLX 
    RTS 
}

code_01892C {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$02
    STA $16BD
    LDA #$00
    STA $OBJSEL
    STA $BG2HOFS
    STA $BG2HOFS
    STA $BG1VOFS
    STA $BG1VOFS
    LDA #$49
    STA $BGMODE
    LDA #$40
    STA $BG1SC
    LDA #$44
    STA $BG2SC
    LDA #$50
    STA $BG3SC
    LDA #$30
    STA $BG4SC
    LDA #$00
    STA $BG12NBA
    LDA #$02
    STA $BG34NBA
    LDA #$00
    STA $W12SEL
    LDA #$03
    STA $W34SEL
    LDA #$00
    STA $WOBJSEL
    LDA #$01
    STA $WH0
    STA $WH2
    DEC 
    STA $WH1
    STA $WH3
    STA $WBGLOG
    STA $WOBJLOG
    STA $TSW
    LDA #$06
    STA $TM
    LDA #$01
    STA $TS
    LDX #$FF40
    STX $5F
    LDA #$05
    STA $69
    LDA #$04
    STA $TMW
    LDA #$82
    STA $CGWSEL
    LDA #$02
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    LDA #$80
    STA $VMAIN
    REP #$20
    LDX #$0000
    STX $VMADDL
    LDX #$0000

  loc_0189CC:
    LDA $@bank1f_tiles_8000, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$4000
    BCC loc_0189CC
    LDX #$2000
    STX $VMADDL
    LDX #$0000

  loc_0189E3:
    LDA $@pool_index_1c.command_pool_index_end, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$2000
    BCC loc_0189E3
    JSR $&code_018CF4
    LDX #$4100
    STX $VMADDL
    LDX #$0000

  loc_0189FD:
    LDA $@title_map_e000, X
    CLC 
    ADC #$0400
    STA $VMDATAL
    INX 
    INX 
    CPX #$02C0
    BCC loc_0189FD
    LDX #$4500
    STX $VMADDL
    LDX #$0000

  loc_018A18:
    LDA $@title_map_e2c0, X
    CLC 
    ADC #$0400
    STA $VMDATAL
    INX 
    INX 
    CPX #$02C0
    BCC loc_018A18
    JSR $&code_01868D
    LDX #$5000
    STX $VMADDL
    LDX #$0000

  loc_018A36:
    LDY #$0010

  loc_018A39:
    LDA $@title_map_dd80, X
    ORA #$2000
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_018A39
    LDY #$0010
    LDA $002000

  loc_018A4F:
    STA $VMDATAL
    DEY 
    BNE loc_018A4F
    CPX #$0200
    BCC loc_018A36
    SEP #$20
    LDA #$10
    STA $CGADD
    LDX #$0000

  loc_018A64:
    LDA $@bank15_palette_cbe0, X
    STA $CGDATA
    INX 
    CPX #$00E0
    BCC loc_018A64
    JSR $&code_018CE8
    LDA #$10
    STA $CGADD
    LDX #$0000
    LDA #$00

  loc_018A7E:
    STA $CGDATA
    INX 
    CPX #$0020
    BCC loc_018A7E
    LDA #$30
    STA $CGADD
    LDX #$0000
    LDA #$00

  loc_018A91:
    STA $CGDATA
    INX 
    CPX #$0040
    BCC loc_018A91
    JSL $@engine_core.code_00183C
    REP #$20
    LDX #$0000
    LDA #$FF00

  loc_018AA6:
    STA $7F0060, X
    INX 
    INX 
    CPX #$0120
    BCC loc_018AA6
    SEP #$20
    JSL $@engine_core.code_000024
    LDA #$01
    STA $1700
    LDA #$21
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    JSL $@engine_core.code_000003
    LDA #$40
    STA $BG3VOFS
    LDA #$FF
    STA $BG3VOFS
    LDA #$0F
    STA $INIDISP
    RTS 
}

code_018AE3 {
    DEC $69
    BNE loc_018AFA
    LDA #$05
    STA $69
    LDX $5F
    INX 
    STX $5F
    LDA $5F
    STA $BG3VOFS
    LDA $60
    STA $BG3VOFS

  loc_018AFA:
    RTS 
}

code_018AFB {
    LDA #$0F

  loc_018AFD:
    PHA 
    LDA #$03

  loc_018B00:
    PHA 
    JSR $&code_018015
    BEQ loc_018B09
    JMP $&code_01821A

  loc_018B09:
    PLA 
    DEC 
    BNE loc_018B00
    PLA 
    DEC 
    STA $INIDISP
    BNE loc_018AFD
    RTS 
}

code_018B15 {
    LDA #$0F

  loc_018B17:
    PHA 
    LDA #$03

  loc_018B1A:
    PHA 
    JSR $&code_0187C6
    JSR $&code_018015
    JSR $&code_018015
    BEQ loc_018B29
    JMP $&code_01821A

  loc_018B29:
    PLA 
    DEC 
    BNE loc_018B1A
    PLA 
    DEC 
    STA $INIDISP
    BNE loc_018B17
    RTS 
}

code_018B35 {
    LDA #$0F

  loc_018B37:
    PHA 
    LDA #$03
    JSR $&code_018B61
    PLA 
    DEC 
    STA $INIDISP
    BNE loc_018B37
    RTS 
}

code_018B45 {
    LDA #$83
    STA $CGADSUB
    LDA #$E0

  loc_018B4C:
    PHA 
    LDA #$02
    JSR $&code_018B61
    PLA 
    INC 
    STA $COLDATA
    CMP #$FF
    BNE loc_018B4C
    LDA #$50
    JSR $&code_018B61
    RTS 
}

code_018B61 {
    PHA 
    JSR $&code_018BE9
    JSR $&code_018015
    BEQ loc_018B6D
    JMP $&code_01821A

  loc_018B6D:
    PLA 
    DEC 
    BNE code_018B61
    RTS 
}

code_018B72 {
    LDA #$00

  loc_018B74:
    PHA 
    LDA #$03

  loc_018B77:
    PHA 
    JSR $&code_018015
    BEQ loc_018B80
    JMP $&code_01821A

  loc_018B80:
    PLA 
    DEC 
    BNE loc_018B77
    PLA 
    INC 
    STA $INIDISP
    CMP #$0F
    BNE loc_018B74
    RTS 
}

code_018B8E {
    LDA #$00

  loc_018B90:
    PHA 
    LDA #$03

  loc_018B93:
    PHA 
    JSR $&code_018015
    BEQ loc_018B9C
    JMP $&code_01821A

  loc_018B9C:
    JSR $&code_018255
    PLA 
    DEC 
    BNE loc_018B93
    PLA 
    INC 
    STA $INIDISP
    CMP #$0F
    BNE loc_018B90
    RTS 
}

code_018BAD {
    LDA #$00

  loc_018BAF:
    PHA 
    LDA #$04
    JSR $&code_018B61
    PLA 
    INC 
    STA $INIDISP
    CMP #$0F
    BNE loc_018BAF
    RTS 
}

code_018BBF {
    LDA #$50
    JSR $&code_018B61
    LDA #$FF

  loc_018BC6:
    PHA 
    LDA #$03
    JSR $&code_018B61
    PLA 
    DEC 
    STA $COLDATA
    CMP #$E0
    BNE loc_018BC6
    RTS 
}

code_018BD6 {
    LDX #$&bank03_data_9df3.data_03B020+49
    LDY #$2B50
    REP #$20
    LDA #$0028
    PHB 
    MVN #$7F, #$^bank03_data_9df3.data_03B020
    PLB 
    SEP #$20
    RTS 
}

code_018BE9 {
    JSR $&code_018C70
    LDX #$&bank03_data_9df3.data_03B020+71
    STX $3E
    LDA #$^bank03_data_9df3.data_03B020
    STA $40
    LDA #$0A
    LDX #$0000
    LDY #$1A00

  loc_018BFD:
    PHA 
    LDA $7F2B51, X
    CLC 
    ADC #$7C
    SEC 
    SBC #$0C
    STA $34
    LDA $7F2B53, X
    CLC 
    ADC #$70
    SEC 
    SBC #$10
    STA $35
    JSR $&code_018C22
    PLA 
    INX 
    INX 
    INX 
    INX 
    DEC 
    BNE loc_018BFD
    RTS 
}

code_018C22 {
    LDA [$3E]
    STA $36
    REP #$20
    INC $3E
    SEP #$20
    LDA #$04

  loc_018C2E:
    PHA 
    LDA $34
    PHA 
    LDA #$03

  loc_018C34:
    PHA 
    LDA [$3E]
    CMP #$FF
    BEQ loc_018C50
    STA $0002, Y
    REP #$20
    LDA $34
    STA $party_record0_name_lo, Y
    SEP #$20
    LDA $36
    STA $0003, Y
    INY 
    INY 
    INY 
    INY 

  loc_018C50:
    REP #$20
    INC $3E
    SEP #$20
    LDA $34
    CLC 
    ADC #$08
    STA $34
    PLA 
    DEC 
    BNE loc_018C34
    PLA 
    STA $34
    LDA $35
    CLC 
    ADC #$08
    STA $35
    PLA 
    DEC 
    BNE loc_018C2E
    RTS 
}

code_018C70 {
    LDA #$0A
    LDX #$0000

  loc_018C75:
    PHA 
    JSR $&code_018C82
    PLA 
    INX 
    INX 
    INX 
    INX 
    DEC 
    BNE loc_018C75
    RTS 
}

code_018C82 {
    REP #$20
    LDA $7F2B52, X
    AND #$8000
    STA $41
    LDA $7F2B52, X
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    CLC 
    ADC $7F2B50, X
    STA $7F2B50, X
    SEP #$20
    REP #$20
    LDA $7F2B50, X
    AND #$8000
    STA $41
    LDA $7F2B50, X
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    LSR 
    ORA $41
    STA $41
    LDA $7F2B52, X
    SEC 
    SBC $41
    STA $7F2B52, X
    SEP #$20
    RTS 
}
---------------------------------------------

binary_018CE5 {
    NOP 
    NOP 
    RTS 
}
---------------------------------------------

code_018CE8 {
    JSR $&code_018865
    LDA #$00
    STA $CGADD
    JSR $&code_019C21
    RTS 
}

code_018CF4 {
    LDX #$4000
    STX $VMADDL
    LDX #$0800
    LDA #$15FF
}

code_018D00 {
    STA $VMDATAL
    DEX 
    BNE code_018D00
    RTS 
}

code_018D07 {
    LDX #$1F1F
    TXS 
    STZ $120F
    JSR $&code_018FE4
    LDX #$00B4

  loc_018D14:
    JSL $@engine_core.code_000003
    DEX 
    BNE loc_018D14

  loc_018D1B:
    JSL $@engine_core.code_000003
    LDA $4E
    BNE loc_018D31
    JSR $&code_018F94
    JSR $&code_01942D
    JSR $&code_0193D4
    JSR $&code_019304
    BRA loc_018D1B

  loc_018D31:
    LDA #$00
    STA $16BD
    REP #$20
    LDY #$0000
    LDA #$0000

  loc_018D3E:
    STA $1200, Y
    INY 
    INY 
    CPY #$0100
    BCC loc_018D3E
    SEP #$20
    LDA #$00
    STA $1684
    JSL $@engine_core.code_001845
    LDX #$010F
    LDY #$0000
    JML $@engine_core.code_00180C
}
---------------------------------------------

binary_018D5D [
  #A9   ;00
  #00   ;01
  #22   ;02
  #2D   ;03
  #80   ;04
  #00   ;05
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_018D63 {
    LDX #$1F1F
    TXS 
    JSR $&code_0197FE
    LDX #$0B04

  loc_018D6D:
    PHX 
    JSL $@engine_core.code_000003
    JSR $&code_018F3F
    JSR $&code_0196EF
    JSR $&code_01971F
    JSR $&code_019688
    JSR $&code_0193F5
    JSR $&code_0193D4
    JSR $&code_019330
    JSR $&code_019D89
    PLX 
    DEX 
    BNE loc_018D6D
    LDA #$02
    STA $7D
    LDX #$021C

  loc_018D95:
    PHX 
    JSL $@engine_core.code_000003
    JSR $&code_0193F5
    JSR $&code_0193D4
    JSR $&code_019330
    JSR $&code_019D89
    JSR $&code_019CD7
    PLX 
    DEX 
    BNE loc_018D95
    LDA #$01
    STA $1700
    LDA #$C8
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    LDX #$00B4

  loc_018DC8:
    PHX 
    JSL $@engine_core.code_000003
    JSR $&code_0193F5
    JSR $&code_0193D4
    JSR $&code_019330
    PLX 
    DEX 
    BNE loc_018DC8
    LDA #$80
    STA $1700
    LDA #$F0
    STA $1701
    JSL $@audio_service.Bank04_Thunk_8004
    LDX #$003C

  loc_018DEB:
    PHX 
    JSL $@engine_core.code_000003
    JSR $&code_0193F5
    JSR $&code_0193D4
    JSR $&code_019330
    PLX 
    DEX 
    BNE loc_018DEB
    STZ $65
    LDA #$14
    STA $62
    LDA #$0F
    STA $7E
    LDA #$0F
    STA $7F

  loc_018E0B:
    JSL $@engine_core.code_000003
    LDA $7E
    CMP #$FF
    BEQ loc_018E26
    JSR $&code_018EA8
    JSR $&code_0193F5
    JSR $&code_0193D4
    JSR $&code_019330
    JSR $&code_018ED1
    BRA loc_018E0B

  loc_018E26:
    JSR $&code_0190FA

  loc_018E29:
    JSR $&code_0191C3
    JSR $&code_01921D
    LDA $7D
    INC 
    BEQ loc_018E36
    BRA loc_018E29

  loc_018E36:
    JSR $&code_019A8F
    LDA #$00

  loc_018E3B:
    PHA 
    LDA #$0A

  loc_018E3E:
    JSL $@engine_core.code_000003
    DEC 
    BNE loc_018E3E
    PLA 
    INC 
    STA $INIDISP
    CMP #$0F
    BNE loc_018E3B
    LDA #$EC

  loc_018E50:
    PHA 
    LDA #$0A

  loc_018E53:
    JSL $@engine_core.code_000003
    DEC 
    BNE loc_018E53
    PLA 
    INC 
    STA $COLDATA
    CMP #$F3
    BNE loc_018E50
    LDY #$0080
    LDX #$0000
    LDA #$50

  loc_018E6B:
    PHA 
    STA $1A00, Y
    LDA #$A8
    STA $1A01, Y
    LDA $@binary_019BB6, X
    STA $1A02, Y
    LDA #$34
    STA $1A03, Y
    INY 
    INY 
    INY 
    INY 
    INX 
    PLA 
    CLC 
    ADC #$08
    CMP #$B8
    BNE loc_018E6B
    LDA #$F3

  loc_018E8F:
    PHA 
    LDA #$0A

  loc_018E92:
    JSL $@engine_core.code_000003
    DEC 
    BNE loc_018E92
    PLA 
    DEC 
    STA $COLDATA
    CMP #$EC
    BNE loc_018E8F

  loc_018EA2:
    JSL $@engine_core.code_000003
    BRA loc_018EA2
}

code_018EA8 {
    LDA $7E
    CMP #$FF
    BEQ loc_018ED0
    DEC $7E
    BNE loc_018ED0
    LDA $7F
    CMP #$0C
    BCS loc_018EBC
    LDA #$07
    BRA loc_018EBE

  loc_018EBC:
    LDA #$0F

  loc_018EBE:
    STA $7E
    LDA $7F
    DEC 
    STA $7F
    STA $INIDISP
    CMP #$00
    BNE loc_018ED0
    LDA #$FF
    STA $7E

  loc_018ED0:
    RTS 
}

code_018ED1 {
    LDA $65
    CMP #$FF
    BEQ loc_018ED0
    DEC $62
    BNE loc_018ED0
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA #$1B
    STA $63
    LDA #$00
    STA $64
    LDA $@bank03_data_9df3.data_03B5CD, X
    STA $62
    BIT #$01
    BEQ loc_018F0E
    LDA #$04
    STA $1C

  loc_018EF9:
    LDA [$62]
    INC 
    INC 
    STA [$62]
    INC $62
    INC $62
    INC $62
    INC $62
    INC 
    DEC $1C
    BNE loc_018EF9
    BRA loc_018F26

  loc_018F0E:
    INX 
    LDA #$04
    STA $1C
    LDA $@bank03_data_9df3.data_03B5CD, X

  loc_018F17:
    STA [$62]
    INC $62
    INC $62
    INC $62
    INC $62
    INC 
    DEC $1C
    BNE loc_018F17

  loc_018F26:
    INX 
    LDA $@bank03_data_9df3.data_03B5CD, X
    STA $62
    INX 
    LDA $@bank03_data_9df3.data_03B5CD, X
    CMP #$FF
    BNE loc_018F3B
    LDA #$FF
    STA $65
    RTS 

  loc_018F3B:
    TXA 
    STA $65
    RTS 
}

code_018F3F {
    LDA $7E
    CMP #$FF
    BEQ loc_018F5D
    DEC $7E
    BNE loc_018F5D
    LDA #$B4
    STA $7E
    LDA $7F
    INC 
    STA $7F
    STA $INIDISP
    CMP #$0F
    BNE loc_018F5D
    LDA #$FF
    STA $7E

  loc_018F5D:
    RTS 
}

Bank03_Shared_8F5E {
    DEC $53
    DEC $54
    LDA $54
    STA $COLDATA
    RTS 
}

code_018F68 {
    INX 
    LDA $@bank03_data_9df3.data_03B113, X
    STA $53
    INX 
    LDA $@bank03_data_9df3.data_03B113, X
    STA $54
    LDA #$91
    STA $CGADSUB
    BRA loc_018FDD

  loc_018F7D:
    LDA #$78
    STA $2E
    INX 
    BRA loc_018FA2

  loc_018F84:
    LDA #$11
    STA $CGADSUB
    INX 
    BRA loc_018FA2

  loc_018F8C:
    LDA #$01
    STA $CGADSUB
    INX 
    BRA loc_018FA2
}

code_018F94 {
    DEC $5F
    BNE loc_018FE0
    LDA $60
    STA $5F
    LDA $53
    BNE Bank03_Shared_8F5E
    LDX $51

  loc_018FA2:
    LDA $@bank03_data_9df3.data_03B113, X
    CMP #$FD
    BEQ code_018F68
    CMP #$FC
    BEQ loc_018F8C
    CMP #$FB
    BEQ loc_018F84
    CMP #$FA
    BEQ loc_018F7D
    CMP #$FF
    BEQ loc_018FE1
    CMP #$FE
    BNE loc_018FCA
    INX 
    LDA $@bank03_data_9df3.data_03B113, X
    STA $60
    STA $5F
    INX 
    BRA loc_018FA2

  loc_018FCA:
    STA $COLDATA
    INX 
    LDA $@bank03_data_9df3.data_03B113, X
    STA $COLDATA
    INX 
    LDA $@bank03_data_9df3.data_03B113, X
    STA $COLDATA

  loc_018FDD:
    INX 
    STX $51

  loc_018FE0:
    RTS 

  loc_018FE1:
    INC $4E
    RTS 
}

code_018FE4 {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    JSL $@engine_core.code_000024
    JSL $@engine_core.Bank00_EntryJumps
    LDA #$09
    STA $BGMODE
    LDA #$00
    STA $CGWSEL
    LDA #$81
    STA $CGADSUB
    LDA #$2B
    STA $COLDATA
    LDA #$5F
    STA $COLDATA
    LDA #$9F
    STA $COLDATA
    LDA #$11
    STA $TM
    LDA #$00
    STA $TS
    LDA #$0F
    STA $60
    STA $5F
    STZ $2E
    STZ $4E
    STZ $31
    REP #$20
    STZ $51
    STZ $53
    STZ $7A
    JSR $&code_019C2E
    LDX #$4000
    STX $VMADDL
    LDX #$0000
    LDA #$0000

  loc_019040:
    STA $VMDATAL
    INX 
    INX 
    CPX #$0800
    BCC loc_019040
    LDX #$41C0
    STX $VMADDL
    LDX #$0000

  loc_019053:
    LDA $@bank1f_tiles_f900, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$0380
    BCC loc_019053
    LDX #$0000
    LDY #$4000
    LDA #$000E
    JSR $&code_019C5D
    SEP #$20
    JSR $&code_0190D4
    LDA #$D0
    STA $CGADD
    LDX #$0000

  loc_01907A:
    LDA $@bank15_palette_c840+40, X
    STA $CGDATA
    INX 
    CPX #$0020
    BCC loc_01907A
    LDA #$00
    STA $CGADD
    JSR $&code_019C27
    LDA #$80
    STA $VMAIN
    LDX #$6000
    STX $VMADDL
    REP #$20
    LDX #$0000

  loc_01909F:
    LDA $@bank0e_tile_b400, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$0200
    BNE loc_01909F
    SEP #$20
    JSR $&code_0192E6
    LDA #$01
    STA $1700
    LDA #$2B
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    JSL $@engine_core.code_000003
    LDA #$0F
    STA $INIDISP
    RTS 
}

code_0190D4 {
    LDA #$00
    STA $CGADD
    LDX #$0000

  loc_0190DC:
    LDA $@title_palette_f8c0, X
    STA $CGDATA
    INX 
    CPX #$0100
    BCC loc_0190DC
    LDX #$0000

  loc_0190EC:
    LDA $@bank15_palette_c840, X
    STA $CGDATA
    INX 
    CPX #$0100
    BCC loc_0190EC
    RTS 
}

code_0190FA {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$02
    STA $16BD
    LDA #$52
    STA $BG3SC
    LDA #$04
    STA $TM
    LDA #$00
    STA $TS
    LDA #$00
    STA $MOSAIC
    STZ $69
    LDX #$2000
    JSL $@engine_core.code_00183F
    REP #$20
    STZ $7C
    LDX #$5000
    STX $VMADDL
    LDX #$0000
    LDA #$00FF

  loc_019135:
    STA $VMDATAL
    INX 
    INX 
    CPX #$1000
    BCC loc_019135
    STZ $5D
    STZ $5F
    STZ $1F
    LDA #$0001
    STA $1C
    LDA #$5380
    STA $1F
    LDA #$2B50
    STA $22
    SEP #$20
    LDA #$01
    STA $5E
    LDA $@title_f0c0_block.title_data_f0c0
    STA $69
    LDA #$7F
    STA $24
    LDA #$00
    STA $CGADD
    JSR $&code_019C1B
    LDA #$FF
    STA $CGDATA
    LDA #$7F
    STA $CGDATA
    LDA #$00
    JSR $&code_019C1B
    LDA #$94
    STA $CGDATA
    LDA #$52
    STA $CGDATA
    STZ $16DD
    JSR $&code_0192C6
    LDA #$00
    STA $BG3HOFS
    STA $BG3HOFS
    LDA #$00
    STA $INIDISP
    LDA #$F2
    STA $1700
    JSL $@audio_service.Bank04_Thunk_8004
    LDA #$01
    STA $1700
    LDA #$27
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    JSL $@engine_core.code_000003
    LDA #$0F
    STA $INIDISP
    RTS 
}

code_0191C3 {
    LDA $5D
    BEQ loc_0191F4
    STZ $5D
    LDA #$08
    TRB $04
    LDA #$C0
    STA $09
    LDX $1F
    STX $0A
    LDA #$01
    STA $DMAP3
    LDA #$18
    STA $BBAD3
    LDY #$2B50
    STY $A1T3L
    LDA #$7F
    STA $A1B3
    LDX #$0040
    STX $DAS3L
    LDA #$08
    TSB $04

  loc_0191F4:
    JSL $@engine_core.code_000003
    DEC $69
    BNE loc_019219
    LDA $@title_f0c0_block.title_data_f0c0
    STA $69
    LDX $5F
    INX 
    STX $5F
    LDA $5F
    STA $BG3VOFS
    LDA $60
    STA $BG3VOFS
    LDA $5F
    AND #$07
    BNE loc_01921A
    INC $5D

  loc_019219:
    RTS 

  loc_01921A:
    STZ $5D
    RTS 
}

code_01921D {
    LDA $5D
    BEQ loc_019219
    LDY #$0000
    LDX $1C
    DEC $5E
    BNE loc_0192A2
    INC $5E
    LDA $7C
    BNE loc_019294
    LDA $@title_f0c0_block.title_data_f0c0, X
    CMP #$FE
    BEQ loc_01928A

  loc_019238:
    LDA $@title_f0c0_block.title_data_f0c0, X
    BIT #$80
    BNE loc_01924C
    INX 
    STA [$22], Y
    INY 
    LDA $16DD
    STA [$22], Y
    INY 
    BRA loc_019238

  loc_01924C:
    CMP #$FE
    BEQ loc_019288
    INX 
    CMP #$FF
    BEQ loc_0192A2
    CMP #$FD
    BEQ loc_01929E
    CMP #$FC
    BEQ loc_01927F
    CMP #$FB
    BEQ loc_0192CC
    CMP #$FA
    BEQ loc_019278
    AND #$7F

  loc_019267:
    PHA 
    LDA #$FF
    STA [$22], Y
    INY 
    LDA #$00
    STA [$22], Y
    INY 
    PLA 
    DEC 
    BNE loc_019267
    BRA loc_019238

  loc_019278:
    LDA #$04
    STA $16DD
    BRA loc_019238

  loc_01927F:
    LDA $@title_f0c0_block.title_data_f0c0, X
    STA $5E
    INX 
    BRA loc_0192A2

  loc_019288:
    STX $1C

  loc_01928A:
    INC $7C
    LDA $@title_f0c0_block.title_data_f0c0+1, X
    STA $7D
    BRA code_0192A7

  loc_019294:
    DEC $7D
    BNE code_0192A7
    LDA #$FF
    STA $7D
    BRA code_0192A7

  loc_01929E:
    LDA #$02
    STA $5E

  loc_0192A2:
    STZ $16DD
    STX $1C

  code_0192A7:
    LDA #$FF
    STA [$22], Y
    INY 
    LDA #$00
    STA [$22], Y
    INY 
    CPY #$0040
    BNE code_0192A7
    REP #$20
    LDA $1F
    CLC 
    ADC #$0020
    AND #$57FF
    STA $1F
    SEP #$20
    RTS 
}

code_0192C6 {
    LDY #$0000
    JMP $&code_0192A7

  loc_0192CC:
    LDA $@title_f0c0_block.title_data_f0c0, X
    INX 

  loc_0192D1:
    JSL $@engine_core.code_000003
    JSL $@engine_core.code_000003
    JSL $@engine_core.code_000003
    JSL $@engine_core.code_000003
    DEC 
    BNE loc_0192D1
    BRA loc_0192A2
}

code_0192E6 {
    REP #$20
    LDA #$0030
    STA $1C
    LDX #$0000

  loc_0192F0:
    LDA #$FFFF
    STA $7F2B50, X
    TXA 
    CLC 
    ADC #$0010
    TAX 
    DEC $1C
    BNE loc_0192F0
    SEP #$20
    RTS 
}

code_019304 {
    LDA $2E
    BEQ loc_019327
    DEC $2E
    BNE loc_019327

  loc_01930C:
    LDX $7A
    LDA $@bank03_data_9df3.data_03B18F, X
    CMP #$FF
    BEQ loc_019325
    CMP #$80
    BNE loc_019328
    INX 
    LDA $@bank03_data_9df3.data_03B18F, X
    STA $2E
    INX 
    STX $7A
    RTS 

  loc_019325:
    STZ $2E

  loc_019327:
    RTS 

  loc_019328:
    INX 
    STX $7A
    JSR $&code_019372
    BRA loc_01930C
}

code_019330 {
    LDA $2E
    BEQ loc_019352
    LDA #$32
    STA $08
    LDA #$00
    STA $07
    JSL $@engine_core.code_000018
    CMP #$04
    BCS loc_019352
    LDA #$11
    STA $08
    LDA #$0B
    STA $07
    JSL $@engine_core.code_000018
    BRA loc_019353

  loc_019352:
    RTS 

  loc_019353:
    JSR $&code_019372
    CPY #$0000
    BEQ loc_019352
    LDA #$F3
    STA $08
    LDA #$0D
    STA $07
    JSL $@engine_core.code_000018
    STA $7F2B49, X
    LDA #$00
    STA $7F2B4A, X
    RTS 
}

code_019372 {
    PHA 
    LDA #$30
    STA $1C
    LDX #$0000

  loc_01937A:
    LDA $7F2B50, X
    CMP #$FF
    BEQ loc_019395
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $1C
    BNE loc_01937A
    PLA 
    LDY #$0000
    RTS 

  loc_019395:
    PLA 
    REP #$20
    AND #$00FF
    ASL 
    STA $32
    ASL 
    ASL 
    CLC 
    ADC $32
    CLC 
    ADC #$&bank03_data_9df3.data_03B18F+2E
    STA $1C
    SEP #$20
    LDA #$^bank03_data_9df3.data_03B18F
    STA $1E
    LDY #$0008
    LDA [$1C], Y
    CLC 
    ADC $31
    LDY #$0000
    CMP #$80
    BCS loc_0193D3
    STA $31

  loc_0193C0:
    LDA [$1C], Y
    STA $7F2B50, X
    INY 
    INX 
    CPY #$000A
    BNE loc_0193C0
    LDA #$01
    STA $7F2B50, X

  loc_0193D3:
    RTS 
}

code_0193D4 {
    LDA #$30
    STA $1C
    LDX #$0000

  loc_0193DB:
    LDA $7F2B50, X
    CMP #$FF
    BEQ loc_0193E6
    JSR $&code_0195CB

  loc_0193E6:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $1C
    BNE loc_0193DB
    RTS 
}

code_0193F5 {
    REP #$20
    LDA #$F000
    STA $001A00
    LDA #$0000
    STA $001A02
    LDX #$1A00
    LDY #$1A04
    LDA #$015B
    PHB 
    MVN #$00, #$00
    PLB 
    LDX #$1C00
    LDA #$0000

  loc_019419:
    STA $L_party_record0_name_lo, X
    INX 
    INX 
    CPX #$1C16
    BCC loc_019419
    LDA #$0000
    STA $28
    SEP #$20
    BRA loc_019466
}

code_01942D {
    LDA $67
    BNE loc_019486
    REP #$20
    LDA #$F000
    STA $001A00
    LDA #$0000
    STA $001A02
    LDX #$1A00
    LDY #$1A04
    LDA #$01FB
    PHB 
    MVN #$00, #$00
    PLB 
    LDX #$1C00
    LDA #$0000

  loc_019455:
    STA $L_party_record0_name_lo, X
    INX 
    INX 
    CPX #$1C20
    BCC loc_019455
    SEP #$20
    STZ $28
    STZ $29

  loc_019466:
    LDA #$30
    STA $1C
    LDX #$0000

  loc_01946D:
    LDA $7F2B50, X
    CMP #$FF
    BEQ loc_019478
    JSR $&code_019487

  loc_019478:
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $1C
    BNE loc_01946D

  loc_019486:
    RTS 
}

code_019487 {
    LDA $7F2B53, X
    STA $1F
    LDA $7F2B54, X
    STA $20
    LDA #$03
    STA $24
    REP #$20
    LDA $7F2B55, X
    STA $22
    LDA $7F2B57, X
    AND #$00FF
    TAY 
    LDA [$22], Y
    STA $36
    INY 
    INY 
    LDA [$22], Y
    CMP #$FFFE
    BNE loc_0194BD
    SEP #$20
    LDA #$FF
    STA $7F2B50, X
    RTS 

  loc_0194BD:
    PHA 
    INY 
    INY 
    INY 
    INY 
    LDA [$22], Y
    CMP #$FFFF
    BNE loc_0194CC
    LDY #$0002

  loc_0194CC:
    DEY 
    DEY 
    TYA 
    SEP #$20
    PHA 
    LDA $7F2B5A, X
    DEC 
    STA $7F2B5A, X
    BEQ loc_0194E0
    PLA 
    BRA loc_0194E5

  loc_0194E0:
    PLA 
    STA $7F2B57, X

  loc_0194E5:
    LDA $7F2B59, X
    STA $34
    REP #$20
    PLA 
    PHX 
    TAX 
    LDA #$1A00
    STA $25
    SEP #$20
    LDA #$00
    STA $27
    LDY $28
    LDA $030000, X
    STA $2B
    INX 
    LDA $36
    BNE loc_019572
    LDA $030000, X
    INX 

  loc_01950D:
    PHA 
    LDA $030000, X
    INX 
    CLC 
    ADC $1F
    BCC loc_01951E
    INY 
    INX 
    LDA #$F0
    BRA loc_01954B

  loc_01951E:
    STA [$25], Y
    INY 
    LDA $34
    BEQ loc_019539
    LDA $030000, X
    INX 
    CLC 
    ADC $20
    CMP #$A0
    BCC loc_01954B
    CMP #$F0
    BCS loc_01954B
    LDA #$F0
    BRA loc_01954B

  loc_019539:
    LDA $030000, X
    INX 
    CLC 
    ADC $20
    CMP #$60
    BCC loc_019549
    CMP #$E0
    BCC loc_01954B

  loc_019549:
    LDA #$F0

  loc_01954B:
    STA [$25], Y
    INY 
    LDA $030000, X
    STA [$25], Y
    INX 
    INY 
    LDA $030000, X
    STA [$25], Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_01950D

  loc_019562:
    PLX 
    LDA $7F2B5A, X
    BNE loc_01956F
    LDA $2B
    STA $7F2B5A, X

  loc_01956F:
    STY $28
    RTS 

  loc_019572:
    LDA $030000, X
    INX 

  loc_019577:
    PHA 
    LDA $030000, X
    EOR #$FF
    INC 
    INX 
    CLC 
    ADC $1F
    STA [$25], Y
    INY 
    LDA $34
    BEQ loc_01959E
    LDA $030000, X
    INX 
    CLC 
    ADC $20
    CMP #$A0
    BCC loc_0195B0
    CMP #$F0
    BCS loc_0195B0
    LDA #$F0
    BRA loc_0195B0

  loc_01959E:
    LDA $030000, X
    INX 
    CLC 
    ADC $20
    CMP #$60
    BCC loc_0195AE
    CMP #$E0
    BCC loc_0195B0

  loc_0195AE:
    LDA #$F0

  loc_0195B0:
    STA [$25], Y
    INY 
    LDA $030000, X
    STA [$25], Y
    INX 
    INY 
    LDA $030000, X
    EOR #$40
    STA [$25], Y
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_019577
    BRA loc_019562
}

code_0195CB {
    LDA $7F2B50, X
    DEC 
    STA $7F2B50, X
    AND #$0F
    BNE loc_01962D
    LDA $7F2B50, X
    AND #$F0
    STA $1F
    LSR 
    LSR 
    LSR 
    LSR 
    ORA $1F
    STA $7F2B50, X
    LDA $7F2B51, X
    CLC 
    ADC $7F2B53, X
    STA $7F2B53, X
    CLC 
    ADC #$08
    CMP #$10
    BCC loc_01963F
    LDA $7F2B52, X
    CLC 
    ADC $7F2B54, X
    STA $7F2B54, X
    XBA 
    LDA $7F2B52, X
    BPL loc_01962E
    XBA 
    CMP #$90
    BCC loc_019623
    CMP #$A0
    BCS loc_019623
    XBA 
    LDA $7F2B59, X
    BNE loc_01963F
    XBA 

  loc_019623:
    CMP #$60
    BCS loc_01962D
    LDA #$01
    STA $7F2B59, X

  loc_01962D:
    RTS 

  loc_01962E:
    XBA 
    CMP #$60
    BCC loc_01962D
    XBA 
    LDA #$00
    STA $7F2B59, X
    XBA 
    CMP #$E0
    BCC loc_01962D

  loc_01963F:
    LDA $31
    SEC 
    SBC $7F2B58, X
    STA $31
    LDA #$FF
    STA $7F2B50, X
    RTS 
}

code_01964F {
    LDY #$000D
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@field_map_tables.single_tile_blocks, X
    AND #$007F
    XBA 
    ASL 
    BPL loc_01966A
    LDY #$000E
    AND #$7E00

  loc_01966A:
    ORA #$8000
    STA $38
    TYA 
    SEP #$20
    STA $3A
    REP #$20
    LDY #$0000

  loc_019679:
    LDA [$38], Y
    STA $VMDATAL
    INY 
    INY 
    CPY #$0200
    BNE loc_019679
    SEP #$20
    RTS 
}

code_019688 {
    LDA $6B
    CMP #$FF
    BEQ loc_0196E6
    DEC $6B
    BNE loc_0196E6
    LDA #$0A
    STA $6B
    REP #$20
    LDA $76
    CMP #$00D0
    BEQ loc_0196DE
    DEC 
    STA $76
    CMP #$0100
    BCS loc_0196E4
    SEP #$20
    LDX #$0000
    LDY #$0160
    LDA #$B7
    STA $5F

  loc_0196B3:
    LDA $@bank03_data_9df3.data_03B589, X
    CLC 
    ADC $76
    BCS loc_0196E7
    STA $1A00, Y
    INY 
    INX 
    LDA $@bank03_data_9df3.data_03B589, X
    STA $1A00, Y
    INY 
    INX 
    LDA $5F
    STA $1A00, Y
    INY 
    LDA #$21
    STA $1A00, Y
    INY 

  loc_0196D6:
    INC $5F
    CPY #$0188
    BCC loc_0196B3
    RTS 

  loc_0196DE:
    SEP #$20
    LDA #$FF
    STA $6B

  loc_0196E4:
    SEP #$20

  loc_0196E6:
    RTS 

  loc_0196E7:
    INY 
    INY 
    INY 
    INY 
    INX 
    INX 
    BRA loc_0196D6
}

code_0196EF {
    LDA $6A
    CMP #$FF
    BEQ loc_01971E
    DEC $6A
    BNE loc_01971E
    LDA #$0A
    STA $6A
    REP #$20
    INC $4E
    SEP #$20
    LDA $4E
    STA $BG1HOFS
    LDA $4F
    STA $BG1HOFS
    REP #$20
    LDA $4E
    CMP #$0100
    BNE loc_01971C
    SEP #$20
    LDA #$FF
    STA $6A

  loc_01971C:
    SEP #$20

  loc_01971E:
    RTS 
}

code_01971F {
    LDX $7C
    DEX 
    STX $7C
    BNE loc_019753
    INX 
    STX $7C
    LDA $69
    CMP #$FF
    BEQ loc_019753
    DEC $69
    BNE loc_019753
    LDA #$08
    STA $69
    REP #$20
    DEC $4B
    SEP #$20
    LDA $4B
    STA $BG2HOFS
    LDA $4C
    STA $BG2HOFS
    JSR $&code_019754
    LDA $4B
    ORA $4C
    BNE loc_019753
    DEC 
    STA $69

  loc_019753:
    RTS 
}

code_019754 {
    LDA #$04
    STA $5E
    LDX #$01A0
    STX $3E
    LDY #$000A
    LDA $119D
    LDX #$0000

  loc_019766:
    PHA 
    PHY 
    PHX 
    LDA $party_record0_name_lo, Y
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@field_map_tables.single_tile_blocks, X
    PLX 
    ASL 
    XBA 
    STA $3C
    SEP #$20
    LDA $3C
    ASL 
    AND #$0E
    STA $39
    LDA $3C
    LSR 
    LSR 
    AND #$0E
    STA $38
    JSR $&code_0197AA
    REP #$20
    PLA 
    CLC 
    ADC #$0080
    TAY 
    SEP #$20
    LDA $5E
    AND #$F0
    CLC 
    ADC #$10
    ORA #$04
    STA $5E
    PLA 
    DEC 
    BNE loc_019766
    RTS 
}

code_0197AA {
    LDY $3E
    STZ $5D
    JSR $&code_0197D3
    JSR $&code_0197D3
    LDA $39
    STA $38
    JSR $&code_0197D3
    JSR $&code_0197D3
    STY $3E
    REP #$20
    TYA 
    LSR 
    LSR 
    LSR 
    LSR 
    DEC 
    TAY 
    SEP #$20
    LDA $5D
    EOR #$FF
    STA $1C00, Y
    RTS 
}

code_0197D3 {
    LDA $@bank03_data_9df3.data_03B59D, X
    SEC 
    SBC $4B
    ROR $5D
    SEC 
    ROR $5D
    STA $1A00, Y
    INY 
    INX 
    LDA $@bank03_data_9df3.data_03B59D, X
    STA $1A00, Y
    INY 
    INX 
    LDA $5E
    INC $5E
    STA $1A00, Y
    INY 
    LDA #$30
    ORA $38
    STA $1A00, Y
    INY 
    RTS 
}

code_0197FE {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$02
    STA $16BD
    JSL $@engine_core.code_000024
    JSL $@engine_core.Bank00_EntryJumps
    LDA #$09
    STA $BGMODE
    LDA #$41
    STA $BG1SC
    LDA #$49
    STA $BG2SC
    LDA #$50
    STA $BG3SC
    LDA #$02
    STA $CGWSEL
    LDA #$3F
    STA $CGADSUB
    LDA #$E0
    STA $COLDATA
    LDA #$04
    STA $TM
    LDA #$13
    STA $TS
    LDA #$00
    STA $BG1HOFS
    STA $BG1HOFS
    STA $BG2HOFS
    INC 
    STA $BG2HOFS
    STZ $120F
    LDA #$80
    STA $VMAIN
    JSR $&code_0188F0
    JSR $&code_019DE0
    LDA #$08
    STA $69
    LDA #$0A
    STA $6A
    LDA #$0A
    STA $6B
    LDA #$B4
    STA $7E
    STZ $7F
    STZ $67
    REP #$20
    LDA #$0600
    STA $7C
    LDA #$0080
    STA $4B
    STZ $4E
    LDA #$01D0
    STA $76
    JSR $&code_019C2E
    LDX #$2000
    STX $VMADDL
    LDX #$0000

  loc_019891:
    LDA $@title_map_df80, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$0080
    BCC loc_019891
    LDX #$4800
    STX $VMADDL
    LDX #$0800
    LDA #$0000
    JSR $&code_018D00
    LDX #$4000
    STX $VMADDL
    LDX #$0800
    LDA #$15FF
    JSR $&code_018D00
    LDX #$4380
    STX $VMADDL
    LDX #$0032
    LDA #$0000
    JSR $&code_018D00
    LDX #$4780
    STX $VMADDL
    LDX #$0032
    LDA #$0000
    JSR $&code_018D00
    LDA #$0012
    STA $6F
    LDY #$4940
    LDX #$0000

  loc_0198E6:
    PHY 
    STY $VMADDL
    LDA #$0010
    STA $72

  loc_0198EF:
    LDA $@title_map_f9c0, X
    ORA #$2000
    STA $VMDATAL
    INX 
    INX 
    DEC $72
    BNE loc_0198EF
    PLA 
    CLC 
    ADC #$0020
    TAY 
    DEC $6F
    BNE loc_0198E6
    LDX #$0000
    LDY #$4000
    LDA #$001C
    JSR $&code_019C5D
    LDX #$0000
    LDY #$4400
    LDA #$001C
    JSR $&code_019C5D
    LDY #$41E0
    LDX #$0000

  loc_019927:
    STY $VMADDL
    LDA $@bank1f_tiles_fc80, X
    BEQ loc_019933
    STA $VMDATAL

  loc_019933:
    INY 
    INX 
    INX 
    CPX #$0340
    BCC loc_019927
    LDX #$5000
    STX $VMADDL
    LDX #$0800
    LDA #$0000
    JSR $&code_018D00
    LDY #$51C0
    STY $VMADDL
    SEP #$20
    LDX #$0000

  loc_019955:
    LDA $@title_fde0_block.title_data_fde0, X
    AND #$0F
    STA $VMDATAL
    LDA $@title_fde0_block.title_data_fde0, X
    AND #$C0
    ORA #$04
    STA $VMDATAH
    INX 
    CPX #$01C0
    BCC loc_019955
    JSR $&code_0190D4
    LDA #$00
    STA $CGADD
    JSR $&code_019C27
    LDA #$80
    STA $VMAIN
    LDX #$6000
    STX $VMADDL
    LDA $119D
    LDX #$000A

  loc_01998B:
    PHA 
    PHX 
    LDA $L_party_record0_name_lo, X
    JSR $&code_01964F
    REP #$20
    PLA 
    CLC 
    ADC #$0080
    TAX 
    SEP #$20
    PLA 
    DEC 
    BNE loc_01998B
    JSL $@engine_core.code_000024
    INC $2E
    LDA #$28
    STA $31
    JSR $&code_0192E6
    LDA #$40
    STA $16CF
    JSR $&code_019C8D
    JSR $&code_019CF5
    LDA #$03
    STA $16BD
    JSL $@engine_core.code_000003
    LDA #$00
    STA $INIDISP
    JSL $@engine_core.code_000003
    RTS 
}

code_0199CD {
    LDA #$02
    TRB $05
    LDA #$43
    STA $DMAP1
    LDA #$11
    STA $BBAD1
    LDX #$0200
    STX $A1T1L
    LDA #$7F
    STA $A1B1
    STA $DASB1
    LDA #$02
    TSB $05
    RTL 
}

code_0199EE {
    LDA $16D8
    JSR $&code_019A3E
    LDA $16D8
    BIT #$80
    BNE loc_019A07
    INC 
    CMP #$20
    BNE loc_019A02
    LDA #$9F

  loc_019A02:
    STA $16D8
    BRA loc_019A11

  loc_019A07:
    DEC 
    CMP #$7F
    BNE loc_019A0E
    LDA #$00

  loc_019A0E:
    STA $16D8

  loc_019A11:
    RTS 
}

code_019A12 {
    LDA #$E4
    STA $7F0200
    LDA #$08
    STA $7F0201
    LDA #$02
    STA $7F0202
    LDA #$FC
    STA $7F0203
    LDA #$6C
    STA $7F0204
    LDA #$02
    STA $7F0205
    LDA #$00
    STA $7F0206
    LDA #$00
}

code_019A3E {
    PHX 
    PHY 
    LDX #$0000
    BIT #$80
    BEQ loc_019A5A
    ORA #$E0

  loc_019A49:
    STA $7F0208, X
    CMP #$E0
    BEQ loc_019A5A
    DEC 
    INX 
    CPX #$007C
    BCC loc_019A49
    BRA loc_019A6B

  loc_019A5A:
    ORA #$E0

  loc_019A5C:
    STA $7F0208, X
    CMP #$FF
    BEQ loc_019A49
    INC 
    INX 
    CPX #$007C
    BCC loc_019A5C

  loc_019A6B:
    PLY 
    PLX 
    RTS 
}

code_019A6E {
    LDA #$02
    TRB $05
    LDA #$40
    STA $DMAP1
    LDA #$32
    STA $BBAD1
    LDX #$0200
    STX $A1T1L
    LDA #$7F
    STA $A1B1
    STA $DASB1
    LDA #$02
    TSB $05
    RTL 
}

code_019A8F {
    JSL $@engine_core.code_000003
    LDA #$80
    STA $INIDISP
    LDA #$02
    STA $CGWSEL
    LDA #$13
    STA $CGADSUB
    LDA #$EC
    STA $COLDATA
    LDA #$13
    STA $TM
    LDA #$04
    STA $TS
    LDA #$02
    STA $16BD
    LDA #$00
    STA $BG3VOFS
    STA $BG3VOFS
    LDA #$02
    STA $16BD
    LDA #$80
    STA $VMAIN
    LDX #$2000
    STX $VMADDL
    LDX #$0000

  loc_019AD1:
    LDA $@title_tiles_c000, X
    ORA $@title_tiles_c000+1, X
    ORA $@title_tiles_c000+10, X
    ORA $@title_tiles_c000+11, X
    STA $VMDATAL
    LDA #$00
    STA $VMDATAH
    INX 
    INX 
    TXA 
    AND #$0F
    BNE loc_019AD1
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    CPX #$1400
    BCC loc_019AD1
    LDX #$0160
    LDA #$29

  loc_019B04:
    STA $1A03, X
    INX 
    INX 
    INX 
    INX 
    CPX #$0188
    BCC loc_019B04
    REP #$20
    LDX #$5000
    STX $VMADDL
    LDX #$0800
    LDA #$0000
    JSR $&code_018D00
    JSR $&code_019BC3
    LDX #$0000
    LDA #$F000
    LDY #$00B0

  loc_019B2D:
    STA $1A00, X
    INX 
    INX 
    DEY 
    BNE loc_019B2D
    LDX #$01A0
    LDY #$0030

  loc_019B3B:
    STA $1A00, X
    INX 
    INX 
    DEY 
    BNE loc_019B3B
    LDA #$6000
    STA $VMADDL
    LDX #$0000

  loc_019B4C:
    LDA $@title_tiles_c000, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$1400
    BNE loc_019B4C
    SEP #$20
    JSR $&code_0190D4
    LDA #$C0
    STA $CGADD
    LDX #$0000

  loc_019B67:
    LDA $@bank15_palette_c840, X
    STA $CGDATA
    INX 
    CPX #$0080
    BCC loc_019B67
    LDA #$00
    STA $CGADD
    JSR $&code_019C1B
    LDA #$80
    STA $CGADD
    LDX #$0000

  loc_019B84:
    LDA $@title_dc80_block.title_data_dc80, X
    STA $CGDATA
    INX 
    CPX #$0080
    BCC loc_019B84
    LDA #$A1
    STA $CGADD
    LDA #$0F
    STA $CGDATA
    LDA #$73
    STA $CGDATA
    LDA #$00
    STA $CGDATA
    STA $CGDATA
    JSL $@engine_core.code_000003
    LDA #$00
    STA $INIDISP
    JSL $@engine_core.code_000003
    RTS 
}
---------------------------------------------

binary_019BB6 [
  #76   ;00
  #00   ;01
  #74   ;02
  #75   ;03
  #75   ;04
  #88   ;05
  #00   ;06
  #77   ;07
  #78   ;08
  #79   ;09
  #7A   ;0A
  #7B   ;0B
  #7C   ;0C
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_019BC3 {
    LDX #$5100
    STX $VMADDL
    LDX #$0000

  loc_019BCC:
    LDA $@title_map_d400, X
    AND #$C3FF
    ORA #$2000
    STA $VMDATAL
    INX 
    INX 
    CPX #$0300
    BCC loc_019BCC
    RTS 
}

code_019BE1 {
    LDX #$2000
    STX $VMADDL
    LDX #$0000

  loc_019BEA:
    LDA $@title_tiles_c000, X
    ORA $@title_tiles_c000+1, X
    ORA $@title_tiles_c000+10, X
    ORA $@title_tiles_c000+11, X
    EOR #$FF
    STA $VMDATAL
    LDA #$00
    STA $VMDATAH
    INX 
    INX 
    TXA 
    AND #$0F
    BNE loc_019BEA
    REP #$20
    TXA 
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    CPX #$1400
    BCC loc_019BEA
    RTS 
}

code_019C1B {
    STA $CGDATA
    STA $CGDATA
}

code_019C21 {
    STA $CGDATA
    STA $CGDATA
}

code_019C27 {
    STA $CGDATA
    STA $CGDATA
    RTS 
}

code_019C2E {
    LDX #$0000
    STX $VMADDL
    LDX #$0000

  loc_019C37:
    LDA $@bank1f_tiles_c000, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$3900
    BCC loc_019C37
    LDX #$6000
    STX $VMADDL
    LDX #$0000

  loc_019C4E:
    LDA $@bank1f_tiles_c000, X
    STA $VMDATAL
    INX 
    INX 
    CPX #$3900
    BCC loc_019C4E
    RTS 
}

code_019C5D {
    STY $VMADDL
    STA $41

  loc_019C62:
    LDA #$0006
    STA $44
    LDY #$0020
    PHX 

  loc_019C6B:
    LDA $@title_map_fc00, X
    STA $VMDATAL
    INX 
    INX 
    DEC $44
    BNE loc_019C7F
    LDA #$0006
    STA $44
    PLX 
    PHX 

  loc_019C7F:
    DEY 
    BNE loc_019C6B
    PLA 
    CLC 
    ADC #$000C
    TAX 
    DEC $41
    BNE loc_019C62
    RTS 
}

code_019C8D {
    LDA #$00
    STA $CGADD
    LDX #$0000
    LDY #$0100

  loc_019C98:
    LDA $CGDATAREAD
    XBA 
    LDA $CGDATAREAD
    XBA 
    REP #$20
    PHA 
    STA $7F1B48, X
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $7F1B49, X
    PLA 
    SEP #$20
    XBA 
    LSR 
    LSR 
    AND #$1F
    STA $7F1B4A, X
    LDA $7F1B48, X
    AND #$1F
    STA $7F1B48, X
    LDA $7F1B49, X
    AND #$1F
    STA $7F1B49, X
    INX 
    INX 
    INX 
    DEY 
    BNE loc_019C98
    RTS 
}

code_019CD7 {
    LDA $7D
    CMP #$FF
    BEQ loc_019CF4
    DEC $7D
    BNE loc_019CF4
    LDA #$02
    STA $7D
    LDA $16CF
    DEC 
    STA $16CF
    BNE code_019CF5
    LDA #$FF
    STA $7D
    BRA code_019CF5

  loc_019CF4:
    RTS 
}

code_019CF5 {
    LDX #$000C

  loc_019CF8:
    LDA $7F1B48, X
    STA $M7A
    LDA #$00
    STA $M7A
    LDA $16CF
    STA $M7B
    STA $M7B
    REP #$20
    LDA $MPYL
    ASL 
    ASL 
    XBA 
    SEP #$20
    STA $7F2148, X
    INX 
    CPX #$0018
    BNE loc_019CF8
    LDY #$0008
    LDX #$000C

  loc_019D27:
    PHX 
    LDA $7F214A, X
    ASL 
    ASL 
    STA $16D2
    LDA $7F2148, X
    STA $16D1
    REP #$20
    LDA $7F2149, X
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ORA $16D1
    TYX 
    STA $7F1F48, X
    SEP #$20
    PLX 
    INX 
    INX 
    INX 
    INY 
    INY 
    CPY #$0010
    BNE loc_019D27
    LDA #$80
    TRB $04
    LDA #$20
    STA $16C8
    LDA #$04
    STA $16C9
    LDA #$00
    STA $DMAP7
    LDA #$22
    STA $BBAD7
    LDY #$1F50
    STY $A1T7L
    LDA #$7F
    STA $A1B7
    LDX #$0008
    STX $DAS7L
    LDA #$80
    TSB $04
    RTS 
}

code_019D89 {
    LDY #$0000
    LDX #$0000

  loc_019D8F:
    LDA $7F0B48, X
    CMP #$FF
    BEQ loc_019DAB
    DEC 
    STA $7F0B48, X
    BNE loc_019DAB
    LDA $7F0B49, X
    STA $7F0B48, X
    JSR $&code_019DC0
    BRA loc_019DB6

  loc_019DAB:
    REP #$20
    TYA 
    CLC 
    ADC $7F0B4A, X
    TAY 
    SEP #$20

  loc_019DB6:
    INX 
    INX 
    INX 
    INX 
    CPY #$0380
    BCC loc_019D8F
    RTS 
}

code_019DC0 {
    PHX 
    REP #$20
    LDA $7F0B4A, X
    TYX 
    LSR 
    LSR 
    TAY 
    LDA $7F0200, X
    INC 

  loc_019DD0:
    STA $7F0200, X
    INX 
    INX 
    INX 
    INX 
    DEY 
    BNE loc_019DD0
    TXY 
    SEP #$20
    PLX 
    RTS 
}

code_019DE0 {
    LDY #$0028
    LDX #$0000

  loc_019DE6:
    LDA $@bank03_data_9df3.data_03B000, X
    STA $7F0B48, X
    INX 
    DEY 
    BNE loc_019DE6
    RTS 
}