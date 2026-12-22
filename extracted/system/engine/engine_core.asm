; Module (Phase 9, scripts/import/code-modules.mjs): boot, reset, NMI, IRQ, the VRAM DMA service and the shared bank-0 helpers (157 outside users).
---------------------------------------------

?BANK 00

?INCLUDE 'audio_service'
?INCLUDE 'bank01_entry'
?INCLUDE 'bank02_entry'
?INCLUDE 'bank03_data_9df3'
?INCLUDE 'bank03_slots_8000'
?INCLUDE 'bank03_slots_b800'
?INCLUDE 'command_pool_bank1c'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_objects'
?INCLUDE 'event_interpreter'
?INCLUDE 'event_scripts'
?INCLUDE 'map_screen'
?INCLUDE 'module_00_B938'
?INCLUDE 'module_00_C708'
?INCLUDE 'name_tables'
?INCLUDE 'pool_index_1a1b'
?INCLUDE 'sprite_windows'
?INCLUDE 'world_map_tables'

!party_record0_name_lo          0000
!L_party_record0_name_lo        000000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_sex_hand         000B
!party_record0_status_flags     000C
!L_script_pageSel               001300
!party_record0_state_gate       0014
!party_inventory_slot_1         101D
!region_unlock_word             109D
!script_pageSel                 1300
!script_cellValue               1373
!script_cellOffset              1374
!script_cellAlt                 1375
!script_cellSpan                1376
!map_number                     1681
!INIDISP                        2100
!OBJSEL                         2101
!OAMADDL                        2102
!OAMADDH                        2103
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
!BG2VOFS                        2110
!BG3HOFS                        2111
!BG3VOFS                        2112
!BG4HOFS                        2113
!BG4VOFS                        2114
!VMAIN                          2115
!VMADDL                         2116
!VMADDH                         2117
!VMDATAL                        2118
!M7SEL                          211A
!M7A                            211B
!M7B                            211C
!M7C                            211D
!M7D                            211E
!M7X                            211F
!M7Y                            2120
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
!SETINI                         2133
!SLHV                           2137
!OPHCT                          213C
!OPVCT                          213D
!STAT78                         213F
!JOYSER0                        4016
!NMITIMEN                       4200
!WRIO                           4201
!WRMPYA                         4202
!WRMPYB                         4203
!WRDIVL                         4204
!WRDIVH                         4205
!WRDIVB                         4206
!HTIMEL                         4207
!HTIMEH                         4208
!VTIMEL                         4209
!VTIMEH                         420A
!MDMAEN                         420B
!HDMAEN                         420C
!MEMSEL                         420D
!RDNMI                          4210
!HVBJOY                         4212
!RDMPYL                         4216
!JOY1L                          4218
!JOY2L                          421A
!DMAP0                          4300
!BBAD0                          4301
!A1T0L                          4302
!A1B0                           4304
!DASB0                          4307
!DMAP1                          4310
!BBAD1                          4311
!A1T1L                          4312
!A1B1                           4314
!DASB1                          4317
!DMAP5                          4350
!A1T5L                          4352
!A1B5                           4354
!DAS5H                          4356
!A2A5L                          4358
!NLTR5                          435A
!DMAP6                          4360
!BBAD6                          4361
!A1T6L                          4362
!A1B6                           4364
!DAS6L                          4365
!DMAP7                          4370
!BBAD7                          4371
!A1T7L                          4372
!A1B7                           4374
!DAS7L                          4375

---------------------------------------------

; Bank $00 code span, $8000-$EE2F (file 0x000000-0x006E2F). 519 indexed routines (509 confirmed, 19 stubs) in disjoint body runs cover 25,243 of 28,207 bytes (89.5%); the remainder is data islands. Includes the dispatch windows at $8000 and $9800, the script interpreter and handler cluster, and the save/load path.
; rs1-baserom region `bank00_code` (code, partial): 0x00000..0x06E2F.

Bank00_EntryJumps {
    JMP $&code_000220
}

code_000003 {
    JMP $&code_0008F3
}

code_000006 {
    JMP $&code_000312
}

code_000009 {
    JMP $&code_0002F8
}

code_00000C {
    JMP $&code_000305
}

code_00000F {
    JMP $&code_0008B8
}

code_000012 {
    JMP $&code_000652
}

code_000015 {
    JMP $&code_000797
}

code_000018 {
    JMP $&code_00087B
}

code_00001B {
    JMP $&code_000888
}

code_00001E {
    JMP $&code_0001CB
}
---------------------------------------------

binary_000021 {
    JMP $&code_000964
}
---------------------------------------------

code_000024 {
    JMP $&Bank00_Thunk_897B
}

code_000027 {
    JMP $&Bank00_Thunk_897F
}

code_00002A {
    JMP $&Bank00_Thunk_8983
}
---------------------------------------------

binary_00002D {
    JMP $&Bank00_Thunk_8987
}
---------------------------------------------

code_000030 {
    JMP $&Bank00_Thunk_898B
}
---------------------------------------------

binary_000033 [
  #7B   ;00
  #FF   ;01
  #7F   ;02
  #FB   ;03
  #FF   ;04
  #FD   ;05
  #EF   ;06
  #AF   ;07
  #F7   ;08
  #FD   ;09
  #FF   ;0A
  #FF   ;0B
  #FF   ;0C
  #FF   ;0D
  #FE   ;0E
  #FF   ;0F
  #FD   ;10
  #FF   ;11
  #FB   ;12
  #FE   ;13
  #FF   ;14
  #F7   ;15
  #7F   ;16
  #73   ;17
  #F6   ;18
  #FF   ;19
  #DD   ;1A
  #FF   ;1B
  #FF   ;1C
  #BB   ;1D
  #7F   ;1E
  #EF   ;1F
  #7E   ;20
  #FF   ;21
  #FF   ;22
  #FF   ;23
  #FF   ;24
  #FD   ;25
  #6B   ;26
  #FB   ;27
  #FF   ;28
  #AF   ;29
  #7F   ;2A
  #DF   ;2B
  #FF   ;2C
  #FF   ;2D
  #FF   ;2E
  #FF   ;2F
  #EF   ;30
  #FF   ;31
  #CF   ;32
  #BE   ;33
  #FD   ;34
  #F7   ;35
  #D7   ;36
  #7F   ;37
  #FA   ;38
  #FF   ;39
  #FF   ;3A
  #7F   ;3B
  #FF   ;3C
  #ED   ;3D
  #7F   ;3E
  #7F   ;3F
  #FF   ;40
  #F7   ;41
  #FF   ;42
  #DF   ;43
  #FE   ;44
  #FF   ;45
  #FF   ;46
  #BF   ;47
  #F7   ;48
  #FB   ;49
  #FF   ;4A
  #FF   ;4B
  #FF   ;4C
  #FF   ;4D
  #7F   ;4E
  #FF   ;4F
  #FF   ;50
  #7D   ;51
  #BF   ;52
  #FE   ;53
  #FF   ;54
  #DE   ;55
  #FF   ;56
  #FE   ;57
  #BF   ;58
  #FE   ;59
  #AD   ;5A
  #FB   ;5B
  #FF   ;5C
  #FF   ;5D
  #FF   ;5E
  #FB   ;5F
  #F6   ;60
  #FF   ;61
  #FF   ;62
  #FF   ;63
  #C7   ;64
  #F2   ;65
  #6A   ;66
  #FF   ;67
  #D3   ;68
  #EF   ;69
  #BF   ;6A
  #FF   ;6B
  #FF   ;6C
  #FF   ;6D
  #DF   ;6E
  #FF   ;6F
  #FF   ;70
  #FF   ;71
  #9F   ;72
  #FF   ;73
  #FF   ;74
  #EF   ;75
  #FF   ;76
  #FA   ;77
  #7B   ;78
  #BF   ;79
  #F6   ;7A
  #FE   ;7B
  #BF   ;7C
  #FF   ;7D
  #FE   ;7E
  #FE   ;7F
  #FF   ;80
  #7F   ;81
  #FF   ;82
  #FF   ;83
  #9F   ;84
  #6F   ;85
  #4E   ;86
  #FB   ;87
  #EF   ;88
  #FF   ;89
  #BF   ;8A
  #FF   ;8B
  #F7   ;8C
  #FF   ;8D
  #FF   ;8E
  #FF   ;8F
  #FF   ;90
  #FF   ;91
  #FF   ;92
  #F7   ;93
  #B7   ;94
  #7F   ;95
  #65   ;96
  #FB   ;97
  #F7   ;98
  #FB   ;99
  #FF   ;9A
  #BF   ;9B
  #F7   ;9C
  #FF   ;9D
  #FF   ;9E
  #EF   ;9F
  #F7   ;A0
  #FF   ;A1
  #5D   ;A2
  #FF   ;A3
  #DF   ;A4
  #F7   ;A5
  #FE   ;A6
  #FF   ;A7
  #77   ;A8
  #BF   ;A9
  #FF   ;AA
  #EF   ;AB
  #FF   ;AC
  #FF   ;AD
  #BB   ;AE
  #DF   ;AF
  #7F   ;B0
  #FF   ;B1
  #FF   ;B2
  #3B   ;B3
  #75   ;B4
  #DE   ;B5
  #BF   ;B6
  #FD   ;B7
  #DF   ;B8
  #7E   ;B9
  #D5   ;BA
  #DE   ;BB
  #F7   ;BC
  #FF   ;BD
  #FF   ;BE
  #FD   ;BF
  #AF   ;C0
  #FB   ;C1
  #FB   ;C2
  #FF   ;C3
  #FF   ;C4
  #F7   ;C5
  #FF   ;C6
  #FF   ;C7
  #7F   ;C8
  #FB   ;C9
  #FB   ;CA
  #7D   ;CB
  #F7   ;CC
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

Bank00_BootInit_8100 {
    SEI 
    CLC 
    XCE 
    REP #$10
    SEP #$20
    LDX #$1F1F
    TXS 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSR $&Bank00_Init_813E
    JML $@bank03_slots_8000.Bank03_Slot_8006
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

emulation_reset_00811B {
    SEI 
    CLC 
    XCE 
    REP #$10
    SEP #$20
    LDA #$80
    STA $INIDISP
    LDX #$1F1F
    TXS 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    STZ $1700
    JSR $&Bank00_Init_813E
    JML $@bank03_slots_8000.Bank03_Slot_8003
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.11 Runtime memory: the record-1 stat block (formerly the battle counter)"; rs1-baserom RUNBOOK.md "Banks 4 and 9"; rs1-baserom RUNBOOK.md "The page-$13 work page"; rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields".

Bank00_Init_813E {
    STZ $19A0
    LDA #$08
    STA $1980
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $NMITIMEN
    LDA #$00
    STA $MEMSEL
    JSR $&code_00018A
    JSR $&Bank00_Init_831C
    JSR $&code_000413
    LDA $SLHV
    LDA $OPHCT
    STA $10
    LDX #$0E10
    STX $F5
    JSL $@code_000220
    LDA #$00
    STA $INIDISP
    PHD 
    PHB 
    PHP 
    JSL $@audio_service.Bank04_Thunk_8000
    PLP 
    PLB 
    PLD 
    LDA #$00
    STA $JOYSER0
    LDA #$81
    STA $NMITIMEN
    CLI 
    RTS 
}

code_00018A {
    PHY 
    PHX 
    REP #$20
    LDX #$0000

  GameOver_ClearBlock:
    LDA #$0000

  loc_000194:
    STA $L_party_record0_name_lo, X
    INX 
    INX 
    CPX #$1700
    BNE loc_000194
    STA $7F0000
    LDX #$0000
    LDY #$0002
    LDA #$FFFD
    PHB 
    MVN #$7F, #$7F
    PLB 
    LDX #$1800
    LDA #$0000

  loc_0001B7:
    STA $L_party_record0_name_lo, X
    INX 
    INX 
    CPX #$1A00
    BNE loc_0001B7
    SEP #$20
    LDA #$08
    STA $1980
    PLX 
    PLY 
}

code_0001CB {
    PHX 
    PHY 
    REP #$20
    LDA #$&map_screen.data_00F000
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

  loc_0001F1:
    STA $L_party_record0_name_lo, X
    INX 
    INX 
    CPX #$1C20
    BCC loc_0001F1
    LDX #$1A00
    LDY #$0708
    LDA #$021F
    PHB 
    MVN #$7F, #$00
    PLB 
    LDX #$1A00
    LDY #$0928
    LDA #$021F
    PHB 
    MVN #$7F, #$00
    PLB 
    SEP #$20
    PLY 
    PLX 
    STZ $12F4
    RTS 
}

code_000220 {
    PHP 
    PHA 
    LDA #$03
    STA $OBJSEL
    LDA #$31
    STA $BGMODE
    LDA #$40
    STA $BG1SC
    LDA #$44
    STA $BG2SC
    LDA #$53
    STA $BG3SC
    LDA #$30
    STA $BG4SC
    LDA #$00
    STA $BG12NBA
    LDA #$02
    STA $BG34NBA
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
    LDA #$22
    STA $W12SEL
    LDA #$20
    STA $W34SEL
    LDA #$02
    STA $WOBJSEL
    LDA #$01
    STA $WH0
    STA $WH2
    DEC 
    STA $WH1
    STA $WH3
    STA $WBGLOG
    STA $WOBJLOG
    STA $TS
    STA $TSW
    LDA #$17
    STA $TM
    LDA #$17
    STA $TMW
    LDA #$30
    STA $CGWSEL
    PLA 
    PLP 
    RTL 
}

code_0002AC {
    LDX $00
    BEQ loc_0002BF
    CPX $15
    BNE loc_0002C6
    LDA $17
    BNE loc_0002C3
    LDA #$08
    STA $17
    STX $02
    RTS 

  loc_0002BF:
    LDA #$00
    BRA loc_0002C8

  loc_0002C3:
    DEC $17
    RTS 

  loc_0002C6:
    LDA #$30

  loc_0002C8:
    STX $15
    STA $17
    STX $02
    RTS 
}

code_0002CF {
    LDA $HVBJOY
    BIT #$01
    BNE code_0002CF
    LDX $JOY1L
    STX $00
    LDX $JOY2L
    STX $13
    LDA $01
    AND $00
    AND #$30
    CMP #$30
    NOP 
    NOP 
    RTS 
}

Bank00_BootInit_82EB {
    LDA #$00
    STA $NMITIMEN
    LDA #$F0
    STA $1700
    JMP $&Bank00_BootInit_8100
}

code_0002F8 {
    LDA $001202
    PHA 
    LDA #$00
    STA $001202
    PLA 
    RTL 
}

code_000305 {
    LDA $001203
    PHA 
    LDA #$00
    STA $001203
    PLA 
    RTL 
}

code_000312 {
    PHA 
    REP #$20
    TXA 
    ASL 
    TAX 
    SEP #$20
    PLA 
    RTL 
}

Bank00_Init_831C {
    LDA #$63
    STA $OBJSEL
    LDA #$00
    STA $OAMADDL
    STA $OAMADDH
    LDA #$09
    STA $BGMODE
    LDA #$00
    STA $MOSAIC
    STA $BG1SC
    STA $BG2SC
    STA $BG3SC
    STA $BG4SC
    STA $BG12NBA
    STA $BG34NBA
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
    STA $BG4HOFS
    STA $BG4HOFS
    STA $BG4VOFS
    STA $BG4VOFS
    STA $VMAIN
    STA $VMADDL
    STA $VMADDH
    STA $M7SEL
    STA $M7A
    LDA #$01
    STA $M7A
    DEC 
    STA $M7B
    STA $M7B
    STA $M7C
    STA $M7C
    STA $M7D
    INC 
    STA $M7D
    DEC 
    STA $M7X
    STA $M7X
    STA $M7Y
    STA $M7Y
    STA $CGADD
    STA $W12SEL
    LDA #$03
    STA $W34SEL
    LDA #$00
    STA $WOBJSEL
    STA $WH0
    STA $WH1
    STA $WH2
    STA $WH3
    STA $WBGLOG
    STA $WOBJLOG
    STA $TMW
    STA $TSW
    STA $CGWSEL
    STA $CGADSUB
    LDA #$1F
    STA $TM
    STA $TS
    LDA #$C0
    STA $COLDATA
    LDA #$00
    STA $SETINI
    LDA #$FF
    STA $WRIO
    LDA #$00
    STA $WRMPYA
    STA $WRMPYB
    STA $WRDIVL
    STA $WRDIVH
    STA $WRDIVB
    STA $HTIMEL
    STA $HTIMEH
    STA $VTIMEL
    STA $VTIMEH
    STA $MDMAEN
    STA $HDMAEN
    RTS 
}

code_000413 {
    LDA #$80
    STA $VMAIN
    LDX #$5000
    STX $VMADDL
    REP #$20
    LDX #$1000
    LDA #$20FF

  loc_000426:
    STA $VMDATAL
    DEX 
    BNE loc_000426
    SEP #$20
    RTS 
}

code_00042F {
    LDA $F3
    BEQ loc_000439
    STZ $F3
    LDA $12
    BRA loc_000445

  loc_000439:
    LDA $0F
    BEQ loc_00045E
    INC $12
    LDA $12
    BIT #$0F
    BNE loc_00045E

  loc_000445:
    LDX #$0708
    AND #$10
    BEQ loc_00044F
    LDX #$0928

  loc_00044F:
    LDY #$1A00
    REP #$20
    LDA #$021F
    PHB 
    MVN #$00, #$7F
    PLB 
    SEP #$20

  loc_00045E:
    RTS 
}

code_00045F {
    LDA $16CD
    BEQ loc_00045E
    INC $16CE
    LDA $16CE
    BIT #$0F
    BNE loc_00045E
    LDX #$5350
    AND #$10
    BEQ loc_000478
    LDX #$53B0

  loc_000478:
    LDY #$1A00
    REP #$20
    LDA #$005F
    PHB 
    MVN #$00, #$7F
    PLB 
    SEP #$20
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Natural-scene census".

native_nmi_008488 {
    PHP 
    REP #$20
    PHA 
    SEP #$20
    REP #$10
    PHB 
    PHD 
    PHX 
    PHY 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    LDA $RDNMI
    JSR $&Nmi_VramDma_Service
    PLY 
    PLX 
    PLD 
    PLB 
    REP #$20
    PLA 
    PLP 
    RTI 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.28.1 Live emulator verification plan for a save-edited template body"; rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD"; rs1-baserom RUNBOOK.md "5.21 Weapon-slot persistence and the global byte block"; rs1-baserom RUNBOOK.md "5.13 The save block: what the MVN spans cover".

Nmi_VramDma_Service {
    LDA #$00
    STA $HDMAEN
    STA $MDMAEN
    LDA #$00
    STA $OAMADDL
    STA $OAMADDH
    JSR $&code_00062E
    LDA #$00
    TRB $04
    LDA #$00
    TRB $05
    LDA $04
    AND #$47
    STA $MDMAEN
    TRB $04
    LDA $04
    AND #$08
    BEQ loc_0004EF
    TRB $04
    LDA $09
    STZ $09
    BIT #$40
    BEQ loc_0004EA
    AND #$8F
    STA $VMAIN
    LDX $0A
    STX $VMADDL

  loc_0004EA:
    LDA #$08
    STA $MDMAEN

  loc_0004EF:
    LDA $04
    AND #$10
    BEQ loc_00050E
    TRB $04
    LDA $0C
    STZ $0C
    BIT #$40
    BEQ loc_000509
    AND #$8F
    STA $VMAIN
    LDX $0D
    STX $VMADDL

  loc_000509:
    LDA #$10
    STA $MDMAEN

  loc_00050E:
    LDA $04
    AND #$20
    BEQ loc_000530
    TRB $04
    LDA $16C5
    STZ $16C5
    BIT #$40
    BEQ loc_00052B
    AND #$8F
    STA $VMAIN
    LDX $16C6
    STX $VMADDL

  loc_00052B:
    LDA #$20
    STA $MDMAEN

  loc_000530:
    LDA $04
    AND #$80
    BEQ loc_00055E
    TRB $04
    LDA $16C8
    STZ $16C8
    BIT #$40
    BEQ loc_00054F
    AND #$8F
    STA $VMAIN
    LDX $16C9
    STX $VMADDL
    BRA loc_000559

  loc_00054F:
    BIT #$20
    BEQ loc_000559
    LDA $16C9
    STA $CGADD

  loc_000559:
    LDA #$80
    STA $MDMAEN

  loc_00055E:
    STZ $04
    STZ $06
    LDX $F5
    DEX 
    STX $F5
    BNE code_00057E
    LDX #$0E10
    STX $F5

  Clock_Tick:
    LDA $119E
    INC 
    CMP #$3C
    BNE loc_00057B
    INC $119F
    LDA #$00

  loc_00057B:
    STA $119E

  code_00057E:
    LDA $1980
    CMP #$08
    BNE loc_000588
    JMP $&code_00060F

  loc_000588:
    LDA $SLHV
    LDA $STAT78
    LDA $OPVCT
    STA $16D6
    LDA $OPVCT
    AND #$01
    STA $16D7
    REP #$20
    LDA #$0106
    SEC 
    SBC $16D6
    BCC loc_00060D
    BEQ loc_00060D
    CMP #$0026
    BCS loc_00060D
    SEP #$20
    STA $WRMPYA
    LDA #$96
    STA $WRMPYB
    REP #$20
    LDA $1980
    ASL 
    ASL 
    ASL 
    ASL 
    AND #$00F0
    CLC 
    ADC #$1900
    TAX 
    LDA $RDMPYL
    CMP $0005, X
    BCC loc_00060D
    LDA $party_record0_name_lo, X
    STA $DMAP5
    LDA $0002, X
    STA $A1T5L
    LDA $party_record0_name_hi, X
    STA $A1B5
    LDA $0006, X
    STA $DAS5H
    LDA $party_record0_header_08_09, X
    STA $A2A5L
    SEP #$20
    LDA $party_record0_character_id, X
    STA $NLTR5
    LDA $party_record0_sex_hand, X
    BEQ loc_00061D
    STA $VMAIN
    LDA $party_record0_status_flags, X
    STA $VMADDL
    LDA $000D, X
    STA $VMADDH
    BRA loc_000623

  loc_00060D:
    SEP #$20
}

code_00060F {
    LDA $05
    STA $HDMAEN
    STZ $05
    JSR $&code_0002CF
    JSR $&code_0002AC
    RTS 

  loc_00061D:
    LDA $party_record0_status_flags, X
    STA $CGADD

  loc_000623:
    LDA #$20
    STA $MDMAEN
    INC $1980
    JMP $&code_00057E
}

code_00062E {
    LDA #$40
    TRB $04
    LDA #$00
    STA $DMAP6
    LDA #$04
    STA $BBAD6
    LDX #$1A00
    STX $A1T6L
    LDA #$00
    STA $A1B6
    LDX #$0220
    STX $DAS6L
    LDA #$40
    TSB $04
    RTS 
}

code_000652 {
    REP #$20

  SaveSlot_Write:
    AND #$0003
    STA $701E00
    TAY 
    BEQ loc_000668
    LDA #$0000

  loc_000661:
    CLC 
    ADC #$0A00
    DEY 
    BNE loc_000661

  loc_000668:
    PHA 
    TAX 
    LDA #$0500

  loc_00066D:
    PHA 
    LDA #$0000
    STA $700000, X
    INX 
    INX 
    PLA 
    DEC 
    BNE loc_00066D
    PLA 
    PHA 
    TAY 
    LDX #$0000
    LDA #$0006

  loc_000684:
    PHA 
    PHX 
    LDA #$0007
    PHB 
    MVN #$70, #$00
    PLB 
    INX 
    INX 
    LDA #$0013
    PHB 
    MVN #$70, #$00
    PLB 
    TXA 
    CLC 
    ADC #$0008
    TAX 
    JSR $&code_000702
    LDA #$0020
    PHB 
    MVN #$70, #$00
    PLB 
    PLA 
    CLC 
    ADC #$0080
    TAX 
    PLA 
    DEC 
    BNE loc_000684
    LDX #$030A
    LDA #$0017

  loc_0006B9:
    PHA 
    PHX 
    LDA #$0013
    PHB 
    MVN #$70, #$00
    PLB 
    TXA 
    CLC 
    ADC #$0008
    TAX 
    JSR $&code_000702
    LDA #$0020
    PHB 
    MVN #$70, #$00
    PLB 
    PLA 
    CLC 
    ADC #$0080
    TAX 
    PLA 
    DEC 
    BNE loc_0006B9
    PLA 
    PHA 
    CLC 
    ADC #$0800
    TAY 
    LDX #$1000
    LDA #$01FB
    PHB 
    MVN #$70, #$00
    PLB 
    PLX 
    JSR $&code_000866
    STA $7009FC, X
    LDA #$CDCD
    STA $7009FE, X
    SEP #$20
    RTS 
}

code_000702 {
    PHY 
    PHX 
    TYX 
    PLY 
    PHY 
    SEP #$20
    LDA #$05

  loc_00070B:
    PHA 
    PHY 
    STZ $1C
    LDA $party_record0_name_lo, Y
    ORA $party_record0_character_id, Y
    ORA $party_record0_state_gate, Y
    BNE loc_00071F
    INY 
    LDA #$80
    STA $1C

  loc_00071F:
    LDA $party_record0_name_lo, Y
    ORA $1C
    STA $700000, X
    LDA $party_record0_character_id, Y
    STA $700005, X
    LDA $party_record0_state_gate, Y
    STA $70000A, X
    PLY 
    INX 
    INY 
    INY 
    PLA 
    DEC 
    BNE loc_00070B
    REP #$20
    PLA 
    CLC 
    ADC #$001E
    TAX 
    PLA 
    CLC 
    ADC #$000F
    TAY 
    RTS 
}

code_00074D {
    PHY 
    PHX 
    SEP #$20
    LDA #$05

  loc_000753:
    PHA 
    PHY 
    LDA $700000, X
    BIT #$80
    BEQ loc_000769
    LDA #$00
    STA $party_record0_name_lo, Y
    STA $party_record0_character_id, Y
    STA $party_record0_state_gate, Y
    INY 

  loc_000769:
    LDA $700000, X
    AND #$7F
    STA $party_record0_name_lo, Y
    LDA $700005, X
    STA $party_record0_character_id, Y
    LDA $70000A, X
    STA $party_record0_state_gate, Y
    PLY 
    INY 
    INY 
    INX 
    PLA 
    DEC 
    BNE loc_000753
    REP #$20
    PLA 
    CLC 
    ADC #$000F
    TAX 
    PLA 
    CLC 
    ADC #$001E
    TAY 
    RTS 
}

code_000797 {
    REP #$20
    AND #$0003
    TAX 
    BEQ loc_0007A9
    LDA #$0000

  loc_0007A2:
    CLC 
    ADC #$0A00
    DEX 
    BNE loc_0007A2

  loc_0007A9:
    PHA 
    TAX 
    JSR $&code_000866
    CMP $7009FC, X
    BEQ loc_0007B7
    JMP $&code_00085A

  loc_0007B7:
    LDA $7009FE, X
    CMP #$CDCD
    BEQ loc_0007C3
    JMP $&code_000860

  loc_0007C3:
    LDY #$0000
    LDA #$0006

  loc_0007C9:
    PHA 
    PHY 
    LDA #$007E
    STA $0071, Y
    STA $007B, Y
    LDA #$0007
    PHB 
    MVN #$00, #$70
    PLB 
    LDA #$0000
    STA $party_record0_name_lo, Y
    INY 
    INY 
    LDA #$0013
    PHB 
    MVN #$00, #$70
    PLB 
    TXA 
    SEC 
    SBC #$0008
    TAX 
    LDA #$0007
    PHB 
    MVN #$00, #$70
    PLB 
    JSR $&code_00074D
    LDA #$0020
    PHB 
    MVN #$00, #$70
    PLB 
    PLA 
    CLC 
    ADC #$0080
    TAY 
    PLA 
    DEC 
    BNE loc_0007C9
    LDY #$030A
    LDA #$0017

  loc_000815:
    PHA 
    PHY 
    LDA #$0013
    PHB 
    MVN #$00, #$70
    PLB 
    TXA 
    SEC 
    SBC #$0008
    TAX 
    LDA #$0007
    PHB 
    MVN #$00, #$70
    PLB 
    JSR $&code_00074D
    LDA #$0020
    PHB 
    MVN #$00, #$70
    PLB 
    PLA 
    CLC 
    ADC #$0080
    TAY 
    PLA 
    DEC 
    BNE loc_000815
    PLA 
    PHA 
    CLC 
    ADC #$0800
    TAX 
    LDY #$1000
    LDA #$01FB
    PHB 
    MVN #$00, #$70
    PLB 
    PLX 
    SEP #$20
    LDA #$FF
    RTS 
}

code_00085A {
    PLA 
    SEP #$20
    LDA #$01
    RTS 
}

code_000860 {
    PLA 
    SEP #$20
    LDA #$00
    RTS 
}

code_000866 {
    PHY 
    PHX 
    LDA #$0000
    LDY #$04FE

  loc_00086E:
    CLC 
    ADC $700000, X
    INX 
    INX 
    DEY 
    BNE loc_00086E
    PLX 
    PLY 
    RTS 
}

code_00087B {
    PHX 
    PHD 
    LDX #$1200
    PHX 
    PLD 
    JSR $&code_000888
    PLD 
    PLX 
    RTL 
}

code_000888 {
    LDA $10
    ASL 
    CLC 
    ADC $10
    CLC 
    ADC $11
    STA $10
    INC $11
    LDA $11
    CMP #$0F
    BCC loc_00089D
    STZ $11

  loc_00089D:
    LDA $08
    SEC 
    SBC $07
    INC 
    STA $08
    BEQ loc_0008B5
    LDA $10

  loc_0008A9:
    SEC 
    SBC $08
    BCS loc_0008A9
    CLC 
    ADC $08
    CLC 
    ADC $07
    RTS 

  loc_0008B5:
    LDA $10
    RTS 
}

code_0008B8 {
    PHP 
    PHA 
    JSL $@code_000305
    JSL $@code_0002F8

  loc_0008C2:
    JSL $@code_0008F3
    JSL $@code_000305
    AND #$FF
    BNE loc_0008DE
    JSL $@code_0002F8
    AND #$F0
    BEQ loc_0008C2
    LDA #$00
    STA $0016BE
    BRA loc_0008E4

  loc_0008DE:
    AND #$80
    STA $0016BE

  loc_0008E4:
    PLA 
    PLP 
    RTL 
}

Bank00_Shared_88E7 {
    JSR $&Nmi_VramDma_Service
    PLY 
    PLX 
    REP #$20
    PLA 
    PLD 
    PLB 
    PLP 
    RTL 
}

code_0008F3 {
    PHP 
    PHB 
    PHD 
    REP #$10
    REP #$20
    PHA 
    SEP #$20
    PHX 
    PHY 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    LDA $19A0
    BNE Bank00_Shared_88E7
    LDA $001686
    BNE loc_00095A

  loc_000913:
    LDA $16C0
    BEQ loc_00091D
    LDA #$00
    STA $INIDISP

  loc_00091D:
    JSR $&code_001803
    JSR $&Bank00_SecondJumps
    JSR $&code_001806
    JSR $&code_00042F
    JSR $&code_00045F
    PHD 
    PHB 
    PHP 
    JSL $@display_object_spawn.Bank02_Thunk_8044
    PLP 
    PLB 
    PLD 
    LDA #$01
    STA $1206

  loc_00093B:
    LDA $1206
    BNE loc_00093B
    LDA $16C0
    BEQ loc_00094A
    LDA #$0F
    STA $INIDISP

  loc_00094A:
    LDA $HVBJOY
    BIT #$80
    BNE loc_000951

  loc_000951:
    PLY 
    PLX 
    REP #$20
    PLA 
    PLD 
    PLB 
    PLP 
    RTL 

  loc_00095A:
    LDA $04
    ORA $05
    AND #$3C
    BNE loc_000913
    BRA loc_000951
}

code_000964 {
    PHB 
    PHD 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    PHX 
    PHY 
    LDX #$1200
    PHX 
    PLD 
    JSR $&code_00181B
    PLY 
    PLX 
    PLD 
    PLB 
    RTL 
}

Bank00_Thunk_897B {
    JSR $&code_0001CB
    RTL 
}

Bank00_Thunk_897F {
    JSR $&code_00018A
    RTL 
}

Bank00_Thunk_8983 {
    JSR $&code_000413
    RTL 
}

Bank00_Thunk_8987 {
    JSR $&code_000797
    RTL 
}

Bank00_Thunk_898B {
    JSR $&code_000866
    RTL 
}
---------------------------------------------

native_irq_00898F {
    JML $@bank02_entry.Bank02_IrqWrapper
}
---------------------------------------------

binary_000993 [
  #60   ;00
  #3B   ;01
  #E3   ;02
  #6E   ;03
  #78   ;04
  #93   ;05
  #CF   ;06
  #E8   ;07
  #BB   ;08
  #2E   ;09
  #26   ;0A
  #6C   ;0B
  #F7   ;0C
  #FE   ;0D
  #ED   ;0E
  #BE   ;0F
  #EF   ;10
  #E0   ;11
  #31   ;12
  #21   ;13
  #3D   ;14
  #AE   ;15
  #05   ;16
  #EE   ;17
  #0D   ;18
  #44   ;19
  #FE   ;1A
  #4F   ;1B
  #AF   ;1C
  #BF   ;1D
  #EF   ;1E
  #F3   ;1F
  #27   ;20
  #CE   ;21
  #76   ;22
  #58   ;23
  #AD   ;24
  #9A   ;25
  #66   ;26
  #8E   ;27
  #B8   ;28
  #BF   ;29
  #7F   ;2A
  #D9   ;2B
  #03   ;2C
  #BF   ;2D
  #FF   ;2E
  #27   ;2F
  #4F   ;30
  #EF   ;31
  #D7   ;32
  #10   ;33
  #55   ;34
  #D1   ;35
  #7E   ;36
  #B0   ;37
  #93   ;38
  #08   ;39
  #48   ;3A
  #58   ;3B
  #8B   ;3C
  #7E   ;3D
  #F5   ;3E
  #EB   ;3F
  #DD   ;40
  #7F   ;41
  #07   ;42
  #3D   ;43
  #06   ;44
  #3E   ;45
  #03   ;46
  #46   ;47
  #7E   ;48
  #75   ;49
  #51   ;4A
  #99   ;4B
  #B7   ;4C
  #FF   ;4D
  #8F   ;4E
  #65   ;4F
  #96   ;50
  #53   ;51
  #09   ;52
  #AC   ;53
  #19   ;54
  #79   ;55
  #8D   ;56
  #12   ;57
  #FE   ;58
  #5C   ;59
  #87   ;5A
  #DB   ;5B
  #4F   ;5C
  #FF   ;5D
  #FE   ;5E
  #B3   ;5F
  #57   ;60
  #B4   ;61
  #FE   ;62
  #68   ;63
  #68   ;64
  #E2   ;65
  #74   ;66
  #05   ;67
  #C4   ;68
  #55   ;69
  #99   ;6A
  #A2   ;6B
  #97   ;6C
  #FF   ;6D
  #FF   ;6E
  #FF   ;6F
  #FF   ;70
  #FF   ;71
  #FF   ;72
  #FF   ;73
  #FF   ;74
  #FF   ;75
  #FF   ;76
  #FF   ;77
  #FF   ;78
  #FF   ;79
  #FF   ;7A
  #FF   ;7B
  #FF   ;7C
  #FF   ;7D
  #FF   ;7E
  #FF   ;7F
  #FF   ;80
  #FF   ;81
  #FF   ;82
  #FF   ;83
  #FF   ;84
  #FF   ;85
  #7F   ;86
  #FF   ;87
  #FF   ;88
  #FF   ;89
  #FF   ;8A
  #FF   ;8B
  #FF   ;8C
  #FF   ;8D
  #FF   ;8E
  #FF   ;8F
  #FF   ;90
  #FF   ;91
  #FF   ;92
  #FF   ;93
  #FF   ;94
  #FF   ;95
  #FF   ;96
  #FF   ;97
  #FF   ;98
  #FF   ;99
  #FF   ;9A
  #FF   ;9B
  #FF   ;9C
  #FF   ;9D
  #FF   ;9E
  #FF   ;9F
  #FF   ;A0
  #FF   ;A1
  #FF   ;A2
  #FF   ;A3
  #FF   ;A4
  #FF   ;A5
  #FF   ;A6
  #FF   ;A7
  #FF   ;A8
  #FF   ;A9
  #FF   ;AA
  #FF   ;AB
  #FF   ;AC
  #FF   ;AD
  #FF   ;AE
  #FF   ;AF
  #FF   ;B0
  #FF   ;B1
  #FF   ;B2
  #FF   ;B3
  #FF   ;B4
  #FF   ;B5
  #FF   ;B6
  #FF   ;B7
  #FF   ;B8
  #FF   ;B9
  #FF   ;BA
  #FF   ;BB
  #FF   ;BC
  #FF   ;BD
  #FF   ;BE
  #FF   ;BF
  #FF   ;C0
  #FF   ;C1
  #FF   ;C2
  #FF   ;C3
  #FF   ;C4
  #FF   ;C5
  #FF   ;C6
  #FF   ;C7
  #FF   ;C8
  #FF   ;C9
  #FF   ;CA
  #FF   ;CB
  #FF   ;CC
  #FF   ;CD
  #FF   ;CE
  #FF   ;CF
  #FF   ;D0
  #FF   ;D1
  #FF   ;D2
  #FF   ;D3
  #FF   ;D4
  #FF   ;D5
  #FF   ;D6
  #FF   ;D7
  #FF   ;D8
  #FF   ;D9
  #FF   ;DA
  #FF   ;DB
  #FF   ;DC
  #FF   ;DD
  #FF   ;DE
  #FF   ;DF
  #FF   ;E0
  #FF   ;E1
  #7F   ;E2
  #FF   ;E3
  #FF   ;E4
  #FF   ;E5
  #FF   ;E6
  #FF   ;E7
  #FF   ;E8
  #FF   ;E9
  #FF   ;EA
  #FF   ;EB
  #FF   ;EC
  #FF   ;ED
  #FF   ;EE
  #FF   ;EF
  #FF   ;F0
  #FF   ;F1
  #FF   ;F2
  #FF   ;F3
  #FF   ;F4
  #FF   ;F5
  #FF   ;F6
  #FF   ;F7
  #FF   ;F8
  #FF   ;F9
  #FF   ;FA
  #FF   ;FB
  #FF   ;FC
  #FF   ;FD
  #FF   ;FE
  #FF   ;FF
  #FF   ;100
  #FF   ;101
  #FF   ;102
  #FF   ;103
  #FF   ;104
  #FF   ;105
  #FF   ;106
  #FF   ;107
  #FF   ;108
  #FF   ;109
  #FF   ;10A
  #FF   ;10B
  #FF   ;10C
  #FF   ;10D
  #FF   ;10E
  #FF   ;10F
  #FF   ;110
  #FF   ;111
  #FF   ;112
  #FF   ;113
  #FF   ;114
  #FF   ;115
  #FF   ;116
  #FF   ;117
  #FF   ;118
  #FF   ;119
  #FF   ;11A
  #FF   ;11B
  #FF   ;11C
  #FF   ;11D
  #FF   ;11E
  #FF   ;11F
  #FF   ;120
  #FF   ;121
  #FF   ;122
  #FF   ;123
  #FF   ;124
  #FF   ;125
  #FF   ;126
  #FF   ;127
  #FF   ;128
  #FB   ;129
  #FF   ;12A
  #FF   ;12B
  #FF   ;12C
  #FF   ;12D
  #FF   ;12E
  #FF   ;12F
  #FF   ;130
  #FF   ;131
  #FF   ;132
  #FF   ;133
  #FF   ;134
  #FF   ;135
  #FF   ;136
  #FF   ;137
  #FF   ;138
  #FF   ;139
  #FF   ;13A
  #FF   ;13B
  #FF   ;13C
  #FF   ;13D
  #FF   ;13E
  #FF   ;13F
  #FF   ;140
  #FF   ;141
  #FF   ;142
  #FF   ;143
  #FF   ;144
  #FF   ;145
  #FF   ;146
  #FF   ;147
  #FF   ;148
  #FF   ;149
  #FF   ;14A
  #FF   ;14B
  #FF   ;14C
  #FF   ;14D
  #FF   ;14E
  #FF   ;14F
  #FF   ;150
  #FF   ;151
  #FF   ;152
  #FF   ;153
  #F7   ;154
  #FF   ;155
  #FF   ;156
  #FF   ;157
  #FF   ;158
  #FF   ;159
  #FF   ;15A
  #FF   ;15B
  #FF   ;15C
  #FF   ;15D
  #FF   ;15E
  #FF   ;15F
  #FF   ;160
  #FF   ;161
  #FF   ;162
  #FF   ;163
  #FF   ;164
  #FF   ;165
  #FF   ;166
  #FF   ;167
  #FF   ;168
  #FF   ;169
  #FF   ;16A
  #FF   ;16B
  #FF   ;16C
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 2, 3 and 18"; rs1-baserom RUNBOOK.md "Finishing banks 0 and 1"; rs1-baserom RUNBOOK.md "5.10 Overworld labels and map capture (non-gating)"; rs1-baserom RUNBOOK.md "Bank 0's two dispatch tables".

code_000B00 {
    LDA $16BD
    BEQ loc_000B1F
    CMP #$03
    BEQ loc_000B15
    CMP #$04
    BEQ loc_000B1A
    DEC 
    BNE loc_000B14
    JSL $@bank03_slots_8000.Bank03_Slot_8000

  loc_000B14:
    RTS 

  loc_000B15:
    JSL $@bank03_slots_8000.Bank03_Slot_8009
    RTS 

  loc_000B1A:
    JSL $@bank03_slots_8000.Bank03_Slot_8012
    RTS 

  loc_000B1F:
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
    RTS 
}

code_000B40 {
    LDA $8C
    JSR $&code_0018AF
    LDA $1603, Y
    ASL 
    ASL 
    ASL 
    EOR #$FF
    INC 
    STA $1C
    STA $1609, Y
    LDA $1604, Y
    ASL 
    ASL 
    ASL 
    EOR #$FF
    INC 
    STA $28
    STA $160A, Y
    LDA #$FF
    STA $29
    STA $1612, Y
    LDA $1600, Y
    CMP #$10
    BNE loc_000B70
    RTS 

  loc_000B70:
    JSR $&code_000C3A
    RTS 
}

code_000B74 {
    LDA $90
    BNE loc_000B80
    LDA $8C
    BNE loc_000B81
    LDA $0F
    BEQ loc_000B81

  loc_000B80:
    RTS 

  loc_000B81:
    LDA $1609, Y
    STA $2B
    LDA $160A, Y
    STA $2E
    LDA $1612, Y
    STA $2F
    LDA $00
    BIT #$40
    BEQ loc_000B9F
    LDX #$0008
    STX $55
    LDA #$01
    BRA loc_000BA6

  loc_000B9F:
    LDX #$0004
    STX $55
    LDA #$02

  loc_000BA6:
    PHA 
    LDA $2B
    STA $1C
    REP #$20
    LDA $2E
    CLC 
    ADC $55
    STA $2E
    STA $28
    SEP #$20
    JSR $&code_000C3A
    PHY 
    JSR $&code_00184C
    JSR $&code_000B00
    PLY 
    PLA 
    DEC 
    BEQ loc_000BCC
    JSR $&module_00_C708.code_005D5B
    BRA loc_000BA6

  loc_000BCC:
    LDA $2E
    STA $160A, Y
    LDA $2F
    STA $1612, Y
    RTS 
}

code_000BD7 {
    LDA $90
    BNE loc_000BE3
    LDA $8C
    BNE loc_000BE4
    LDA $0F
    BEQ loc_000BE4

  loc_000BE3:
    RTS 

  loc_000BE4:
    LDA $1609, Y
    STA $2B
    LDA $160A, Y
    STA $2E
    LDA $1612, Y
    STA $2F
    LDA $00
    BIT #$40
    BEQ loc_000C02
    LDX #$0008
    STX $55
    LDA #$01
    BRA loc_000C09

  loc_000C02:
    LDX #$0004
    STX $55
    LDA #$02

  loc_000C09:
    PHA 
    LDA $2B
    STA $1C
    REP #$20
    LDA $2E
    SEC 
    SBC $55
    STA $2E
    STA $28
    SEP #$20
    JSR $&code_000C3A
    PHY 
    JSR $&code_00184C
    JSR $&code_000B00
    PLY 
    PLA 
    DEC 
    BEQ loc_000C2F
    JSR $&module_00_C708.code_005D5B
    BRA loc_000C09

  loc_000C2F:
    LDA $2E
    STA $160A, Y
    LDA $2F
    STA $1612, Y
    RTS 
}

code_000C3A {
    PHY 
    LDA $8C
    DEC 
    XBA 
    LDA $1C
    REP #$20
    PHA 
    LDA $1601, Y
    AND #$00FF
    ASL 
    ASL 
    TAX 
    LDA $1602, Y
    AND #$00FF
    STA $1F
    PLY 

  loc_000C56:
    TYA 
    STA $7F0208, X
    INX 
    INX 
    LDA $28
    STA $7F0208, X
    INX 
    INX 
    DEC $1F
    BNE loc_000C56
    SEP #$20
    PLY 
    RTS 
}

code_000C6D {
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

  code_000C97:
    PHX 
    LDA #$00
    STA $7F0208
    LDX #$0208
    PHY 
    LDY #$0209
    REP #$20
    LDA #$037E
    PHB 
    MVN #$7F, #$7F
    PLB 
    PLY 
    SEP #$20
    PLX 
    RTS 
}

---------------------------------------------
; World-map decoder: reads the region's stream (world_map_regions word, bank $19) into 576 tilemap words at $7F:2B50. code_000E39 is its byte RLE, code_000E06 spreads a bit plane into the high bytes, code_000DE8 reads nibbles and code_000DD9 stores bits 2-4. The format is gaia-core's PlaneRLE compression (jp/fileTypes.json WorldMap).

code_000CB4 {
    LDA $map_number
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    TAX 
    LDA $@world_map_tables.world_map_regions, X
    STA $1C
    SEP #$20
    LDA #$19
    STA $1E
    LDX #$0000
    LDA #$00

  loc_000CD0:
    STA $7F2B50, X
    INX 
    CPX #$1000
    BNE loc_000CD0
    LDX #$3B50
    STX $1F
    LDA #$7F
    STA $21
    LDX #$0048
    JSR $&code_000E39
    LDX #$3B50
    STX $2E
    LDA #$7F
    STA $30
    LDX #$2B51
    STX $1F
    LDA #$7F
    STA $21
    LDA #$07
    STA $2B
    LDX #$0048
    JSR $&code_000E06
    LDX #$3B50
    STX $1F
    LDA #$7F
    STA $21
    LDX #$0048
    JSR $&code_000E39
    LDX #$3B50
    STX $2E
    LDA #$7F
    STA $30
    LDX #$2B51
    STX $1F
    LDA #$7F
    STA $21
    LDA #$06
    STA $2B
    LDX #$0048
    JSR $&code_000E06
    LDX #$2B51
    STX $1F
    LDA #$7F
    STA $21
    LDA #$01
    STA $2B

  loc_000D3D:
    JSR $&code_000DE8
    BIT #$08
    BNE loc_000D4B
    AND #$07
    JSR $&code_000DD9
    BRA loc_000D6E

  loc_000D4B:
    AND #$07
    PHA 
    JSR $&code_000DE8
    STA $23
    JSR $&code_000DE8
    ASL 
    ASL 
    ASL 
    ASL 
    STA $22
    JSR $&code_000DE8
    ORA $22
    STA $22
    LDX $22
    PLA 

  loc_000D66:
    PHA 
    JSR $&code_000DD9
    PLA 
    DEX 
    BNE loc_000D66

  loc_000D6E:
    LDX $1F
    CPX #$2FD0
    BCC loc_000D3D
    LDA $2B
    BNE loc_000D7F
    REP #$20
    INC $1C
    SEP #$20

  loc_000D7F:
    LDX #$3B50
    STX $1F
    LDA #$7F
    STA $21
    LDX #$0048
    JSR $&code_000E39
    LDX #$3B50
    STX $2E
    LDA #$7F
    STA $30
    LDX #$2B51
    STX $1F
    LDA #$7F
    STA $21
    LDA #$00
    STA $2B
    LDX #$0048
    JSR $&code_000E06
    LDX #$3B50
    STX $1F
    LDA #$7F
    STA $21
    LDX #$0240
    JSR $&code_000E39
    LDX #$3B50
    STX $1F
    LDX #$0000

  loc_000DC1:
    LDA $7F2B50, X
    ORA [$1F]
    STA $7F2B50, X
    REP #$20
    INC $1F
    SEP #$20
    INX 
    INX 
    CPX #$0480
    BCC loc_000DC1
    RTS 
}

code_000DD9 {
    ASL 
    ASL 
    ORA [$1F]
    STA [$1F]
    REP #$20
    INC $1F
    INC $1F
    SEP #$20
    RTS 
}

code_000DE8 {
    LDA $2B
    BNE loc_000DFB
    LDA #$01
    STA $2B
    LDA [$1C]
    AND #$0F
    REP #$20
    INC $1C
    SEP #$20
    RTS 

  loc_000DFB:
    STZ $2B
    LDA [$1C]
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0F
    RTS 
}

code_000E06 {
    LDA [$2E]
    STA $25
    REP #$20
    INC $2E
    SEP #$20
    LDA #$08
    STA $22

  loc_000E14:
    STZ $28
    ASL $25
    ROL $28
    LDA $2B
    BEQ loc_000E23

  loc_000E1E:
    ASL $28
    DEC 
    BNE loc_000E1E

  loc_000E23:
    LDA [$1F]
    ORA $28
    STA [$1F]
    REP #$20
    INC $1F
    INC $1F
    SEP #$20
    DEC $22
    BNE loc_000E14
    DEX 
    BNE code_000E06
    RTS 
}

code_000E39 {
    LDA [$1C]
    PHA 
    REP #$20
    INC $1C
    SEP #$20
    CMP [$1C]
    BEQ loc_000E4C

  loc_000E46:
    LDA #$01
    STA $22
    BRA loc_000E5C

  loc_000E4C:
    REP #$20
    INC $1C
    SEP #$20
    LDA [$1C]
    REP #$20
    INC $1C
    SEP #$20
    STA $22

  loc_000E5C:
    PLA 

  loc_000E5D:
    STA [$1F]
    REP #$20
    INC $1F
    SEP #$20
    DEX 
    BEQ loc_000E73
    DEC $22
    BNE loc_000E5D
    CPX #$0001
    BEQ loc_000E74
    BRA code_000E39

  loc_000E73:
    RTS 

  loc_000E74:
    LDA [$1C]
    PHA 
    REP #$20
    INC $1C
    SEP #$20
    BRA loc_000E46
}
---------------------------------------------

binary_000E7F [
  #FF   ;00
  #FF   ;01
  #FF   ;02
  #FF   ;03
  #FF   ;04
  #FF   ;05
  #FF   ;06
  #FF   ;07
  #FF   ;08
  #FF   ;09
  #FF   ;0A
  #FF   ;0B
  #FF   ;0C
  #FF   ;0D
  #FF   ;0E
  #FF   ;0F
  #FF   ;10
  #FF   ;11
  #FF   ;12
  #FF   ;13
  #FF   ;14
  #FF   ;15
  #FF   ;16
  #FF   ;17
  #FF   ;18
  #FF   ;19
  #FF   ;1A
  #FF   ;1B
  #FF   ;1C
  #FF   ;1D
  #FF   ;1E
  #FF   ;1F
  #FF   ;20
  #FF   ;21
  #FF   ;22
  #FF   ;23
  #FF   ;24
  #FF   ;25
  #FF   ;26
  #FF   ;27
  #FF   ;28
  #FF   ;29
  #FF   ;2A
  #FF   ;2B
  #FF   ;2C
  #FF   ;2D
  #FF   ;2E
  #FF   ;2F
  #FF   ;30
  #FF   ;31
  #FF   ;32
  #FF   ;33
  #FF   ;34
  #FF   ;35
  #FF   ;36
  #FF   ;37
  #FF   ;38
  #FF   ;39
  #FF   ;3A
  #FF   ;3B
  #FF   ;3C
  #FF   ;3D
  #FF   ;3E
  #FF   ;3F
  #FF   ;40
  #FF   ;41
  #FF   ;42
  #FF   ;43
  #FF   ;44
  #FF   ;45
  #FF   ;46
  #FF   ;47
  #FF   ;48
  #FF   ;49
  #FF   ;4A
  #FF   ;4B
  #FF   ;4C
  #FF   ;4D
  #DF   ;4E
  #FF   ;4F
  #FF   ;50
  #FF   ;51
  #FF   ;52
  #FF   ;53
  #FF   ;54
  #FF   ;55
  #FF   ;56
  #FF   ;57
  #FF   ;58
  #FF   ;59
  #FF   ;5A
  #FF   ;5B
  #FF   ;5C
  #FF   ;5D
  #FF   ;5E
  #FF   ;5F
  #FF   ;60
  #FF   ;61
  #FF   ;62
  #FF   ;63
  #FF   ;64
  #DF   ;65
  #FF   ;66
  #FF   ;67
  #FF   ;68
  #FF   ;69
  #FF   ;6A
  #FF   ;6B
  #FF   ;6C
  #FF   ;6D
  #FF   ;6E
  #FF   ;6F
  #FF   ;70
  #FF   ;71
  #FF   ;72
  #FF   ;73
  #FF   ;74
  #FF   ;75
  #FF   ;76
  #FF   ;77
  #FF   ;78
  #FF   ;79
  #FF   ;7A
  #FF   ;7B
  #FF   ;7C
  #FF   ;7D
  #FF   ;7E
  #FF   ;7F
  #FF   ;80
  #11   ;81
  #48   ;82
  #1C   ;83
  #40   ;84
  #00   ;85
  #00   ;86
  #10   ;87
  #08   ;88
  #00   ;89
  #20   ;8A
  #00   ;8B
  #92   ;8C
  #01   ;8D
  #10   ;8E
  #08   ;8F
  #00   ;90
  #47   ;91
  #0D   ;92
  #22   ;93
  #05   ;94
  #18   ;95
  #00   ;96
  #10   ;97
  #08   ;98
  #00   ;99
  #04   ;9A
  #06   ;9B
  #00   ;9C
  #00   ;9D
  #00   ;9E
  #82   ;9F
  #02   ;A0
  #83   ;A1
  #52   ;A2
  #20   ;A3
  #00   ;A4
  #02   ;A5
  #80   ;A6
  #60   ;A7
  #01   ;A8
  #00   ;A9
  #88   ;AA
  #22   ;AB
  #28   ;AC
  #00   ;AD
  #00   ;AE
  #05   ;AF
  #E1   ;B0
  #28   ;B1
  #08   ;B2
  #12   ;B3
  #24   ;B4
  #00   ;B5
  #00   ;B6
  #00   ;B7
  #00   ;B8
  #00   ;B9
  #40   ;BA
  #00   ;BB
  #00   ;BC
  #02   ;BD
  #00   ;BE
  #20   ;BF
  #70   ;C0
  #40   ;C1
  #8F   ;C2
  #00   ;C3
  #10   ;C4
  #00   ;C5
  #11   ;C6
  #02   ;C7
  #20   ;C8
  #00   ;C9
  #00   ;CA
  #0C   ;CB
  #62   ;CC
  #03   ;CD
  #00   ;CE
  #00   ;CF
  #A0   ;D0
  #02   ;D1
  #82   ;D2
  #80   ;D3
  #00   ;D4
  #02   ;D5
  #20   ;D6
  #B0   ;D7
  #04   ;D8
  #00   ;D9
  #00   ;DA
  #01   ;DB
  #41   ;DC
  #24   ;DD
  #00   ;DE
  #00   ;DF
  #00   ;E0
  #29   ;E1
  #90   ;E2
  #00   ;E3
  #39   ;E4
  #80   ;E5
  #78   ;E6
  #00   ;E7
  #00   ;E8
  #01   ;E9
  #48   ;EA
  #00   ;EB
  #00   ;EC
  #01   ;ED
  #04   ;EE
  #20   ;EF
  #20   ;F0
  #09   ;F1
  #94   ;F2
  #00   ;F3
  #40   ;F4
  #80   ;F5
  #00   ;F6
  #00   ;F7
  #02   ;F8
  #60   ;F9
  #00   ;FA
  #38   ;FB
  #10   ;FC
  #00   ;FD
  #10   ;FE
  #10   ;FF
  #0A   ;100
  #04   ;101
  #01   ;102
  #08   ;103
  #80   ;104
  #00   ;105
  #20   ;106
  #40   ;107
  #00   ;108
  #90   ;109
  #04   ;10A
  #80   ;10B
  #00   ;10C
  #20   ;10D
  #00   ;10E
  #00   ;10F
  #04   ;110
  #2A   ;111
  #01   ;112
  #04   ;113
  #40   ;114
  #10   ;115
  #00   ;116
  #00   ;117
  #00   ;118
  #00   ;119
  #04   ;11A
  #00   ;11B
  #00   ;11C
  #18   ;11D
  #00   ;11E
  #00   ;11F
  #80   ;120
  #2B   ;121
  #00   ;122
  #0C   ;123
  #21   ;124
  #00   ;125
  #85   ;126
  #0A   ;127
  #08   ;128
  #4C   ;129
  #00   ;12A
  #44   ;12B
  #40   ;12C
  #20   ;12D
  #01   ;12E
  #A0   ;12F
  #00   ;130
  #08   ;131
  #B1   ;132
  #02   ;133
  #28   ;134
  #0D   ;135
  #00   ;136
  #02   ;137
  #00   ;138
  #20   ;139
  #00   ;13A
  #0C   ;13B
  #00   ;13C
  #00   ;13D
  #01   ;13E
  #10   ;13F
  #00   ;140
  #37   ;141
  #E0   ;142
  #41   ;143
  #14   ;144
  #24   ;145
  #12   ;146
  #00   ;147
  #04   ;148
  #08   ;149
  #44   ;14A
  #20   ;14B
  #20   ;14C
  #00   ;14D
  #01   ;14E
  #44   ;14F
  #00   ;150
  #12   ;151
  #40   ;152
  #11   ;153
  #00   ;154
  #10   ;155
  #10   ;156
  #82   ;157
  #00   ;158
  #00   ;159
  #22   ;15A
  #08   ;15B
  #4C   ;15C
  #00   ;15D
  #18   ;15E
  #80   ;15F
  #C0   ;160
  #04   ;161
  #10   ;162
  #88   ;163
  #00   ;164
  #00   ;165
  #05   ;166
  #40   ;167
  #00   ;168
  #80   ;169
  #00   ;16A
  #00   ;16B
  #02   ;16C
  #00   ;16D
  #00   ;16E
  #08   ;16F
  #08   ;170
  #1A   ;171
  #00   ;172
  #10   ;173
  #58   ;174
  #00   ;175
  #00   ;176
  #20   ;177
  #42   ;178
  #12   ;179
  #80   ;17A
  #00   ;17B
  #01   ;17C
  #40   ;17D
  #00   ;17E
  #10   ;17F
  #00   ;180
  #00   ;181
  #00   ;182
  #00   ;183
  #00   ;184
  #00   ;185
  #00   ;186
  #00   ;187
  #00   ;188
  #00   ;189
  #00   ;18A
  #00   ;18B
  #00   ;18C
  #00   ;18D
  #00   ;18E
  #00   ;18F
  #00   ;190
  #00   ;191
  #00   ;192
  #00   ;193
  #00   ;194
  #00   ;195
  #00   ;196
  #00   ;197
  #00   ;198
  #00   ;199
  #00   ;19A
  #00   ;19B
  #00   ;19C
  #00   ;19D
  #00   ;19E
  #00   ;19F
  #00   ;1A0
  #00   ;1A1
  #00   ;1A2
  #00   ;1A3
  #00   ;1A4
  #00   ;1A5
  #00   ;1A6
  #00   ;1A7
  #00   ;1A8
  #00   ;1A9
  #00   ;1AA
  #00   ;1AB
  #00   ;1AC
  #00   ;1AD
  #00   ;1AE
  #00   ;1AF
  #00   ;1B0
  #00   ;1B1
  #00   ;1B2
  #00   ;1B3
  #00   ;1B4
  #00   ;1B5
  #00   ;1B6
  #00   ;1B7
  #00   ;1B8
  #00   ;1B9
  #00   ;1BA
  #00   ;1BB
  #00   ;1BC
  #00   ;1BD
  #00   ;1BE
  #00   ;1BF
  #00   ;1C0
  #00   ;1C1
  #00   ;1C2
  #00   ;1C3
  #00   ;1C4
  #00   ;1C5
  #00   ;1C6
  #00   ;1C7
  #00   ;1C8
  #00   ;1C9
  #00   ;1CA
  #00   ;1CB
  #00   ;1CC
  #00   ;1CD
  #00   ;1CE
  #00   ;1CF
  #00   ;1D0
  #00   ;1D1
  #00   ;1D2
  #00   ;1D3
  #00   ;1D4
  #00   ;1D5
  #00   ;1D6
  #00   ;1D7
  #00   ;1D8
  #00   ;1D9
  #00   ;1DA
  #00   ;1DB
  #00   ;1DC
  #00   ;1DD
  #00   ;1DE
  #00   ;1DF
  #00   ;1E0
  #00   ;1E1
  #00   ;1E2
  #00   ;1E3
  #00   ;1E4
  #00   ;1E5
  #00   ;1E6
  #00   ;1E7
  #00   ;1E8
  #00   ;1E9
  #00   ;1EA
  #00   ;1EB
  #00   ;1EC
  #00   ;1ED
  #00   ;1EE
  #00   ;1EF
  #00   ;1F0
  #00   ;1F1
  #00   ;1F2
  #00   ;1F3
  #00   ;1F4
  #00   ;1F5
  #00   ;1F6
  #00   ;1F7
  #00   ;1F8
  #00   ;1F9
  #00   ;1FA
  #00   ;1FB
  #00   ;1FC
  #00   ;1FD
  #00   ;1FE
  #00   ;1FF
  #00   ;200
  #00   ;201
  #00   ;202
  #00   ;203
  #00   ;204
  #00   ;205
  #00   ;206
  #00   ;207
  #00   ;208
  #00   ;209
  #00   ;20A
  #00   ;20B
  #00   ;20C
  #00   ;20D
  #00   ;20E
  #00   ;20F
  #00   ;210
  #00   ;211
  #00   ;212
  #00   ;213
  #00   ;214
  #00   ;215
  #00   ;216
  #00   ;217
  #00   ;218
  #7F   ;219
  #00   ;21A
  #BE   ;21B
  #01   ;21C
  #8F   ;21D
  #01   ;21E
  #90   ;21F
  #01   ;220
  #91   ;221
  #01   ;222
  #92   ;223
  #01   ;224
  #93   ;225
  #01   ;226
  #94   ;227
  #01   ;228
  #95   ;229
  #01   ;22A
  #96   ;22B
  #01   ;22C
  #97   ;22D
  #01   ;22E
  #98   ;22F
  #01   ;230
  #99   ;231
  #01   ;232
  #9A   ;233
  #01   ;234
  #9B   ;235
  #01   ;236
  #9C   ;237
  #01   ;238
  #9D   ;239
  #01   ;23A
  #A3   ;23B
  #01   ;23C
  #A4   ;23D
  #01   ;23E
  #A5   ;23F
  #01   ;240
  #A6   ;241
  #01   ;242
  #A7   ;243
  #01   ;244
  #C1   ;245
  #01   ;246
  #C2   ;247
  #01   ;248
  #C3   ;249
  #01   ;24A
  #C4   ;24B
  #01   ;24C
  #C5   ;24D
  #01   ;24E
  #C6   ;24F
  #01   ;250
  #C7   ;251
  #01   ;252
  #C8   ;253
  #01   ;254
  #C9   ;255
  #01   ;256
  #CA   ;257
  #01   ;258
  #CB   ;259
  #01   ;25A
  #CC   ;25B
  #01   ;25C
  #CD   ;25D
  #01   ;25E
  #CE   ;25F
  #01   ;260
  #CF   ;261
  #01   ;262
  #D5   ;263
  #01   ;264
  #D6   ;265
  #01   ;266
  #D7   ;267
  #01   ;268
  #D8   ;269
  #01   ;26A
  #D9   ;26B
  #01   ;26C
  #A3   ;26D
  #02   ;26E
  #A4   ;26F
  #02   ;270
  #A5   ;271
  #02   ;272
  #A6   ;273
  #02   ;274
  #A7   ;275
  #02   ;276
  #D5   ;277
  #02   ;278
  #D6   ;279
  #02   ;27A
  #D7   ;27B
  #02   ;27C
  #D8   ;27D
  #02   ;27E
  #D9   ;27F
  #02   ;280
  #80   ;281
  #00   ;282
  #81   ;283
  #00   ;284
  #82   ;285
  #00   ;286
  #83   ;287
  #00   ;288
  #84   ;289
  #00   ;28A
  #85   ;28B
  #00   ;28C
  #86   ;28D
  #00   ;28E
  #87   ;28F
  #00   ;290
  #88   ;291
  #00   ;292
  #89   ;293
  #00   ;294
  #8A   ;295
  #00   ;296
  #8B   ;297
  #00   ;298
  #8C   ;299
  #00   ;29A
  #8D   ;29B
  #00   ;29C
  #8E   ;29D
  #00   ;29E
  #8F   ;29F
  #00   ;2A0
  #90   ;2A1
  #00   ;2A2
  #91   ;2A3
  #00   ;2A4
  #92   ;2A5
  #00   ;2A6
  #93   ;2A7
  #00   ;2A8
  #94   ;2A9
  #00   ;2AA
  #95   ;2AB
  #00   ;2AC
  #96   ;2AD
  #00   ;2AE
  #97   ;2AF
  #00   ;2B0
  #98   ;2B1
  #00   ;2B2
  #99   ;2B3
  #00   ;2B4
  #9A   ;2B5
  #00   ;2B6
  #9B   ;2B7
  #00   ;2B8
  #9C   ;2B9
  #00   ;2BA
  #9D   ;2BB
  #00   ;2BC
  #9E   ;2BD
  #00   ;2BE
  #9F   ;2BF
  #00   ;2C0
  #A0   ;2C1
  #00   ;2C2
  #A1   ;2C3
  #00   ;2C4
  #A2   ;2C5
  #00   ;2C6
  #A3   ;2C7
  #00   ;2C8
  #A4   ;2C9
  #00   ;2CA
  #A5   ;2CB
  #00   ;2CC
  #A6   ;2CD
  #00   ;2CE
  #A7   ;2CF
  #00   ;2D0
  #A8   ;2D1
  #00   ;2D2
  #A9   ;2D3
  #00   ;2D4
  #AA   ;2D5
  #00   ;2D6
  #AB   ;2D7
  #00   ;2D8
  #AC   ;2D9
  #00   ;2DA
  #AD   ;2DB
  #00   ;2DC
  #AE   ;2DD
  #00   ;2DE
  #AF   ;2DF
  #00   ;2E0
  #B0   ;2E1
  #00   ;2E2
  #B1   ;2E3
  #00   ;2E4
  #B2   ;2E5
  #00   ;2E6
  #B3   ;2E7
  #00   ;2E8
  #B4   ;2E9
  #00   ;2EA
  #B5   ;2EB
  #00   ;2EC
  #B6   ;2ED
  #00   ;2EE
  #B7   ;2EF
  #00   ;2F0
  #B8   ;2F1
  #00   ;2F2
  #B9   ;2F3
  #00   ;2F4
  #BA   ;2F5
  #00   ;2F6
  #BB   ;2F7
  #00   ;2F8
  #BC   ;2F9
  #00   ;2FA
  #BD   ;2FB
  #00   ;2FC
  #BE   ;2FD
  #00   ;2FE
  #BF   ;2FF
  #00   ;300
  #C0   ;301
  #00   ;302
  #C1   ;303
  #00   ;304
  #C2   ;305
  #00   ;306
  #C3   ;307
  #00   ;308
  #C4   ;309
  #00   ;30A
  #C5   ;30B
  #00   ;30C
  #C6   ;30D
  #00   ;30E
  #C7   ;30F
  #00   ;310
  #C8   ;311
  #00   ;312
  #C9   ;313
  #00   ;314
  #CA   ;315
  #00   ;316
  #CB   ;317
  #00   ;318
  #CC   ;319
  #00   ;31A
  #CD   ;31B
  #00   ;31C
  #CE   ;31D
  #00   ;31E
  #CF   ;31F
  #00   ;320
  #D0   ;321
  #00   ;322
  #D1   ;323
  #00   ;324
  #D2   ;325
  #00   ;326
  #D3   ;327
  #00   ;328
  #D4   ;329
  #00   ;32A
  #D5   ;32B
  #00   ;32C
  #D6   ;32D
  #00   ;32E
  #D7   ;32F
  #00   ;330
  #D8   ;331
  #00   ;332
  #D9   ;333
  #00   ;334
  #DA   ;335
  #00   ;336
  #DB   ;337
  #00   ;338
  #DC   ;339
  #00   ;33A
  #DD   ;33B
  #00   ;33C
  #DE   ;33D
  #00   ;33E
  #DF   ;33F
  #00   ;340
  #E0   ;341
  #00   ;342
  #E1   ;343
  #00   ;344
  #E2   ;345
  #00   ;346
  #E3   ;347
  #00   ;348
  #E4   ;349
  #00   ;34A
  #E5   ;34B
  #00   ;34C
  #E6   ;34D
  #00   ;34E
  #E7   ;34F
  #00   ;350
  #E8   ;351
  #00   ;352
  #E9   ;353
  #00   ;354
  #EA   ;355
  #00   ;356
  #EB   ;357
  #00   ;358
  #EC   ;359
  #00   ;35A
  #ED   ;35B
  #00   ;35C
  #EE   ;35D
  #00   ;35E
  #EF   ;35F
  #00   ;360
  #F0   ;361
  #00   ;362
  #F1   ;363
  #00   ;364
  #F2   ;365
  #00   ;366
  #F3   ;367
  #00   ;368
  #F4   ;369
  #00   ;36A
  #F5   ;36B
  #00   ;36C
  #F6   ;36D
  #00   ;36E
  #F7   ;36F
  #00   ;370
  #F8   ;371
  #00   ;372
  #F9   ;373
  #00   ;374
  #FA   ;375
  #00   ;376
  #FB   ;377
  #00   ;378
  #FC   ;379
  #00   ;37A
  #FD   ;37B
  #00   ;37C
  #FE   ;37D
  #00   ;37E
  #FF   ;37F
  #00   ;380
  #FF   ;381
  #7F   ;382
  #1A   ;383
  #00   ;384
  #FF   ;385
  #7F   ;386
  #1A   ;387
  #00   ;388
  #FF   ;389
  #7F   ;38A
  #1A   ;38B
  #00   ;38C
  #FF   ;38D
  #7F   ;38E
  #1A   ;38F
  #00   ;390
  #FF   ;391
  #7F   ;392
  #1A   ;393
  #00   ;394
  #FF   ;395
  #7F   ;396
  #1A   ;397
  #00   ;398
  #FF   ;399
  #7F   ;39A
  #1A   ;39B
  #00   ;39C
  #FF   ;39D
  #7F   ;39E
  #1A   ;39F
  #00   ;3A0
  #FF   ;3A1
  #7F   ;3A2
  #1A   ;3A3
  #00   ;3A4
  #00   ;3A5
  #7C   ;3A6
  #1A   ;3A7
  #00   ;3A8
  #FF   ;3A9
  #7F   ;3AA
  #1A   ;3AB
  #00   ;3AC
  #FF   ;3AD
  #7F   ;3AE
  #1A   ;3AF
  #00   ;3B0
  #FF   ;3B1
  #7F   ;3B2
  #1A   ;3B3
  #00   ;3B4
  #FF   ;3B5
  #7F   ;3B6
  #1A   ;3B7
  #00   ;3B8
  #FF   ;3B9
  #7F   ;3BA
  #1A   ;3BB
  #00   ;3BC
  #FF   ;3BD
  #7F   ;3BE
  #1A   ;3BF
  #00   ;3C0
  #FF   ;3C1
  #7F   ;3C2
  #1A   ;3C3
  #00   ;3C4
  #FF   ;3C5
  #7F   ;3C6
  #1A   ;3C7
  #00   ;3C8
  #FF   ;3C9
  #7F   ;3CA
  #1A   ;3CB
  #00   ;3CC
  #FF   ;3CD
  #7F   ;3CE
  #1A   ;3CF
  #00   ;3D0
  #FF   ;3D1
  #7F   ;3D2
  #1A   ;3D3
  #00   ;3D4
  #FF   ;3D5
  #7F   ;3D6
  #1A   ;3D7
  #00   ;3D8
  #FF   ;3D9
  #7F   ;3DA
  #1A   ;3DB
  #00   ;3DC
  #FF   ;3DD
  #7F   ;3DE
  #1A   ;3DF
  #00   ;3E0
  #FF   ;3E1
  #7F   ;3E2
  #1A   ;3E3
  #00   ;3E4
  #FF   ;3E5
  #7F   ;3E6
  #1A   ;3E7
  #00   ;3E8
  #FF   ;3E9
  #7F   ;3EA
  #1A   ;3EB
  #00   ;3EC
  #FF   ;3ED
  #7F   ;3EE
  #1A   ;3EF
  #00   ;3F0
  #FF   ;3F1
  #7F   ;3F2
  #1A   ;3F3
  #00   ;3F4
  #FF   ;3F5
  #7F   ;3F6
  #1A   ;3F7
  #00   ;3F8
  #FF   ;3F9
  #7F   ;3FA
  #1A   ;3FB
  #00   ;3FC
  #FF   ;3FD
  #7F   ;3FE
  #1A   ;3FF
  #00   ;400
  #FF   ;401
  #FF   ;402
  #FF   ;403
  #FF   ;404
  #FF   ;405
  #FF   ;406
  #FF   ;407
  #FF   ;408
  #FF   ;409
  #FF   ;40A
  #FF   ;40B
  #FF   ;40C
  #FF   ;40D
  #FF   ;40E
  #FF   ;40F
  #FF   ;410
  #FF   ;411
  #FF   ;412
  #FF   ;413
  #FF   ;414
  #FF   ;415
  #FF   ;416
  #FF   ;417
  #FF   ;418
  #FF   ;419
  #FF   ;41A
  #FF   ;41B
  #FF   ;41C
  #FF   ;41D
  #FF   ;41E
  #FF   ;41F
  #FF   ;420
  #FF   ;421
  #FF   ;422
  #FF   ;423
  #FF   ;424
  #FF   ;425
  #FF   ;426
  #FF   ;427
  #FF   ;428
  #FF   ;429
  #FF   ;42A
  #FF   ;42B
  #FF   ;42C
  #FF   ;42D
  #FF   ;42E
  #FF   ;42F
  #FF   ;430
  #FF   ;431
  #FF   ;432
  #FF   ;433
  #FF   ;434
  #FF   ;435
  #FF   ;436
  #FF   ;437
  #FF   ;438
  #FF   ;439
  #FF   ;43A
  #FF   ;43B
  #FF   ;43C
  #FF   ;43D
  #FF   ;43E
  #FF   ;43F
  #FF   ;440
  #FF   ;441
  #FF   ;442
  #FF   ;443
  #FF   ;444
  #FF   ;445
  #FF   ;446
  #FF   ;447
  #FF   ;448
  #FF   ;449
  #FF   ;44A
  #FF   ;44B
  #FF   ;44C
  #FF   ;44D
  #F7   ;44E
  #FF   ;44F
  #FF   ;450
  #FF   ;451
  #FF   ;452
  #FF   ;453
  #FF   ;454
  #FF   ;455
  #FF   ;456
  #FF   ;457
  #FF   ;458
  #FF   ;459
  #FF   ;45A
  #FF   ;45B
  #FF   ;45C
  #FF   ;45D
  #FF   ;45E
  #FF   ;45F
  #FF   ;460
  #FF   ;461
  #FF   ;462
  #FF   ;463
  #FF   ;464
  #FF   ;465
  #DF   ;466
  #FF   ;467
  #FF   ;468
  #FF   ;469
  #FF   ;46A
  #FF   ;46B
  #FF   ;46C
  #FF   ;46D
  #FF   ;46E
  #FF   ;46F
  #FF   ;470
  #FF   ;471
  #FF   ;472
  #FF   ;473
  #FF   ;474
  #FF   ;475
  #FF   ;476
  #FF   ;477
  #FF   ;478
  #FF   ;479
  #FF   ;47A
  #FF   ;47B
  #FF   ;47C
  #FF   ;47D
  #FF   ;47E
  #FF   ;47F
  #FF   ;480
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Bank 1 entry points"; rs1-baserom RUNBOOK.md "Banks 2, 3 and 18"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields".

code_001300 {
    JSR $&code_00135E
    LDX #$0009
    LDY #$0000
    JSR $&code_001F42
    BRA loc_00131A

  code_00130E:
    JSR $&code_00135E
    LDX #$000A
    LDY #$0000
    JSR $&code_001F42

  loc_00131A:
    LDA $16B8
    BEQ code_001333
    DEC 
    BEQ code_001326
    JML $@bank03_slots_8000.Bank03_Slot_8006
}

code_001326 {
    LDX #$0100
    LDY #$0000
    JSR $&code_001F2A
    JML $@bank01_entry.Bank01_Thunk_8002
}

code_001333 {
    JML $@bank01_entry.Bank01_Entry_8000
}

code_001337 {
    JSR $&code_00135E

  loc_00133A:
    LDX #$000B
    LDY #$0000
    JSR $&code_001F42
    BRA loc_00133A

  Bank00_Thunk_9345:
    JSR $&code_001F2A
    RTL 
}

code_001349 {
    PHA 
    PHX 
    PHY 
    LDX $1990
    JSR $&code_001F2A
    PLY 
    PLX 
    PLA 
    RTL 
}

Bank00_Thunk_9356 {
    JSR $&code_00135E
    RTL 
}

Bank00_Thunk_935A {
    JSR $&code_00138A
    RTL 
}

code_00135E {
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    LDA #$00
    STA $NMITIMEN
    LDA #$80
    STA $INIDISP
    LDX #$2000
    JSR $&module_00_C708.code_004A8C
    STZ $9B
    JSR $&Bank00_Sub_9848
    JSR $&code_000C6D
    LDA #$00
    STA $INIDISP
    LDA #$81
    STA $NMITIMEN
    RTS 
}

code_00138A {
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    LDA #$0F

  loc_001395:
    PHA 
    LDA #$03

  loc_001398:
    JSL $@code_000003
    DEC 
    BNE loc_001398
    PLA 
    DEC 
    STA $INIDISP
    BNE loc_001395
    LDA #$00
    STA $NMITIMEN
    LDA #$80
    STA $INIDISP
    LDX #$2000
    JSR $&module_00_C708.code_004A8C
    STZ $9B
    JSR $&Bank00_Sub_9848
    JSR $&code_000C6D
    LDA #$00
    STA $INIDISP
    LDA #$81
    STA $NMITIMEN
    RTS 
}

code_0013C9 {
    PHP 
    PHD 
    PHB 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    LDA $region_unlock_word
    ORA $109E
    BEQ loc_0013E5
    LDA #$00
    JSR $&map_screen.code_0065EE
    JSR $&code_001A5E

  loc_0013E5:
    PLB 
    PLD 
    PLP 
    RTL 
}

code_0013E9 {
    PHD 
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    PLA 
    JSR $&map_screen.code_006612
    JSR $&code_001A5E
    PLB 
    PLD 
    RTL 
}

code_0013FF {
    PHD 
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    PLA 
    JSR $&map_screen.MapScreen_Load
    JSR $&code_001A5E
    PLB 
    PLD 
    RTL 
}

Bank00_Shared_9415 {
    RTL 
}

code_001416 {
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSL $@bank03_slots_b800.code_01B9B1
    RTL 
}

code_001424 {
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSL $@bank03_slots_b800.code_01BB3E
    RTL 
}

code_001432 {
    PHP 
    PHB 
    PHD 
    SEP #$20
    REP #$10
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSL $@bank03_slots_b800.code_01B980
    PLD 
    PLB 
    PLP 
    RTL 
}

Bank00_Thunk_944A {
    JSR $&Bank00_Sub_9848
    RTL 
}

Bank00_Thunk_944E {
    JSR $&module_00_C708.code_004A8C
    RTL 
}

Bank00_Thunk_9452 {
    JSR $&code_0037F0
    RTL 
}
---------------------------------------------

binary_001456 [
  #FF   ;00
  #7F   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #FF   ;08
  #7F   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #1F   ;0E
  #00   ;0F
  #FF   ;10
  #7F   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #E0   ;16
  #03   ;17
  #FF   ;18
  #7F   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #1F   ;1E
  #7C   ;1F
  #FF   ;20
  #7F   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #1F   ;26
  #00   ;27
  #FF   ;28
  #7F   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #7C   ;2F
  #FF   ;30
  #7F   ;31
  #00   ;32
  #00   ;33
  #00   ;34
  #00   ;35
  #FF   ;36
  #03   ;37
  #FF   ;38
  #7F   ;39
  #00   ;3A
  #00   ;3B
  #00   ;3C
  #00   ;3D
  #1F   ;3E
  #00   ;3F
  #FF   ;40
  #7F   ;41
  #00   ;42
  #00   ;43
  #00   ;44
  #00   ;45
  #FF   ;46
  #7F   ;47
  #FF   ;48
  #7F   ;49
  #00   ;4A
  #00   ;4B
  #00   ;4C
  #00   ;4D
  #00   ;4E
  #00   ;4F
  #FF   ;50
  #7F   ;51
  #00   ;52
  #00   ;53
  #00   ;54
  #00   ;55
  #00   ;56
  #00   ;57
  #FF   ;58
  #7F   ;59
  #00   ;5A
  #00   ;5B
  #00   ;5C
  #00   ;5D
  #00   ;5E
  #00   ;5F
  #00   ;60
  #38   ;61
  #84   ;62
  #10   ;63
  #F0   ;64
  #2D   ;65
  #F9   ;66
  #4A   ;67
  #75   ;68
  #36   ;69
  #53   ;6A
  #3A   ;6B
  #11   ;6C
  #32   ;6D
  #AE   ;6E
  #25   ;6F
  #6C   ;70
  #1D   ;71
  #12   ;72
  #2A   ;73
  #69   ;74
  #39   ;75
  #F7   ;76
  #66   ;77
  #AD   ;78
  #41   ;79
  #E7   ;7A
  #1C   ;7B
  #11   ;7C
  #36   ;7D
  #CD   ;7E
  #35   ;7F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_0014D6 {
    PHY 
    PHX 
    LDA #$00
    STA $16B1
    LDX #$0000
    LDA #$24

  loc_0014E2:
    STZ $168D, X
    INX 
    DEC 
    BNE loc_0014E2
    JSL $@bank02_entry.Bank02_Thunk_8010
    LDX #$0000
    STX $E4
    PLX 
    PLY 
    RTS 
}

code_0014F5 {
    PHY 
    PHX 
    LDA #$06
    LDX #$0000

  loc_0014FC:
    PHA 
    PHX 
    LDA $000D, X
    AND #$40
    STA $16DC
    LDA $party_record0_character_id, X
    REP #$20
    AND #$00FF
    ORA #$0100
    SEP #$20
    JSR $&code_00153D
    REP #$20
    PLA 
    CLC 
    ADC #$0080
    TAX 
    SEP #$20
    PLA 
    DEC 
    BNE loc_0014FC
    JSR $&module_00_C708.code_005D5B
    LDA #$E0
    STA $CGADD
    LDX #$0000
    LDA #$00

  loc_001531:
    STA $CGDATA
    INX 
    CPX #$0020
    BCC loc_001531
    PLX 
    PLY 
    RTS 
}

code_00153D {
    PHA 
    LDA $16DC
    BEQ loc_001547
    XBA 
    LDA #$22
    XBA 

  loc_001547:
    PLA 
    REP #$20
    STA $1F
    SEP #$20
    JSL $@bank02_entry.Bank02_Thunk_8014
    CPX #$0000
    BEQ loc_00157B
    LDA $16B1
    STA $1C
    ASL 
    CLC 
    ADC $1C
    REP #$20
    AND #$00FF
    ADC #$168D
    STA $1C
    LDA $1F
    STA ($1C)
    SEP #$20
    INC $1C
    INC $1C
    LDA $20
    STA ($1C)
    INC $16B1

  loc_00157B:
    LDA $16DC
    BEQ loc_0015BA
    LDA #$80
    TRB $04
    LDA #$A0
    STA $16C8
    LDA $16B1
    DEC 
    AND #$07
    ASL 
    ASL 
    ASL 
    ASL 
    ADC #$80
    STA $16C9
    LDA #$00
    STA $DMAP7
    LDA #$22
    STA $BBAD7
    LDX #$&object_palettes_a000+1140
    STX $A1T7L
    LDA #$^object_palettes_a000
    STA $A1B7
    LDX #$0020
    STX $DAS7L
    LDA #$80
    TSB $04
    JSR $&module_00_C708.code_005D5B

  loc_0015BA:
    RTS 
}

code_0015BB {
    STA $22
    LDA $120F
    BEQ loc_001613
    PHY 
    PHX 
    LDA $22
    ASL 
    CLC 
    ADC $22
    REP #$20
    AND #$00FF
    ADC #$168D
    PHX 
    TAX 
    LDA $party_record0_name_lo, X
    STA $16CB
    XBA 
    PLX 
    SEP #$20
    PHA 
    JSR $&code_001614
    LDY $E4
    LDA $22
    ASL 
    STA $23
    PHX 
    LDX #$0708
    STX $EA
    PLX 
    LDA $1D
    PHA 
    PHY 
    JSR $&code_001668
    PLY 
    PLA 
    STA $1D
    PLA 
    ASL 
    ASL 
    ASL 
    ASL 
    JSR $&code_001614
    INC $23
    PHX 
    LDX #$0928
    STX $EA
    PLX 
    JSR $&code_001668
    STY $E4
    PLX 
    PLY 

  loc_001613:
    RTS 
}

code_001614 {
    PHA 
    LDA $16CB
    REP #$20
    AND #$00FF
    TAX 
    LDA $@display_objects.display_object_aux_views, X
    SEP #$20
    CMP #$80
    BCC loc_001656
    SEC 
    SBC #$80
    ASL 
    ASL 
    ASL 
    ASL 
    STA $46
    PLA 
    LSR 
    LSR 
    LSR 
    LSR 
    CLC 
    ADC $46
    REP #$20
    AND #$00FF
    TAX 
    LDA $@sprite_windows.data_09FDA0, X
    AND #$00FF
    ASL 
    STA $46
    ASL 
    ASL 
    CLC 
    ADC $46
    CLC 
    ADC #$0120
    TAX 
    SEP #$20
    RTS 

  loc_001656:
    PLA 
    REP #$20
    AND #$00F0
    LSR 
    STA $46
    LSR 
    LSR 
    CLC 
    ADC $46
    TAX 
    SEP #$20
    RTS 
}

code_001668 {
    LDA #$7F
    STA $EC
    LDA $@sprite_windows.data_09FD09, X
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0F
    SEC 
    SBC #$08
    STA $25
    LDA $@sprite_windows.data_09FD09, X
    AND #$0F
    SEC 
    SBC #$08
    STA $26
    LDA $23
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$00C0
    STA $1F
    SEP #$20
    LDA #$03
    STA $22

  loc_00169C:
    LDA #$00

  loc_00169E:
    PHA 
    LDA $@sprite_windows.data_09FD00, X
    BEQ loc_0016CA
    PLA 
    PHA 
    CLC 
    ADC $1C
    CLC 
    ADC $25
    STA [$EA], Y
    INY 
    LDA $1D
    CLC 
    ADC $26
    STA [$EA], Y
    INY 
    LDA $1F
    STA [$EA], Y
    INC $1F
    INY 
    LDA $23
    AND #$0E
    ORA $20
    ORA #$30
    STA [$EA], Y
    INY 

  loc_0016CA:
    INX 
    PLA 
    CLC 
    ADC #$08
    CMP #$18
    BNE loc_00169E
    LDA $1D
    CLC 
    ADC #$08
    STA $1D
    DEC $22
    BNE loc_00169C
    RTS 
}
---------------------------------------------

binary_0016DF [
  #FF   ;00
  #FF   ;01
  #FF   ;02
  #FF   ;03
  #FF   ;04
  #FF   ;05
  #FF   ;06
  #FF   ;07
  #FF   ;08
  #7F   ;09
  #FF   ;0A
  #FF   ;0B
  #FF   ;0C
  #FF   ;0D
  #FF   ;0E
  #FF   ;0F
  #FF   ;10
  #FF   ;11
  #FF   ;12
  #FF   ;13
  #FF   ;14
  #FF   ;15
  #FF   ;16
  #FF   ;17
  #FF   ;18
  #FF   ;19
  #FF   ;1A
  #FF   ;1B
  #FF   ;1C
  #FF   ;1D
  #FF   ;1E
  #FF   ;1F
  #FF   ;20
  #FB   ;21
  #D2   ;22
  #6E   ;23
  #FB   ;24
  #40   ;25
  #09   ;26
  #98   ;27
  #DB   ;28
  #D7   ;29
  #F4   ;2A
  #23   ;2B
  #EF   ;2C
  #B4   ;2D
  #B1   ;2E
  #53   ;2F
  #D0   ;30
  #FB   ;31
  #F6   ;32
  #FB   ;33
  #6E   ;34
  #21   ;35
  #1F   ;36
  #BB   ;37
  #00   ;38
  #58   ;39
  #84   ;3A
  #57   ;3B
  #A0   ;3C
  #75   ;3D
  #64   ;3E
  #63   ;3F
  #BB   ;40
  #EF   ;41
  #BF   ;42
  #EE   ;43
  #DC   ;44
  #79   ;45
  #65   ;46
  #03   ;47
  #FA   ;48
  #33   ;49
  #19   ;4A
  #37   ;4B
  #46   ;4C
  #F1   ;4D
  #97   ;4E
  #C7   ;4F
  #ED   ;50
  #DF   ;51
  #EF   ;52
  #76   ;53
  #BF   ;54
  #26   ;55
  #9A   ;56
  #D8   ;57
  #D3   ;58
  #A4   ;59
  #57   ;5A
  #19   ;5B
  #C8   ;5C
  #B6   ;5D
  #F6   ;5E
  #95   ;5F
  #0D   ;60
  #FF   ;61
  #FF   ;62
  #CF   ;63
  #35   ;64
  #CE   ;65
  #F6   ;66
  #71   ;67
  #CF   ;68
  #8C   ;69
  #D4   ;6A
  #CB   ;6B
  #26   ;6C
  #A5   ;6D
  #CC   ;6E
  #7B   ;6F
  #CF   ;70
  #7C   ;71
  #9D   ;72
  #DC   ;73
  #F4   ;74
  #AC   ;75
  #2E   ;76
  #0F   ;77
  #70   ;78
  #51   ;79
  #2A   ;7A
  #8C   ;7B
  #C9   ;7C
  #A3   ;7D
  #E6   ;7E
  #80   ;7F
  #F4   ;80
  #FE   ;81
  #BE   ;82
  #DE   ;83
  #FB   ;84
  #96   ;85
  #4C   ;86
  #7F   ;87
  #47   ;88
  #3F   ;89
  #01   ;8A
  #84   ;8B
  #AE   ;8C
  #58   ;8D
  #97   ;8E
  #6E   ;8F
  #5A   ;90
  #ED   ;91
  #DF   ;92
  #BF   ;93
  #DF   ;94
  #3A   ;95
  #B7   ;96
  #87   ;97
  #C1   ;98
  #EA   ;99
  #A7   ;9A
  #5F   ;9B
  #75   ;9C
  #FD   ;9D
  #57   ;9E
  #30   ;9F
  #84   ;A0
  #6F   ;A1
  #FE   ;A2
  #F2   ;A3
  #E9   ;A4
  #ED   ;A5
  #CB   ;A6
  #90   ;A7
  #57   ;A8
  #59   ;A9
  #71   ;AA
  #F2   ;AB
  #C8   ;AC
  #FC   ;AD
  #5F   ;AE
  #F7   ;AF
  #F7   ;B0
  #B6   ;B1
  #3F   ;B2
  #5B   ;B3
  #F3   ;B4
  #99   ;B5
  #29   ;B6
  #5C   ;B7
  #CF   ;B8
  #70   ;B9
  #80   ;BA
  #D7   ;BB
  #BE   ;BC
  #97   ;BD
  #13   ;BE
  #DF   ;BF
  #B7   ;C0
  #AB   ;C1
  #6F   ;C2
  #BF   ;C3
  #98   ;C4
  #2F   ;C5
  #D1   ;C6
  #FC   ;C7
  #F1   ;C8
  #AB   ;C9
  #37   ;CA
  #20   ;CB
  #16   ;CC
  #78   ;CD
  #94   ;CE
  #FB   ;CF
  #F6   ;D0
  #EB   ;D1
  #7B   ;D2
  #3D   ;D3
  #EF   ;D4
  #6C   ;D5
  #82   ;D6
  #9A   ;D7
  #4E   ;D8
  #CC   ;D9
  #EF   ;DA
  #7C   ;DB
  #70   ;DC
  #5C   ;DD
  #AC   ;DE
  #8E   ;DF
  #05   ;E0
  #3B   ;E1
  #DD   ;E2
  #FE   ;E3
  #9D   ;E4
  #E4   ;E5
  #D8   ;E6
  #EA   ;E7
  #48   ;E8
  #BB   ;E9
  #E2   ;EA
  #27   ;EB
  #57   ;EC
  #19   ;ED
  #EB   ;EE
  #2B   ;EF
  #DF   ;F0
  #DD   ;F1
  #FB   ;F2
  #FF   ;F3
  #E9   ;F4
  #FA   ;F5
  #C9   ;F6
  #45   ;F7
  #20   ;F8
  #76   ;F9
  #04   ;FA
  #89   ;FB
  #0F   ;FC
  #83   ;FD
  #5B   ;FE
  #25   ;FF
  #3E   ;100
  #E6   ;101
  #BF   ;102
  #F4   ;103
  #BB   ;104
  #B6   ;105
  #49   ;106
  #24   ;107
  #35   ;108
  #AA   ;109
  #30   ;10A
  #4D   ;10B
  #F5   ;10C
  #7A   ;10D
  #DE   ;10E
  #F6   ;10F
  #57   ;110
  #FF   ;111
  #F2   ;112
  #FF   ;113
  #1C   ;114
  #5A   ;115
  #99   ;116
  #C1   ;117
  #0D   ;118
  #2A   ;119
  #0E   ;11A
  #32   ;11B
  #7D   ;11C
  #7D   ;11D
  #9B   ;11E
  #F6   ;11F
  #4E   ;120
]
---------------------------------------------

Bank00_SecondJumps {
    JMP $&code_00184C
}

code_001803 {
    JMP $&code_001A0C
}

code_001806 {
    JMP $&code_000B00
}
---------------------------------------------

binary_001809 {
    JMP $&code_001300
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

code_00180C {
    JMP $&Bank00_Thunk_9345
}

code_00180F {
    JMP $&Bank00_Thunk_9452
}
---------------------------------------------

binary_001812 {
    JMP $&module_00_C708.code_004AC5
}

code_001815 {
    JMP $&Bank00_Thunk_9356
}

code_001818 {
    JMP $&code_001349
}
---------------------------------------------

code_00181B {
    JMP $&event_interpreter.code_005D7C
}
---------------------------------------------

binary_00181E {
    JMP $&Bank00_Shared_9415
}

code_001821 {
    JMP $&code_001416
}

code_001824 {
    JMP $&code_001424
}
---------------------------------------------

code_001827 {
    JMP $&code_001432
}

code_00182A {
    JMP $&code_0013C9
}
---------------------------------------------

binary_00182D {
    JMP $&code_0013E9
}

code_001830 {
    JMP $&code_0013FF
}
---------------------------------------------

code_001833 {
    JMP $&code_001300
}

code_001836 {
    JMP $&code_00130E
}
---------------------------------------------

binary_001839 {
    JMP $&Bank00_Sub_9848
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Finishing banks 0 and 1".

code_00183C {
    JMP $&Bank00_Thunk_944A
}

code_00183F {
    JMP $&Bank00_Thunk_944E
}

code_001842 {
    JMP $&code_001337
}

code_001845 {
    JMP $&Bank00_Thunk_935A
}

Bank00_Sub_9848 {
    JSR $&code_001A5E
    RTS 
}

code_00184C {
    LDA #$01
    TRB $05
    LDA #$41
    STA $DMAP0
    LDA #$26
    STA $BBAD0
    LDX #$0000
    STX $A1T0L
    LDA #$7F
    STA $A1B0
    STA $DASB0
    LDA #$01
    TSB $05
    RTS 
}

code_00186D {
    JSR $&code_0018AF
    LDA $1600, Y
    BEQ loc_0018AE
    PHY 
    LDA #$00
    STA $1600, Y
    LDA $1602, Y
    STA $1F
    STZ $20
    LDA $1601, Y
    REP #$20
    ASL 
    AND #$01FF
    CLC 
    ADC #$0010
    TAX 
    INC 
    INC 
    TAY 
    LDA #$00FF
    STA $7F0000, X
    LDA $1F
    DEC 
    ASL 
    DEC 
    PHB 
    MVN #$7F, #$7F
    PLB 
    PLY 
    STZ $1C
    STZ $28
    SEP #$20
    JSR $&code_000C3A

  loc_0018AE:
    RTS 
}

code_0018AF {
    XBA 
    REP #$20
    ROR 
    ROR 
    ROR 
    AND #$0020
    TAY 
    SEP #$20
    RTS 
}

code_0018BC {
    LDA $8C
    JSR $&code_0018AF
    LDA $1600, Y
    BEQ loc_0018C7
    RTS 

  loc_0018C7:
    INC 
    STA $1600, Y
    LDA $8C
    BNE loc_0018D8
    LDA $0F
    BEQ loc_0018D8
    LDA #$10
    STA $1600

  loc_0018D8:
    JSR $&module_00_C708.code_004708
    JSR $&code_002334
    LDA $8A
    ASL 
    CLC 
    ADC $8C
    ASL 
    ASL 
    ASL 
    STA $1F
    STZ $20
    LDX $1F
    LDA $&binary_001E4A, X
    STA $82
    LDA $&binary_001E4A+1, X
    STA $7C
    LDA $&binary_001E4A+2, X
    STA $84
    CLC 
    ADC #$10
    STA $1602, Y
    LDA $&binary_001E4A+3, X
    STA $1603, Y
    LDA $&binary_001E4A+4, X
    STA $1604, Y
    LDA $&binary_001E4A+5, X
    STA $1605, Y
    LDA $&binary_001E4A+6, X
    STA $1606, Y
    LDA $1604, Y
    DEC 
    DEC 
    ASL 
    ASL 
    ASL 
    STA $22
    PHY 
    JSR $&code_001932
    PLY 
    LDA $22
    STA $1601, Y
    JSR $&code_000B40
    RTS 
}

code_001932 {
    LDA $1600, Y
    CMP #$10
    BNE loc_00193A
    RTS 

  loc_00193A:
    LDA #$00
    STA $7D
    LDA #$00
    STA $85
    LDA #$00
    XBA 
    LDA $82
    DEC 
    ASL 
    ASL 
    TAX 
    LDA $8C
    BNE loc_00196B
    LDA $8A
    BIT #$01
    BEQ loc_00196B
    CMP #$01
    BNE loc_001962
    LDA $&binary_001E4A+C0, X
    CLC 
    ADC $16D5
    BRA loc_00196E

  loc_001962:
    LDA $&binary_001E4A+C0, X
    SEC 
    SBC $16D5
    BRA loc_00196E

  loc_00196B:
    LDA $&binary_001E4A+C0, X

  loc_00196E:
    STA $86
    STA $160D, Y
    LDA $&binary_001E4A+C1, X
    STA $88
    STA $160E, Y
    LDA $&binary_001E4A+C2, X
    STA $80
    STZ $81
    STA $160C, Y
    LDY $80
    CPY #$0040
    BCC loc_00199F
    LDA $88
    STA $7E
    STZ $7F
    LDX $7E
    STX $22
    JSL $@code_000006
    JSR $&code_0019CD
    BRA loc_0019B0

  loc_00199F:
    LDA $88
    SEC 
    SBC $84
    STA $7E
    STZ $7F
    LDX $7E
    STX $22
    JSL $@code_000006

  loc_0019B0:
    LDA #$FF
    STA $16B9
    REP #$20
    LDA $@bank03_data_9df3.data_03A200+4
    STA $91
    SEP #$20
    JSR $&code_001D20
    LDY $80
    CPY #$0040
    BCS loc_0019CC
    JSR $&code_0019CD

  loc_0019CC:
    RTS 
}

code_0019CD {
    LDA #$8A
    STA $1C
    LDA #$9E
    STA $1D
    LDA #$00
    STA $1E
    LDA #$10

  loc_0019DB:
    PHA 
    LDA [$1C], Y
    CLC 
    ADC $86
    STA $7F0010, X
    INY 
    INX 
    CLC 
    ADC [$1C], Y
    STA $7F0010, X
    INX 
    INY 
    PLA 
    DEC 
    BNE loc_0019DB
    RTS 
}

code_0019F5 {
    REP #$20
    LDA #$0010
    STA $1C
    LDA #$00FF

  loc_0019FF:
    STA $7F0010, X
    INX 
    INX 
    DEC $1C
    BNE loc_0019FF
    SEP #$20
    RTS 
}

code_001A0C {
    LDY #$0000
    JSR $&code_001A19
    LDY #$0020
    JSR $&code_001A19
    RTS 
}

code_001A19 {
    LDA $1600, Y
    CMP #$FF
    BEQ loc_001A21
    RTS 

  loc_001A21:
    LDA $160B, Y
    INC 
    STA $160B, Y
    BIT #$10
    BNE code_001A40
    LDA $160D, Y
    STA $86
    LDA $160E, Y
    STA $88
    LDX $88
    JSL $@code_000006
    JSR $&code_0019F5
    RTS 

  code_001A40:
    LDA $160C, Y
    STA $80
    STZ $81
    LDA $160D, Y
    STA $86
    LDA $160E, Y
    STA $1288
    LDY $80
    LDX $88
    JSL $@code_000006
    JSR $&code_0019CD
    RTS 
}

code_001A5E {
    STZ $1600
    STZ $1620
    LDA #$E4
    STA $7F0000
    LDA #$10
    STA $7F0001
    LDA #$00
    STA $7F0002
    LDA #$FC
    STA $7F0003
    LDA #$D8
    STA $7F0004
    LDA #$00
    STA $7F0005
    LDA #$00
    STA $7F0006
    REP #$20
    LDX #$0010
    PHY 
    LDY #$0012
    LDA #$00FF
    STA $7F0010
    LDA #$01BD
    PHB 
    MVN #$7F, #$7F
    PLB 
    PLY 
    SEP #$20
    RTS 
}

code_001AAA {
    LDA $8C
    JSR $&code_0018AF
    LDA $1600, Y
    BEQ loc_001AB5
    RTS 

  loc_001AB5:
    JSR $&module_00_C708.code_004708
    JSR $&code_002334
    LDA $82
    STA $1C
    STZ $1D
    REP #$20
    ASL $1C
    ASL $1C
    ASL $1C
    ASL $1C
    SEP #$20
    LDX $1C
    LDA $@bank03_data_9df3.data_03A000+7, X
    INC 
    STA $1600, Y
    PHA 
    LDA $8C
    BNE loc_001AE9
    LDA $0F
    BEQ loc_001AE9
    LDA #$10
    STA $1600
    PLA 
    JMP $&code_001C52

  loc_001AE9:
    PLA 
    CMP #$02
    BNE loc_001AF1
    JMP $&code_001C52

  loc_001AF1:
    STZ $1C
    STZ $1F
    STZ $22
    STZ $28
    LDA $94
    STA $22
    ASL $22
    DEC $22
    CMP #$10
    BCC loc_001B07
    LDA #$0F

  loc_001B07:
    ASL 
    ASL 
    ASL 
    ASL 
    CMP #$80
    BCS loc_001B1D
    SEC 
    SBC #$08
    BCC loc_001B2D
    SEC 
    SBC $@bank03_data_9df3.data_03A000+2, X
    BCC loc_001B2D
    BRA loc_001B35

  loc_001B1D:
    CLC 
    ADC #$18
    BCS loc_001B35
    CLC 
    ADC $@bank03_data_9df3.data_03A000+2, X
    BCS loc_001B35
    CMP #$E0
    BCS loc_001B35

  loc_001B2D:
    INC $22
    INC $1C
    INC $1C
    INC $28

  loc_001B35:
    LDA $93
    STA $1F
    DEC $1F
    ASL $1F
    DEC $1F
    CMP #$09
    BCS loc_001B51
    INC $1C
    INC $1F
    INC $1F
    INC $1F
    INC $1F
    INC $1F
    INC $1F

  loc_001B51:
    ASL $1C
    ASL $1C
    ASL $1C
    ASL $1C
    ASL $1C
    STZ $1D
    PHX 
    LDX $1C
    STX $80
    PLX 
    LDA $1C
    STA $160C, Y
    LDA $1F
    ASL 
    ASL 
    ASL 
    STA $86
    STA $160D, Y
    LDA $22
    CMP #$1B
    BCC loc_001B7A
    LDA #$1A

  loc_001B7A:
    ASL 
    ASL 
    ASL 
    STA $1288
    STA $160E, Y
    LDA $@bank03_data_9df3.data_03A000, X
    PHX 
    ASL 
    ASL 
    STA $1F
    STZ $20
    LDX $1F
    REP #$20
    LDA $@bank03_data_9df3.data_03A200, X
    STA $91
    LDA $@bank03_data_9df3.data_03A200+2, X
    STA $16BA
    SEP #$20
    PLX 
    LDA $@bank03_data_9df3.data_03A000+1, X
    STA $1F
    LSR $1F
    LDA $86
    SEC 
    SBC $1F
    BCC loc_001BB6
    CLC 
    ADC #$08
    BRA loc_001BB8

  loc_001BB6:
    LDA #$10

  loc_001BB8:
    CMP #$10
    BCC loc_001BB6
    PHA 
    CLC 
    ADC $@bank03_data_9df3.data_03A000+1, X
    BCS loc_001BCC
    SEC 
    SBC #$F0
    BCC loc_001BD6
    SEC 
    SBC #$10

  loc_001BCC:
    CLC 
    ADC #$10
    STA $25
    PLA 
    SEC 
    SBC $25
    PHA 

  loc_001BD6:
    PLA 
    STA $7C
    STA $25
    LSR $25
    LSR $25
    LSR $25
    LDA $25
    CLC 
    ADC $@bank03_data_9df3.data_03A000+3, X
    STA $1603, Y
    LDA $@bank03_data_9df3.data_03A000+2, X
    STA $84
    CLC 
    ADC #$10
    STA $1602, Y
    LDA $@bank03_data_9df3.data_03A008+3, X
    BNE loc_001C04
    LDA #$FF
    STA $16B9
    BRA loc_001C0E

  loc_001C04:
    LDA $@bank03_data_9df3.data_03A000+2, X
    SEC 
    SBC #$08
    STA $16B9

  loc_001C0E:
    LDA $28
    BNE loc_001C1D
    LDA $88
    SEC 
    SBC $@bank03_data_9df3.data_03A000+2, X
    STA $7E
    BRA code_001C25

  loc_001C1D:
    LDA $1288
    STA $7E
    CLC 
    ADC #$10

  code_001C25:
    LSR 
    LSR 
    LSR 
    CLC 
    ADC $@bank03_data_9df3.data_03A000+4, X
    STA $1604, Y
    LDA $@bank03_data_9df3.data_03A000+5, X
    STA $1605, Y
    LDA $@bank03_data_9df3.data_03A000+6, X
    STA $1606, Y
    LDA $7E
    STA $1601, Y
    PHY 
    LDA $8F
    BNE loc_001C4B
    JSR $&code_001CE7

  loc_001C4B:
    STZ $8F
    JSR $&code_000B40
    PLY 
    RTS 
}

code_001C52 {
    PHX 
    LDX #$FFFF
    STX $80
    PLX 
    LDA #$FF
    STA $160C, Y
    STA $160D, Y
    STA $160E, Y
    STA $86
    STA $88
    LDA $@bank03_data_9df3.data_03A000, X
    PHX 
    ASL 
    ASL 
    STA $1F
    STZ $20
    LDX $1F
    REP #$20
    LDA $@bank03_data_9df3.data_03A200, X
    STA $91
    LDA $@bank03_data_9df3.data_03A200+2, X
    STA $16BA
    SEP #$20
    PLX 
    LDA $@bank03_data_9df3.data_03A008, X
    STA $7C
    STA $25
    LSR $25
    LSR $25
    LSR $25
    LDA $25
    CLC 
    ADC $@bank03_data_9df3.data_03A000+3, X
    STA $1603, Y
    LDA $@bank03_data_9df3.data_03A000+2, X
    STA $84
    STA $1602, Y
    LDA $@bank03_data_9df3.data_03A008+3, X
    BNE loc_001CB5
    LDA #$FF
    STA $16B9
    BRA loc_001CBF

  loc_001CB5:
    LDA $@bank03_data_9df3.data_03A000+2, X
    SEC 
    SBC #$08
    STA $16B9

  loc_001CBF:
    CPY #$0000
    BNE loc_001CCE
    LDA $1620
    BEQ loc_001CDE
    LDA $1621
    BRA loc_001CD6

  loc_001CCE:
    LDA $1600
    BEQ loc_001CDE
    LDA $1601

  loc_001CD6:
    BMI loc_001CDE
    LDA $@bank03_data_9df3.data_03A008+2, X
    BRA loc_001CE2

  loc_001CDE:
    LDA $@bank03_data_9df3.data_03A008+1, X

  loc_001CE2:
    STA $7E
    JMP $&code_001C25
}

code_001CE7 {
    STZ $7D
    STZ $85
    LDA #$00
    XBA 
    STZ $7F
    LDY $80
    CPY #$FFFF
    BEQ loc_001D07
    CPY #$0040
    BCC loc_001D07
    LDX $7E
    JSL $@code_000006
    JSR $&code_0019CD
    BRA loc_001D0D

  loc_001D07:
    LDX $7E
    JSL $@code_000006

  loc_001D0D:
    JSR $&code_001D20
    LDY $80
    CPY #$FFFF
    BEQ loc_001D1F
    CPY #$0040
    BCS loc_001D1F
    JSR $&code_0019CD

  loc_001D1F:
    RTS 
}

code_001D20 {
    STZ $25
    STZ $46
    STZ $47
    LDA #$03
    STA $48
    LDY $91

  loc_001D2C:
    LDA $25
    CMP $16B9
    BEQ loc_001D8B
    LDA [$46], Y
    BIT #$80
    BNE loc_001D54
    CLC 
    ADC $7C
    STA $7F0010, X
    INY 
    INX 
    CLC 
    ADC [$46], Y
    STA $7F0010, X
    INX 
    INY 
    INC $25
    LDA $25
    CMP $84
    BCC loc_001D2C

  loc_001D53:
    RTS 

  loc_001D54:
    INY 
    LDA [$46], Y
    STA $26
    INY 
    LDA [$46], Y
    INY 
    CLC 
    ADC $7C
    STA $2B
    CLC 
    ADC [$46], Y
    STA $2C
    INY 

  loc_001D68:
    LDA $25
    CMP $16B9
    BEQ loc_001D8B
    LDA $2B
    STA $7F0010, X
    INX 
    LDA $2C
    STA $7F0010, X
    INX 
    INC $25
    LDA $25
    CMP $84
    BCS loc_001D53
    DEC $26
    BNE loc_001D68
    BRA loc_001D2C

  loc_001D8B:
    LDY $16BA

  loc_001D8E:
    LDA [$46], Y
    CLC 
    ADC $7C
    STA $7F0010, X
    INY 
    INX 
    CLC 
    ADC [$46], Y
    STA $7F0010, X
    INX 
    INY 
    INC $25
    LDA $25
    CMP $84
    BCC loc_001D8E
    RTS 
}

code_001DAB {
    JSR $&module_00_C708.code_005D5B
    JSR $&code_00186D
    LDA #$01
    STA $1600, Y
    LDA #$FF
    STA $80
    STA $81
    STA $160C, Y
    STA $160D, Y
    STA $160E, Y
    STA $86
    STA $88
    LDA $166E
    ASL 
    ASL 
    STA $1F
    STZ $20
    LDX $1F
    REP #$20
    LDA $@bank03_data_9df3.data_03A200, X
    STA $91
    LDA $@bank03_data_9df3.data_03A200+2, X
    STA $16BA
    SEP #$20
    LDA $166F
    STA $7C
    STA $25
    LSR $25
    LSR $25
    LSR $25
    LDA $25
    CLC 
    INC 
    STA $1603, Y
    LDA $1670
    ASL 
    ASL 
    ASL 
    INC 
    INC 
    INC 
    STA $84
    STA $1602, Y
    LDA $16BA
    ORA $16BB
    BNE loc_001E16
    LDA #$FF
    STA $16B9
    BRA loc_001E1E

  loc_001E16:
    LDA $84
    SEC 
    SBC #$08
    STA $16B9

  loc_001E1E:
    LDA $1671
    STA $7E
    LSR 
    LSR 
    LSR 
    STA $1604, Y
    LDA #$1F
    STA $1605, Y
    LDA #$1F
    STA $1606, Y
    LDA $7E
    STA $1601, Y
    LDA $8C
    BNE loc_001E41
    LDA $0F
    BEQ loc_001E41
    RTS 

  loc_001E41:
    PHY 
    JSR $&code_000B40
    JSR $&code_001CE7
    PLY 
    RTS 
}
---------------------------------------------

binary_001E4A [
  #01   ;00
  #10   ;01
  #4C   ;02
  #04   ;03
  #02   ;04
  #19   ;05
  #08   ;06
  #00   ;07
  #05   ;08
  #08   ;09
  #4C   ;0A
  #03   ;0B
  #12   ;0C
  #19   ;0D
  #08   ;0E
  #00   ;0F
  #02   ;10
  #10   ;11
  #4C   ;12
  #04   ;13
  #04   ;14
  #19   ;15
  #08   ;16
  #00   ;17
  #06   ;18
  #08   ;19
  #4C   ;1A
  #03   ;1B
  #12   ;1C
  #19   ;1D
  #08   ;1E
  #00   ;1F
  #03   ;20
  #08   ;21
  #4C   ;22
  #03   ;23
  #13   ;24
  #19   ;25
  #08   ;26
  #00   ;27
  #07   ;28
  #10   ;29
  #4C   ;2A
  #04   ;2B
  #04   ;2C
  #19   ;2D
  #08   ;2E
  #00   ;2F
  #04   ;30
  #08   ;31
  #4C   ;32
  #03   ;33
  #12   ;34
  #19   ;35
  #08   ;36
  #00   ;37
  #08   ;38
  #10   ;39
  #4C   ;3A
  #04   ;3B
  #04   ;3C
  #19   ;3D
  #08   ;3E
  #00   ;3F
  #00   ;40
  #0D   ;41
  #01   ;42
  #0A   ;43
  #01   ;44
  #09   ;45
  #02   ;46
  #08   ;47
  #02   ;48
  #07   ;49
  #03   ;4A
  #06   ;4B
  #03   ;4C
  #06   ;4D
  #04   ;4E
  #06   ;4F
  #05   ;50
  #05   ;51
  #06   ;52
  #05   ;53
  #08   ;54
  #04   ;55
  #0B   ;56
  #04   ;57
  #01   ;58
  #FE   ;59
  #01   ;5A
  #FE   ;5B
  #01   ;5C
  #FE   ;5D
  #01   ;5E
  #FE   ;5F
  #02   ;60
  #0D   ;61
  #04   ;62
  #0A   ;63
  #05   ;64
  #09   ;65
  #05   ;66
  #08   ;67
  #06   ;68
  #07   ;69
  #06   ;6A
  #06   ;6B
  #06   ;6C
  #06   ;6D
  #05   ;6E
  #06   ;6F
  #05   ;70
  #05   ;71
  #04   ;72
  #05   ;73
  #03   ;74
  #04   ;75
  #00   ;76
  #04   ;77
  #01   ;78
  #FE   ;79
  #01   ;7A
  #FE   ;7B
  #01   ;7C
  #FE   ;7D
  #01   ;7E
  #FE   ;7F
  #01   ;80
  #FE   ;81
  #01   ;82
  #FE   ;83
  #01   ;84
  #FE   ;85
  #01   ;86
  #FE   ;87
  #0B   ;88
  #04   ;89
  #08   ;8A
  #04   ;8B
  #06   ;8C
  #05   ;8D
  #05   ;8E
  #05   ;8F
  #04   ;90
  #06   ;91
  #03   ;92
  #06   ;93
  #03   ;94
  #06   ;95
  #02   ;96
  #07   ;97
  #02   ;98
  #08   ;99
  #01   ;9A
  #09   ;9B
  #01   ;9C
  #0A   ;9D
  #00   ;9E
  #0D   ;9F
  #01   ;A0
  #FE   ;A1
  #01   ;A2
  #FE   ;A3
  #01   ;A4
  #FE   ;A5
  #01   ;A6
  #FE   ;A7
  #00   ;A8
  #04   ;A9
  #03   ;AA
  #04   ;AB
  #04   ;AC
  #05   ;AD
  #05   ;AE
  #05   ;AF
  #05   ;B0
  #06   ;B1
  #06   ;B2
  #06   ;B3
  #06   ;B4
  #06   ;B5
  #06   ;B6
  #07   ;B7
  #05   ;B8
  #08   ;B9
  #05   ;BA
  #09   ;BB
  #04   ;BC
  #0A   ;BD
  #02   ;BE
  #0D   ;BF
  #88   ;C0
  #58   ;C1
  #20   ;C2
  #00   ;C3
  #98   ;C4
  #68   ;C5
  #20   ;C6
  #00   ;C7
  #68   ;C8
  #88   ;C9
  #40   ;CA
  #01   ;CB
  #58   ;CC
  #78   ;CD
  #40   ;CE
  #01   ;CF
  #68   ;D0
  #78   ;D1
  #40   ;D2
  #01   ;D3
  #68   ;D4
  #78   ;D5
  #40   ;D6
  #01   ;D7
  #88   ;D8
  #68   ;D9
  #20   ;DA
  #00   ;DB
  #88   ;DC
  #68   ;DD
  #20   ;DE
  #00   ;DF
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.16 The equipment-change gates at +$0B"; rs1-baserom RUNBOOK.md "Banks 2, 3 and 18"; rs1-baserom RUNBOOK.md "5.24.1 Where the bytes come from".

code_001F2A {
    CPX #$0400
    BCC loc_001F47
    CPX #$0400
    BEQ loc_001F3F
    REP #$20
    TXA 
    AND #$03FF
    TAX 
    SEP #$20
    BRA code_001F42

  loc_001F3F:
    LDX #$0007
}

code_001F42 {
    LDA #$01
    STA $1684

  loc_001F47:
    PHX 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    PLX 
    LDA $15FA
    STA $8A
    STZ $8E
    STZ $120F
    STZ $166C
    STZ $EF
    STZ $16B8
    PHX 
    LDX #$1673
    STX $12ED
    PLX 
    PHX 
    PHY 
    LDA $98
    STA $7F0B49
    LDA #$FF
    STA $7F0B48
    REP #$20
    LDX #$0B48
    LDY #$0B4A
    PHB 
    LDA #$1FFD
    MVN #$7F, #$7F
    PLB 
    SEP #$20
    PLY 
    LDA #$01
    STA $128C
    JSR $&code_002334
    STZ $128C
    JSR $&code_002334
    JSR $&code_000C97
    JSR $&code_001FB4
    LDX #$0000
    STX $E4
    PLX 
    JSR $&code_001FF7
    LDY #$0000
    JSR $&code_0020A5
    STZ $16D5
    RTS 
}

code_001FB4 {
    LDY #$0000
    JSR $&code_001FC1
    LDY #$0020
    JSR $&code_001FC1
    RTS 
}

code_001FC1 {
    LDA #$FF
    STA $1610, Y
    STA $1611, Y
    INC 
    STA $1A
    STA $1B
    STA $1607, Y
    STA $1613, Y
    STA $1619, Y
    STA $161A, Y
    STA $161B, Y
    STA $161E, Y
    STA $1612, Y
    STA $1609, Y
    STA $160A, Y
    STA $1617, Y
    STA $1618, Y
    INC 
    STA $1608, Y
    STA $160F, Y
    RTS 
}

code_001FF7 {
    PHY 
    LDA $1298
    STA $1296
    STZ $12E9
    LDA $9B
    STA $1C
    STZ $1D
    ASL $1C
    ASL $1C
    ASL $1C
    LDY $1C
    STX $1F
    ASL $1F
    ROL $20
    JSR $&code_00201A
    PLY 
    RTS 
}

code_00201A {
    PHX 
    LDA $@command_pool_bank1c.command_pool_boundary
    STA $1C
    LDA $@command_pool_bank1c.command_pool_boundary+1
    STA $1D
    LDX $1F
    LDA $1684
    AND #$01
    BNE loc_002071
    LDA $@pool_index_1a1b.command_pool_index_1a1b, X
    STA $22
    LDA $@pool_index_1a1b.command_pool_index_1a1b+1, X
    STA $23
    PLX 
    LDA #$1A
    CPX $1C
    BCC loc_002047
    INC 
    INC 
    BRA loc_00204C

  loc_002047:
    LDX $22
    BPL loc_00204C
    INC 

  loc_00204C:
    STA $129E, Y
    LDA #$80
    TSB $23
    LDA $22
    STA $129C, Y
    LDA $23
    STA $129D, Y
    LDX $1F
    LDA $@pool_index_1a1b.command_pool_index_1a1b+2, X
    STA $129F, Y
    LDA $@pool_index_1a1b.command_pool_index_1a1b+3, X
    ORA #$80
    STA $12A0, Y
    TYX 
    RTS 

  loc_002071:
    LDA $&map_screen.data_00F000, X
    STA $22
    LDA $&map_screen.data_00F000+1, X
    STA $23
    PLX 
    LDA #$00
    STA $129E, Y
    LDA $22
    CLC 
    ADC #$00
    STA $129C, Y
    LDA $23
    ADC #$F1
    STA $129D, Y
    LDX $1F
    LDA $&map_screen.data_00F000+2, X
    CLC 
    ADC #$00
    STA $129F, Y
    LDA $&map_screen.data_00F000+3, X
    ADC #$F1
    STA $12A0, Y
    TYX 
    RTS 
}

code_0020A5 {
    JSR $&code_0023C6
    PHA 
    LDA $167F
    BNE loc_0020CE
    PLA 
    CMP #$10
    BCS loc_0020B6
    JMP $&code_002172

  loc_0020B6:
    CMP #$3F
    BEQ loc_0020CF
    CMP #$4C
    BCS loc_0020CF
    STA $19
    SEC 
    SBC #$10
    ASL 
    STA $1C
    STZ $1D
    PHX 
    LDX $1C
    JMP ($&binary_0021AB, X)

  loc_0020CE:
    PLA 

  loc_0020CF:
    JSR $&code_002443

  code_0020D2:
    JSR $&code_0023D3
    BNE code_0020A5

  code_0020D7:
    JSR $&code_002334
    LDA $9B
    BNE loc_002154

  code_0020DE:
    STZ $1684
    STZ $16BC
    LDA $166C
    BNE loc_00214A
    LDA $0F
    BEQ code_00213F
    STZ $0F
    JSR $&code_00001E
    JSR $&Bank00_Sub_9848
    JSR $&module_00_C708.code_005D5B
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $NMITIMEN
    LDA #$02
    STA $WOBJSEL
    LDA #$31
    STA $BGMODE
    LDA #$81
    STA $NMITIMEN
    LDA #$00
    STA $INIDISP
    RTS 
}
---------------------------------------------

binary_002117 {
    LDA #$80
    STA $INIDISP
    LDA #$00
    STA $NMITIMEN
    LDA #$02
    STA $WOBJSEL
    LDA #$31
    STA $BGMODE
    JSR $&module_00_C708.code_004A74
    JSR $&module_00_C708.code_004A5C
    JSR $&code_00001E
    LDA #$81
    STA $NMITIMEN
    LDA #$0F
    STA $INIDISP
    RTS 
}
---------------------------------------------

code_00213F {
    LDA $1600
    ORA $1620
    BEQ loc_00214A
    JSR $&module_00_C708.code_005CF1

  loc_00214A:
    STZ $166C
    JSR $&Bank00_Sub_9848
    RTS 
}
---------------------------------------------

binary_002151 {
    PLX 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Bank 1 entry points"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_002152 {
    BRA code_0020D7

  loc_002154:
    DEC 
    STA $9B
    STA $1C
    ASL $1C
    ASL $1C
    ASL $1C
    STZ $1D
    LDX $1C
    JSR $&code_0023E4
    BEQ code_002152
    JMP $&code_0020A5
}

code_00216B {
    JSR $&code_0023D3
    JSR $&code_0023C6
    RTS 
}

code_002172 {
    CMP #$04
    BCC loc_002190
    STA $15F1
    JSR $&code_00216B
    STA $15F0
    PHX 
    PHY 
    PHD 
    PHB 
    PHP 
    JSL $@bank01_entry.Bank01_Thunk_8005
    PLP 
    PLB 
    PLD 
    PLY 
    PLX 
    JMP $&code_0020D2

  loc_002190:
    PHY 
    PHA 
    JSR $&code_002334
    JSR $&code_00216B
    STA $1F
    PLA 
    STA $20
    TXY 
    LDX $1F
    ASL $1F
    ROL $20
    JSR $&code_00201A
    PLY 
    JMP $&code_0020A5
}
---------------------------------------------

binary_0021AB [
  &module_00_B938.code_003EA3   ;00
  &module_00_B938.code_003EBD   ;01
  &module_00_B938.code_004634   ;02
  &module_00_B938.code_004666   ;03
  &module_00_B938.code_004695   ;04
  &module_00_B938.code_0046DB   ;05
  &module_00_B938.code_003E9B   ;06
  &module_00_B938.code_0039A9   ;07
  &code_00391E   ;08
  &code_003427   ;09
  &binary_002151   ;0A
  &code_003385   ;0B
  &code_00386A   ;0C
  &code_003726   ;0D
  &code_002F5A   ;0E
  &code_002F7B   ;0F
  &code_003059   ;10
  &code_002FD4   ;11
  &code_002F8D   ;12
  &code_002F9A   ;13
  &code_002FAC   ;14
  &code_002FBE   ;15
  &code_002FC9   ;16
  &code_002DE1   ;17
  &code_00265F   ;18
  &code_00269B   ;19
  &code_0026AA   ;1A
  &code_0026C4   ;1B
  &code_0026DC   ;1C
  &code_002DC8   ;1D
  &module_00_B938.code_0045AF   ;1E
  &module_00_B938.code_0045A0   ;1F
  &module_00_B938.code_00458B   ;20
  &module_00_B938.code_004578   ;21
  &code_0036AD   ;22
  &code_0036C5   ;23
  &module_00_B938.code_003938   ;24
  &module_00_B938.code_0039D1   ;25
  &module_00_B938.code_0039DB   ;26
  &module_00_B938.code_0039E6   ;27
  &module_00_B938.code_003A36   ;28
  &module_00_B938.code_0039F4   ;29
  &code_002606   ;2A
  &code_002632   ;2B
  &module_00_B938.code_003990   ;2C
  &code_0038B7   ;2D
  &code_002DD7   ;2E
  &code_002223   ;2F
  &code_002227   ;30
  &code_003007   ;31
  &code_0029C4   ;32
  &code_00268C   ;33
  &code_002E0F   ;34
  &code_003203   ;35
  &module_00_B938.code_0045E0   ;36
  &code_002F68   ;37
  &code_002E03   ;38
  &code_0032FB   ;39
  &code_0032BA   ;3A
  &code_0032A5   ;3B
]
---------------------------------------------

code_002223 {
    PLX 
    JMP $&code_0020D2
}

code_002227 {
    PLX 
    JSR $&code_00216B
    STA $19
    ASL 
    STA $1C
    STZ $1D
    PHX 
    LDX $1C
    JMP ($&binary_002238, X)
}
---------------------------------------------

binary_002238 [
  &module_00_C708.code_004B7B   ;00
  &module_00_C708.code_004B5F   ;01
  &module_00_C708.code_004B7B   ;02
  &module_00_C708.code_004B5F   ;03
  &module_00_C708.code_004B48   ;04
  &module_00_C708.code_00491D   ;05
  &module_00_C708.code_004915   ;06
  &module_00_C708.code_0048BB   ;07
  &code_002223   ;08
  &code_002223   ;09
  &code_002223   ;0A
  &code_002223   ;0B
  &code_002223   ;0C
  &code_002223   ;0D
  &code_002223   ;0E
  &code_002223   ;0F
  &module_00_C708.code_004E57   ;10
  &module_00_C708.code_00489D   ;11
  &module_00_C708.code_0048AB   ;12
  &module_00_C708.code_005579   ;13
  &module_00_C708.code_0048E3   ;14
  &module_00_C708.code_0048DC   ;15
  &module_00_C708.code_00486D   ;16
  &module_00_C708.code_00482F   ;17
  &module_00_C708.code_00483D   ;18
  &code_00344F   ;19
  &module_00_B938.code_0039BB   ;1A
  &code_00359B   ;1B
  &code_003594   ;1C
  &code_00354E   ;1D
  &code_0034DC   ;1E
  &code_002D66   ;1F
  &code_002223   ;20
  &code_0029CD   ;21
  &code_0029CD   ;22
  &code_002B31   ;23
  &code_002D3A   ;24
  &module_00_B938.code_004566   ;25
  &module_00_B938.code_004227   ;26
  &module_00_B938.code_003FD8   ;27
  &module_00_B938.code_0040D2   ;28
  &code_0033CD   ;29
  &module_00_B938.code_0040B0   ;2A
  &module_00_B938.code_0040C7   ;2B
  &code_00270D   ;2C
  &code_002725   ;2D
  &code_003412   ;2E
  &code_003817   ;2F
  &module_00_C708.code_0051A8   ;30
  &code_002A5B   ;31
  &code_0029FE   ;32
  &module_00_B938.code_004549   ;33
  &module_00_B938.code_004245   ;34
  &module_00_C708.code_004941   ;35
  &code_002B8F   ;36
  &code_002B52   ;37
  &code_002B6D   ;38
  &code_002BB4   ;39
  &code_002BE7   ;3A
  &code_002C1A   ;3B
  &code_002D0B   ;3C
  &code_002C4D   ;3D
  &code_002C7A   ;3E
  &code_002CA8   ;3F
  &code_002CE1   ;40
  &module_00_B938.code_004292   ;41
  &code_0034BC   ;42
  &code_003542   ;43
  &module_00_B938.code_004500   ;44
  &module_00_B938.code_0043F2   ;45
  &module_00_B938.code_004378   ;46
  &module_00_B938.code_0042CB   ;47
  &code_002EBE   ;48
  &code_002F3C   ;49
  &code_002E26   ;4A
  &code_003861   ;4B
  &module_00_B938.code_003FB1   ;4C
  &module_00_B938.code_003FA7   ;4D
  &module_00_B938.code_004680   ;4E
  &module_00_B938.code_00468B   ;4F
  &module_00_B938.code_004283   ;50
  &code_00287F   ;51
  &code_0028AE   ;52
  &code_002223   ;53
  &code_00286D   ;54
  &code_002767   ;55
  &code_0027F2   ;56
  &module_00_B938.code_004692   ;57
  &code_00377E   ;58
  &code_0033A1   ;59
  &code_002223   ;5A
  &module_00_B938.code_003A4E   ;5B
  &module_00_B938.code_003A5D   ;5C
  &module_00_B938.code_003A69   ;5D
  &module_00_C708.code_00515B   ;5E
  &code_0029B2   ;5F
  &code_0029BB   ;60
  &module_00_B938.code_0046B9   ;61
  &module_00_B938.code_0046B0   ;62
  &module_00_B938.code_003A43   ;63
  &code_0033E6   ;64
  &code_0033FC   ;65
  &code_002B0C   ;66
  &code_002AF5   ;67
  &code_003525   ;68
  &module_00_B938.code_0042BD   ;69
  &module_00_B938.code_004299   ;6A
  &module_00_B938.code_0046CD   ;6B
  &code_0036B9   ;6C
  &code_0034F1   ;6D
  &module_00_B938.code_0045BE   ;6E
  &code_00232C   ;6F
  &code_002330   ;70
  &code_002A17   ;71
  &module_00_C708.code_00556F   ;72
  &code_002DAB   ;73
  &code_002704   ;74
  &code_0027C5   ;75
  &code_0026FD   ;76
  &module_00_B938.code_0039FE   ;77
  &module_00_B938.code_003A15   ;78
  &code_0033AB   ;79
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool"; rs1-baserom RUNBOOK.md "5.16 The equipment-change gates at +$0B"; rs1-baserom RUNBOOK.md "5.29 Save-screen area-name table and selector"; rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_00232C {
    JML $@bank03_slots_8000.Bank03_Slot_800C
}

code_002330 {
    JML $@bank03_slots_8000.Bank03_Slot_800F
}

code_002334 {
    PHX 
    PHY 
    LDA #$80
    TRB $04
    LDX #$5000
    LDY #$0B48
    LDA $8C
    BEQ loc_00234C
    LDX #$5400
    LDY #$1348
    BRA loc_002356

  loc_00234C:
    LDA $0F
    BEQ loc_002356
    LDX #$4000
    LDY #$0B48

  loc_002356:
    LDA #$C0
    STA $16C8
    STX $16C9
    LDA #$01
    STA $DMAP7
    LDA #$18
    STA $BBAD7
    STY $A1T7L
    LDA #$7F
    STA $A1B7
    LDX #$0800
    STX $DAS7L
    LDA #$80
    TSB $04
    JSR $&module_00_C708.code_005D5B
    LDA #$80
    TRB $04
    LDA $0F
    BEQ loc_00238C
    LDA $8C
    BNE loc_00238C
    PLY 
    PLX 
    RTS 

  loc_00238C:
    LDX #$5800
    LDY #$1B48
    LDA $8C
    BEQ loc_00239C
    LDX #$5C00
    LDY #$2348

  loc_00239C:
    LDA #$C0
    STA $16C8
    STX $16C9
    LDA #$01
    STA $DMAP7
    LDA #$18
    STA $BBAD7
    STY $A1T7L
    LDA #$7F
    STA $A1B7
    LDX #$0800
    STX $DAS7L
    LDA #$80
    TSB $04
    JSR $&module_00_C708.code_005D5B
    PLY 
    PLX 
    RTS 
}

code_0023C6 {
    LDA $9E, X
    PHA 
    PLB 
    LDA ($9C, X)
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    RTS 
}

code_0023D3 {
    PHY 
    LDY $9C, X
    INY 
    STY $9C, X
    BMI loc_0023E3
    LDA $9D, X
    ORA #$80
    STA $9D, X
    INC $9E, X

  loc_0023E3:
    PLY 
}

code_0023E4 {
    LDA $9D, X
    CMP $A0, X
    BNE loc_0023EE
    LDA $9C, X
    CMP $9F, X

  loc_0023EE:
    RTS 
}

code_0023EF {
    LDA $1613, Y
    AND #$0F
    CMP #$01
    BEQ loc_002404
    LDA $1608, Y
    SEC 
    SBC $160F, Y
    AND #$3F
    JSR $&code_002405

  loc_002404:
    RTS 
}

code_002405 {
    PHA 
    PHX 
    STA $1D
    STZ $1C
    LSR $1D
    ROR $1C
    LSR $1D
    ROR $1C
    CMP #$20
    BCC loc_00241E
    LDA $1D
    CLC 
    ADC #$08
    STA $1D

  loc_00241E:
    LDA $8C
    BEQ loc_002429
    LDA $1D
    CLC 
    ADC #$08
    STA $1D

  loc_002429:
    LDX $1C
    LDA #$20

  loc_00242D:
    PHA 
    LDA #$FF
    STA $7F0B48, X
    INX 
    LDA $98
    STA $7F0B48, X
    INX 
    PLA 
    DEC 
    BNE loc_00242D
    PLX 
    PLA 
    RTS 
}

code_002443 {
    PHX 
    PHA 
    CMP #$3F
    BNE loc_002456
    LDA $167F
    BNE loc_002456
    LDA #$01
    STA $167F
    PLA 
    PLX 
    RTS 

  loc_002456:
    PHY 
    LDA $1600, Y
    BEQ loc_002476

  loc_00245C:
    LDA $160F, Y
    CMP $1606, Y
    BCC loc_00247E
    JSR $&code_0023EF
    JSR $&code_002334
    JSR $&code_000B74
    LDA $160F, Y
    DEC 
    STA $160F, Y
    BRA loc_00245C

  loc_002476:
    LDA $166C
    BNE loc_00247E
    JSR $&code_002498

  loc_00247E:
    PLY 
    JSR $&code_00259A
    PLA 
    JSR $&code_0024B9
    LDA $16BC
    BEQ loc_002496
    PHA 
    JSR $&code_002334
    PLA 

  loc_002490:
    JSR $&module_00_C708.code_005D5B
    DEC 
    BNE loc_002490

  loc_002496:
    PLX 
    RTS 
}

code_002498 {
    LDA $8E
    BEQ loc_0024A1
    JSR $&code_001AAA
    BRA loc_0024A4

  loc_0024A1:
    JSR $&code_0018BC

  loc_0024A4:
    LDA $8C
    BNE loc_0024B6
    LDA $0F
    BEQ loc_0024B6
    LDA #$20
    STA $1605, Y
    LDA #$20
    STA $1606, Y

  loc_0024B6:
    STZ $8E
    RTS 
}

code_0024B9 {
    PHA 
    LDA $167F
    BNE loc_00250F
    PLA 
    PHA 
    CMP #$FF
    BNE loc_0024C9
    LDA $98
    STA $96

  loc_0024C9:
    LDA $12E9
    BEQ loc_0024D8
    PLA 
    STA $1C
    STZ $1D
    STZ $12E9
    BRA loc_0024E9

  loc_0024D8:
    PLA 
    PHX 
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $&binary_000E7F+181, X
    STA $1C
    PLX 
    SEP #$20

  loc_0024E9:
    LDA $1C
    STA $7F0B48, X
    INX 
    LDA $96
    STA $7F0B48, X
    LDA $1D
    BEQ loc_00250C
    DEX 
    JSR $&code_00257A
    CLC 
    ADC #$F3
    STA $7F0B48, X
    INX 
    LDA $96
    STA $7F0B48, X

  loc_00250C:
    JMP $&code_00254E

  loc_00250F:
    STZ $167F
    PLA 
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    CLC 
    ADC #$0100
    AND #$03FF
    ORA $95
    PHX 
    JSR $&code_002582
    STA $7F0B48, X
    INC 
    INX 
    INX 
    STA $7F0B48, X
    INC 
    PLX 
    STA $7F0B48, X
    INC 
    INX 
    INX 
    STA $7F0B48, X
    SEP #$20
    JMP $&code_002544
}

code_002544 {
    LDA $1607, Y
    INC 
    INC 
    STA $1607, Y
    BRA loc_002555
}

code_00254E {
    LDA $1607, Y
    INC 
    STA $1607, Y

  loc_002555:
    CMP $1605, Y
    BCC loc_002576
    LDA #$00
    STA $1607, Y
    LDA $1608, Y
    INC 
    INC 
    AND #$3F
    STA $1608, Y
    LDA $160F, Y
    CMP $1606, Y
    BCS loc_002576
    INC 
    INC 
    STA $160F, Y

  loc_002576:
    LDA $1607, Y
    RTS 
}

code_00257A {
    REP #$20
    JSR $&code_002582
    SEP #$20
    RTS 
}

code_002582 {
    PHA 
    TXA 
    PHA 
    AND #$0800
    STA $1C
    PLA 
    AND #$17FF
    SEC 
    SBC #$0040
    AND #$17FF
    ORA $1C
    TAX 
    PLA 
    RTS 
}

code_00259A {
    LDX $1607, Y
    STX $25
    LDA $26
    CLC 
    ADC $1B
    REP #$20
    AND #$003F
    XBA 
    LSR 
    LSR 
    STA $22
    AND #$0800
    CLC 
    ADC $22
    STA $22
    SEP #$20
    LDA $25
    CLC 
    ADC $1A
    AND #$1F
    ASL 
    CLC 
    ADC $22
    STA $22
    LDA $8C
    BEQ loc_0025D0
    LDA $23
    CLC 
    ADC #$08
    STA $23

  loc_0025D0:
    LDX $22
    RTS 
}

code_0025D3 {
    LDA $26
    AND #$3F
    STA $23
    STZ $22
    LSR $23
    ROR $22
    LSR $23
    ROR $22
    CMP #$20
    BCC loc_0025EE
    LDA $23
    CLC 
    ADC #$08
    STA $23

  loc_0025EE:
    LDA $25
    AND #$1F
    ASL 
    CLC 
    ADC $22
    STA $22
    LDA $8C
    BEQ loc_002603
    LDA $23
    CLC 
    ADC #$08
    STA $23

  loc_002603:
    LDX $22
    RTS 
}

code_002606 {
    PLX 
    JSR $&code_00216B
    JSR $&module_00_C708.code_0047A4
    PHA 
    JSR $&code_00216B
    BIT #$80
    BNE loc_00261E
    STA $1C
    PLA 
    AND $1C
    BEQ loc_00262F
    BRA loc_002629

  loc_00261E:
    AND #$0F
    STA $1C
    PLA 
    ORA $1C
    EOR #$0F
    BEQ loc_00262F

  loc_002629:
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_00262F:
    JMP $&code_0020D2
}

code_002632 {
    PLX 
    JSR $&code_00216B
    STA $1F
    JSR $&module_00_C708.code_0047A4
    PHA 
    JSR $&code_00216B
    BIT #$80
    BNE loc_00264C
    AND #$0F
    STA $1C
    PLA 
    AND $1C
    BRA loc_002653

  loc_00264C:
    AND #$0F
    STA $1C
    PLA 
    ORA $1C

  loc_002653:
    PHA 
    LDA $1F
    STA $1C
    PLA 
    JSR $&module_00_C708.code_0047BD
    JMP $&code_0020D2
}

code_00265F {
    PLX 
    JSR $&code_00216B
    JSR $&module_00_C708.code_0047A4
    PHA 
    JSR $&code_00216B
    STA $1C
    LSR $1C
    LSR $1C
    LSR $1C
    LSR $1C
    AND #$0F
    STA $1D
    INC $1D
    PLA 
    CMP $1C
    BCC loc_002689
    CMP $1D
    BCS loc_002689
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_002689:
    JMP $&code_0020D2
}

code_00268C {
    JSR $&module_00_C708.code_005D5B
    LDA $1686
    EOR #$0F
    STA $1686
    PLX 
    JMP $&code_0020D2
}

code_00269B {
    PLX 
    JSR $&code_00216B
    STA $1C
    JSR $&code_00216B
    JSR $&module_00_C708.code_0047BD
    JMP $&code_0020D2
}

code_0026AA {
    PLX 
    JSR $&code_00216B
    STA $1F
    JSR $&module_00_C708.code_0047A4
    INC 
    CMP #$10
    BCS loc_0026C1
    PHA 
    LDA $1F
    STA $1C
    PLA 
    JSR $&module_00_C708.code_0047BD

  loc_0026C1:
    JMP $&code_0020D2
}

code_0026C4 {
    PLX 
    JSR $&code_00216B
    STA $1F
    JSR $&module_00_C708.code_0047A4
    DEC 
    BMI loc_0026D9
    PHA 
    LDA $1F
    STA $1C
    PLA 
    JSR $&module_00_C708.code_0047BD

  loc_0026D9:
    JMP $&code_0020D2
}

code_0026DC {
    PLX 
    LDA $1607, Y
    STA $9A
    JSR $&code_00216B
    JSR $&module_00_C708.code_004CDE
    LDA $1C
    CLC 
    ADC #$00
    STA $38
    LDA $1D
    STA $39
    STZ $3A
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_0026FD {
    STZ $16D5
    PLX 
    JMP $&code_0020D2
}

code_002704 {
    LDA #$10
    STA $16D5
    PLX 
    JMP $&code_0020D2
}

code_00270D {
    PHY 
    REP #$20
    LDX #$0000
    LDY #$2B50
    PHB 
    LDA #$11FF
    MVN #$7F, #$00
    PLB 
    SEP #$20
    PLY 
    PLX 
    JMP $&code_0020D2
}

code_002725 {
    PHY 
    REP #$20
    LDX #$2B50
    LDY #$0000
    PHB 
    LDA #$11FF
    MVN #$00, #$7F
    PLB 
    SEP #$20
    PLY 
    LDA $701E00
    AND #$03
    STA $1614, Y
    STA $1672
    PLX 
    JMP $&code_0020D2
}

code_002749 {
    LDX #$0000
    STZ $1F
    LDA #$3E
    STA $23

  loc_002752:
    LDA $party_inventory_slot_1, X
    CMP #$FF
    BEQ loc_00275F
    CMP $22
    BEQ loc_002766
    INC $1F

  loc_00275F:
    INX 
    INX 
    DEC $23
    BNE loc_002752
    RTS 

  loc_002766:
    RTS 
}

code_002767 {
    LDA $F2
    STA $script_pageSel
    JSR $&module_00_C708.code_004CDE
    LDA $1614, Y
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$0045
    CLC 
    ADC $1C
    STA $1C
    SEP #$20
    LDA ($1C)
    CMP #$FF
    BEQ loc_0027BE
    STA $22
    JSR $&code_002749
    LDA $1F
    CMP #$3E
    BEQ loc_0027BE
    PHY 
    LDY #$0000
    LDA #$FF
    STA ($1C), Y
    INY 
    LDA #$00
    STA ($1C), Y
    PLY 
    LDA $23
    BEQ loc_0027AB
    INC $101E, X
    BRA loc_0027C1

  loc_0027AB:
    JSR $&code_0028DA
    LDA $22
    PHY 
    LDY #$0000
    STA ($1C), Y
    INY 
    LDA #$01
    STA ($1C), Y
    PLY 
    BRA loc_0027C1

  loc_0027BE:
    JSR $&module_00_C708.code_005D34

  loc_0027C1:
    PLX 
    JMP $&code_0020D2
}

code_0027C5 {
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    LDA $1614
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$0045
    CLC 
    ADC $1C
    STA $22
    SEP #$20
    LDA ($22)
    CMP #$FF
    BNE loc_0027E8
    PLX 
    JMP $&code_0020D2

  loc_0027E8:
    PLX 
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2
}

code_0027F2 {
    LDA $F2
    STA $script_pageSel
    JSR $&module_00_C708.code_004CDE
    LDA $1614
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$0045
    CLC 
    ADC $1C
    STA $22
    SEP #$20
    LDA ($22)
    CMP #$FF
    BNE loc_0027BE
    LDA $1639
    BMI loc_002824
    JSR $&module_00_C708.code_00500D
    LDX $1C
    LDA $@event_scripts.event_record_table, X
    BRA loc_00283B

  loc_002824:
    CMP #$FF
    BEQ loc_0027BE
    REP #$20
    AND #$007F
    STA $1C
    ASL 
    ASL 
    CLC 
    ADC $1C
    TAX 
    SEP #$20
    LDA $@event_scripts.event_aux_table, X

  loc_00283B:
    BIT #$08
    BEQ loc_002866
    AND #$07
    CMP $1614
    BNE loc_002866
    REP #$20
    LDX $163C
    LDA $party_record0_name_lo, X
    AND #$00FF
    ORA #$0100
    STA ($22)
    SEP #$20
    DEC $0001, X
    BNE loc_002862
    LDA #$FF
    STA $party_record0_name_lo, X

  loc_002862:
    PLX 
    JMP $&code_0020D2

  loc_002866:
    JSR $&module_00_C708.code_005D34
    PLX 
    JMP $&code_0020D2
}

code_00286D {
    REP #$20
    LDA $161C, Y
    TAX 
    LDA #$00FF
    STA $party_record0_name_lo, X
    SEP #$20
    PLX 
    JMP $&code_0020D2
}

code_00287F {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    REP #$20
    LDA #$0053
    CLC 
    ADC $1C
    STA $1C
    SEP #$20
    LDA #$08

  loc_002893:
    PHA 
    LDA ($1C)
    CMP #$FF
    BEQ loc_0028A7
    INC $1C
    INC $1C
    PLA 
    DEC 
    BNE loc_002893
    JSR $&module_00_C708.code_005D34
    BRA loc_0028AB

  loc_0028A7:
    PLA 
    JSR $&code_0028F7

  loc_0028AB:
    JMP $&code_0020D2
}

code_0028AE {
    PLX 
    JSR $&code_0028DA
    CMP #$00
    BNE loc_0028BB
    JSR $&module_00_C708.code_005D34
    BRA loc_0028D7

  loc_0028BB:
    LDA #$FF
    STA $1639
    LDA $1C
    STA $163C
    LDA $1D
    STA $163D
    LDA $161C
    STA $1C
    LDA $161D
    STA $1D
    JSR $&code_0028F7

  loc_0028D7:
    JMP $&code_0020D2
}

code_0028DA {
    REP #$20
    LDA #$101D
    STA $1C
    SEP #$20
    LDA #$3E

  loc_0028E5:
    PHA 
    LDA ($1C)
    CMP #$FF
    BEQ loc_0028F5
    INC $1C
    INC $1C
    PLA 
    DEC 
    BNE loc_0028E5
    RTS 

  loc_0028F5:
    PLA 
    RTS 
}

code_0028F7 {
    PHX 
    LDX $1C
    STX $1F
    LDA $1639
    BMI loc_00290C
    JSR $&module_00_C708.code_00500D
    LDX $1C
    LDA $@event_scripts.event_record_table, X
    BRA loc_002923

  loc_00290C:
    CMP #$FF
    BEQ loc_00292E
    REP #$20
    AND #$007F
    STA $1C
    ASL 
    ASL 
    CLC 
    ADC $1C
    TAX 
    SEP #$20
    LDA $@event_scripts.event_aux_table, X

  loc_002923:
    AND #$0C
    CMP #$04
    BEQ loc_00292E
    JSR $&module_00_C708.code_005D34
    PLX 
    RTS 

  loc_00292E:
    REP #$20
    LDA $163C
    TAX 
    LDA ($1F)
    AND #$00FF
    CMP #$00FF
    BNE loc_002968
    LDA $party_record0_name_lo, X
    STA ($1F)
    SEP #$20
    CMP #$40
    BCS loc_00295D
    PHY 
    LDY #$0001
    LDA #$00
    STA ($1F), Y
    PLY 
    LDA $0001, X
    DEC 
    STA $0001, X
    CMP #$00
    BNE loc_0029B0

  loc_00295D:
    LDA #$FF
    STA $party_record0_name_lo, X
    INC 
    STA $0001, X
    BRA loc_0029B0

  loc_002968:
    SEP #$20
    CMP #$40
    BCC loc_00297E
    REP #$20
    LDA ($1F)
    STA $party_record0_name_lo, X
    LDA #$00FF
    STA ($1F)
    SEP #$20
    BRA loc_0029B0

  loc_00297E:
    STA $1C
    REP #$20
    LDA #$00FF
    STA ($1F)
    SEP #$20
    LDY #$101D
    LDA #$3E

  loc_00298E:
    PHA 
    LDA $party_record0_name_lo, Y
    CMP $1C
    BEQ loc_0029A8
    INY 
    INY 
    PLA 
    DEC 
    BNE loc_00298E
    LDA $1C
    STA $party_record0_name_lo, X
    LDA #$01
    STA $0001, X
    BRA loc_0029B0

  loc_0029A8:
    PLA 
    LDA $0001, Y
    INC 
    STA $0001, Y

  loc_0029B0:
    PLX 
    RTS 
}

code_0029B2 {
    PLX 
    LDA $F2
    STA $16BF
    JMP $&code_0020D2
}

code_0029BB {
    PLX 
    LDA $16BF
    STA $F2
    JMP $&code_0020D2
}

code_0029C4 {
    PLX 
    JSR $&code_00216B
    STA $F2
    JMP $&code_0020D2
}

code_0029CD {
    PLX 
    JSR $&code_00216B
    PHA 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PLA 
    REP #$20
    AND #$00FF
    CLC 
    ADC #$001E
    CLC 
    ADC $1C
    STA $1C
    SEP #$20
    LDA $19
    CMP #$22
    BEQ loc_0029F6
    STZ $1E
    JSR $&module_00_C708.code_004C46
    JMP $&code_0020D2

  loc_0029F6:
    STZ $1E
    JSR $&code_0036D1
    JMP $&code_0020D2
}

code_0029FE {
    PLX 
    PHX 
    JSR $&code_00216B
    STA $56
    JSR $&code_00216B
    STA $55
    REP #$20
    LDA ($55)
    STA $55
    SEP #$20
    JSR $&code_002AC2
    BRA loc_002A6A
}

code_002A17 {
    PLX 
    PHX 
    LDX #$1122
    STX $55
    PLX 
    PHX 
    JSR $&code_002AC2

  loc_002A23:
    JSR $&module_00_C708.code_005D5B
    JSL $@code_000009
    AND #$FF
    BNE loc_002A54
    JSL $@code_00000C
    BIT #$F0
    BNE loc_002A54
    BIT #$0F
    BEQ loc_002A23
    BIT #$09
    BNE loc_002A43
    LDA ($55)
    DEC 
    BRA loc_002A46

  loc_002A43:
    LDA ($55)
    INC 

  loc_002A46:
    CMP #$0A
    BCS loc_002A4C
    STA ($55)

  loc_002A4C:
    JSR $&code_002AC2
    JSR $&module_00_C708.code_005D3B
    BRA loc_002A23

  loc_002A54:
    JSR $&module_00_C708.code_005D42
    PLX 
    JMP $&code_0020D2
}

code_002A5B {
    PLX 
    PHX 
    JSR $&code_00216B
    STA $56
    JSR $&code_00216B
    STA $55
    JSR $&code_002AC2

  loc_002A6A:
    JSR $&module_00_C708.code_005D5B
    JSL $@code_000009
    AND #$FF
    BNE loc_002AB4
    JSL $@code_00000C
    BIT #$F0
    BNE loc_002AB4
    BIT #$0F
    BEQ loc_002A6A
    BIT #$08
    BNE loc_002AA0
    BIT #$02
    BNE loc_002A99
    BIT #$04
    BNE loc_002A94
    LDA ($55)
    SEC 
    SBC #$0A
    BRA loc_002AA3

  loc_002A94:
    LDA ($55)
    DEC 
    BRA loc_002AA3

  loc_002A99:
    LDA ($55)
    CLC 
    ADC #$0A
    BRA loc_002AA3

  loc_002AA0:
    LDA ($55)
    INC 

  loc_002AA3:
    STA ($55)
    JSR $&code_002AC2
    LDX $55
    CPX #$1701
    BEQ loc_002AB2
    JSR $&module_00_C708.code_005D3B

  loc_002AB2:
    BRA loc_002A6A

  loc_002AB4:
    LDX $55
    CPX #$1701
    BEQ loc_002ABE
    JSR $&module_00_C708.code_005D42

  loc_002ABE:
    PLX 
    JMP $&code_0020D2
}

code_002AC2 {
    LDA $1607, Y
    PHA 
    LDA #$FF
    JSR $&code_002443
    LDA #$FF
    JSR $&code_002443
    LDA #$FF
    JSR $&code_002443
    PLA 
    STA $1607, Y
    PHA 
    LDA ($55)
    STA $22
    STZ $23
    LDA #$22
    STA $1C
    LDA #$12
    STA $1D
    STZ $1E
    JSR $&code_0036D1
    PLA 
    STA $1607, Y
    JSR $&code_002334
    RTS 
}

code_002AF5 {
    LDA #$01
    STA $1700
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    PLX 
    JMP $&code_0020D2
}

code_002B0C {
    PLX 
    LDA $1607, Y
    STA $9A
    LDA $11A3
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$&name_tables.area_names
    STA $38
    SEP #$20
    LDA #$^name_tables.area_names
    STA $3A
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002B31 {
    PLX 
    LDA $1607, Y
    STA $9A
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    REP #$20
    LDA $1C
    CLC 
    ADC #$0000
    STA $38
    SEP #$20
    STZ $3A
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002B52 {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$0012
    TAX 
    LDA $party_record0_name_lo, X
    AND #$000F
    SEP #$20
    PLX 
    BRA loc_002B93
}

code_002B6D {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$0012
    TAX 
    LDA $party_record0_name_lo, X
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$000F
    SEP #$20
    PLX 
    CLC 
    ADC #$08
    BRA loc_002B93
}

code_002B8F {
    PLX 
    JSR $&code_00216B

  loc_002B93:
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$&name_tables.area_names+280
    STA $38
    SEP #$20
    LDA #$^name_tables.area_names
    STA $3A
    LDA $1607, Y
    STA $9A
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002BB4 {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$000B
    TAX 
    LDA $party_record0_name_lo, X
    SEP #$20
    LDX #$F040
    AND #$80
    BEQ loc_002BD3
    LDX #$&name_tables.area_names+308

  loc_002BD3:
    STX $38
    LDA #$^name_tables.area_names
    STA $3A
    LDA $1607, Y
    STA $9A
    PLX 
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002BE7 {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$000B
    TAX 
    LDA $party_record0_name_lo, X
    SEP #$20
    LDX #$F050
    AND #$40
    BEQ loc_002C06
    LDX #$&name_tables.area_names+318

  loc_002C06:
    STX $38
    LDA #$^name_tables.area_names
    STA $3A
    LDA $1607, Y
    STA $9A
    PLX 
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002C1A {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$000A
    TAX 
    LDA $party_record0_name_lo, X
    AND #$00FF
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$&name_tables.area_names+320
    STA $38
    SEP #$20
    LDA #$^name_tables.area_names
    STA $3A
    LDA $1607, Y
    STA $9A
    PLX 
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_002C4D {
    PLX 
    LDA $1615, Y
    BEQ loc_002C56
    JMP $&code_002CDD

  loc_002C56:
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$0012
    TAX 
    SEP #$20
    LDA $1614, Y
    AND #$0F
    STA $1C
    LDA $party_record0_name_lo, X
    AND #$F0
    ORA $1C
    STA $party_record0_name_lo, X
    BRA loc_002CD3
}

code_002C7A {
    PLX 
    LDA $1615, Y
    BNE code_002CDD
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$0012
    TAX 
    SEP #$20
    LDA $1614, Y
    ASL 
    ASL 
    ASL 
    ASL 
    AND #$F0
    STA $1C
    LDA $party_record0_name_lo, X
    AND #$0F
    ORA $1C
    STA $party_record0_name_lo, X
    BRA loc_002CD3
}

code_002CA8 {
    PLX 
    LDA $1615, Y
    BNE code_002CDD
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$000B
    TAX 
    SEP #$20
    LDA $1614, Y
    ROR 
    ROR 
    ROR 
    AND #$40
    STA $1C
    LDA $party_record0_name_lo, X
    AND #$BF
    ORA $1C
    STA $party_record0_name_lo, X

  loc_002CD3:
    PLX 
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2
}

code_002CDD {
    PHX 
    JMP $&code_0032FB
}

code_002CE1 {
    PLX 
    LDA $1615, Y
    BNE code_002CDD
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    LDA $1C
    CLC 
    ADC #$000B
    TAX 
    SEP #$20
    LDA $party_record0_name_lo, X
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$04
    CLC 
    ADC $1614, Y
    DEX 
    STA $party_record0_name_lo, X
    BRA loc_002CD3
}

code_002D0B {
    PLX 
    LDA $1615, Y
    BNE code_002CDD
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PHX 
    REP #$20
    JSR $&module_00_C708.code_005CC0
    LDA $1C
    CLC 
    ADC #$000B
    TAX 
    SEP #$20
    LDA $1614, Y
    ROR 
    ROR 
    AND #$80
    STA $1C
    LDA $party_record0_name_lo, X
    AND #$7F
    ORA $1C
    STA $party_record0_name_lo, X
    BRA loc_002CD3
}

code_002D3A {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    REP #$20
    LDA $1C
    CLC 
    ADC #$000E
    STA $1C
    INC 
    INC 
    PHX 
    PHA 
    SEP #$20
    STZ $1E
    JSR $&code_0036D1
    LDA #$FA
    JSR $&code_002443
    PLX 
    STX $1C
    PLX 
    STZ $1E
    JSR $&code_0036D1
    JMP $&code_0020D2
}

code_002D66 {
    PLX 
    JSR $&code_00216B
    PHA 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    PLA 
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$0045
    CLC 
    ADC $1C
    STA $69
    LDA ($69)
    AND #$00FF
    CMP #$00FF
    BEQ loc_002D99
    INC $69
    SEP #$20
    JSR $&module_00_C708.code_004C97
    PHX 
    JSR $&module_00_C708.code_0047E9
    PLX 

  loc_002D96:
    JMP $&code_0020D2

  loc_002D99:
    LDA #$&module_00_C708.binary_005D60
    STA $38
    SEP #$20
    LDA #$00
    STA $3A
    PHX 
    JSR $&module_00_C708.code_0047E9
    PLX 
    BRA loc_002D96
}

code_002DAB {
    PLX 
    JSR $&code_00216B
    JSR $&module_00_C708.code_004CA9
    REP #$20
    CLC 
    ADC #$&name_tables.monster_names
    STA $38
    SEP #$20
    LDA #$^name_tables.monster_names
    STA $3A
    PHX 
    JSR $&module_00_C708.code_0047E9
    PLX 
    JMP $&code_0020D2
}

code_002DC8 {
    PLX 
    JSR $&code_00216B
    JSR $&module_00_C708.code_004C97
    PHX 
    JSR $&module_00_C708.code_0047E9
    PLX 
    JMP $&code_0020D2
}

code_002DD7 {
    PLX 
    LDA $90
    EOR #$FF
    STA $90
    JMP $&code_0020D2
}

code_002DE1 {
    PHY 
    JSR $&code_00001E
    JSR $&module_00_C708.code_004708
    JSR $&module_00_C708.code_004A0B
    PLY 
    JSR $&code_001FC1
    JSR $&code_000C97
    LDA $120F
    BEQ loc_002DFC
    LDX #$0000
    STX $E4

  loc_002DFC:
    PLX 
    JSR $&code_002334
    JMP $&code_0020D2
}

code_002E03 {
    PHY 
    JSR $&code_00001E
    JSR $&code_0014D6
    PLY 
    PLX 
    JMP $&code_0020D2
}

code_002E0F {
    PHY 
    JSR $&module_00_C708.code_004708
    JSR $&module_00_C708.code_004A0B
    PLY 
    JSR $&code_001FC1
    LDA #$01
    STA $1608, Y
    PLX 
    JSR $&code_002334
    JMP $&code_0020D2
}

code_002E26 {
    LDA $1615, Y
    BEQ loc_002E2E
    JMP $&code_002EB7

  loc_002E2E:
    LDA $1614, Y
    AND #$07
    INC 
    STA $1C
    PHY 
    LDY #$0014
    LDA [$41], Y
    PLY 
    STA $1F
    STZ $20

  loc_002E41:
    LSR $1F
    BCC loc_002E49
    DEC $1C
    BEQ loc_002E4D

  loc_002E49:
    INC $20
    BRA loc_002E41

  loc_002E4D:
    LDA $20
    STA $16D4
    LDA $51
    AND #$0F
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $20
    JSR $&module_00_C708.code_00500D
    LDX $1C
    LDA $@event_scripts.spell_entry_table, X
    BIT #$40
    BEQ loc_002EBB
    PHY 
    AND #$3F
    LDY #$0000
    CMP [$41], Y
    BEQ loc_002E75
    BCS loc_002EBA

  loc_002E75:
    PLY 
    PHX 
    LDA $51
    CMP #$0A
    BCC loc_002E7F
    LDA #$00

  loc_002E7F:
    AND #$0F
    ORA #$80
    STA $script_cellValue
    LDA $20
    STA $script_cellOffset
    REP #$20
    LDA $41
    AND #$0380
    ASL 
    XBA 
    SEP #$20
    STA $script_pageSel
    PLX 
    LDA $@event_scripts.spell_entry_table+7, X
    BIT #$0C
    BNE code_002EB4
    AND #$03
    CMP #$02
    BEQ code_002EB4
    LDA $1684
    ORA #$04
    STA $1684
    PLX 
    JMP $&code_003386

  code_002EB4:
    JMP $&code_002EB4
}

code_002EB7 {
    JMP $&code_002F32

  loc_002EBA:
    PLY 

  loc_002EBB:
    JMP $&code_002F2F
}

code_002EBE {
    LDA $1615, Y
    BNE code_002F32
    LDA $1619, Y
    JSR $&module_00_C708.code_00500D
    LDX $1C
    LDA $@event_scripts.event_record_table, X
    AND #$40
    BEQ code_002F2F
    PHX 
    LDA $1619, Y
    STA $script_cellValue
    STZ $script_cellOffset
    REP #$20
    LDA $161C, Y
    SEC 
    SBC $161A, Y
    LSR 
    SEP #$20
    STA $script_cellSpan
    LDA $161B, Y
    CMP #$10
    BNE loc_002EFA
    LDA #$80
    STA $script_pageSel
    BRA loc_002F09

  loc_002EFA:
    REP #$20
    LDA $161A, Y
    AND #$0380
    ASL 
    XBA 
    SEP #$20
    STA $script_pageSel

  loc_002F09:
    PLX 
    LDA $@event_scripts.event_record_table+7, X
    BIT #$0C
    BNE loc_002F24
    AND #$03
    CMP #$02
    BEQ loc_002F24
    LDA $1684
    ORA #$04
    STA $1684
    PLX 
    JMP $&code_003386

  loc_002F24:
    PLX 
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_002F2B:
    LDA #$01
    BRA loc_002F5E
}

code_002F2F {
    JSR $&module_00_C708.code_005D34
}

code_002F32 {
    PLX 
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2
}

code_002F3C {
    LDA $1684
    BIT #$04
    BEQ loc_002F56
    AND #$FB
    STA $1684
    LDA $1615, Y
    BNE loc_002F56
    LDA $1614, Y
    STA $script_cellAlt
    PLX 
    BRA loc_002F2B

  loc_002F56:
    PLX 
    JMP $&code_0020D2
}

code_002F5A {
    PLX 
    JSR $&code_00216B

  loc_002F5E:
    PHX 
    PHY 
    JSR $&event_interpreter.code_005D7C
    PLY 
    PLX 
    JMP $&code_0020D2
}

code_002F68 {
    PLX 
    JSR $&code_00216B
    STA $23
    JSR $&code_00216B
    STA $22
    JSR $&code_00216B
    STA ($22)
    JMP $&code_0020D2
}

code_002F7B {
    PLX 
    JSR $&code_00216B
    STA $22
    LDA #$13
    STA $23
    JSR $&code_00216B
    STA ($22)
    JMP $&code_0020D2
}

code_002F8D {
    PLX 
    JSR $&code_00216B
    CLC 
    ADC $9A
    STA $1607, Y
    JMP $&code_0020D2
}

code_002F9A {
    PLX 
    LDA $1608, Y
    DEC 
    STA $1608, Y
    LDA $160F, Y
    DEC 
    STA $160F, Y
    JMP $&code_0020D2
}

code_002FAC {
    PLX 
    LDA $1608, Y
    INC 
    STA $1608, Y
    LDA $160F, Y
    INC 
    STA $160F, Y
    JMP $&code_0020D2
}

code_002FBE {
    PLX 
    LDA $1607, Y
    DEC 
    STA $1607, Y
    JMP $&code_0020D2
}

code_002FC9 {
    PLX 
    LDA $1607, Y
    INC 
    STA $1607, Y
    JMP $&code_0020D2
}

code_002FD4 {
    PLX 
    JSR $&code_00216B
    STA $1A
    JSR $&code_0023D3
    LDA $160F, Y
    SEC 
    SBC $1B
    SEC 
    SBC $1608, Y
    CMP #$F0
    BCC loc_002FED
    LDA #$00

  loc_002FED:
    PHA 
    JSR $&code_0023C6
    STA $1B
    PLA 
    CLC 
    ADC $1B
    STA $160F, Y
    LDA #$00
    STA $1607, Y
    STA $1608, Y
    STA $9A
    JMP $&code_0020D2
}

code_003007 {
    PHY 
    JSR $&code_002498
    PLY 
    PLX 
    JSR $&code_00216B
    STA $1F
    JSR $&code_00216B
    STA $20
    PHX 
    JSR $&code_00259A
    LDA $1607, Y
    CLC 
    ADC $1A
    STA $1A
    LDA $1608, Y
    CLC 
    ADC $1B
    STA $1B
    LDA #$00
    STA $1607, Y
    INC 
    STA $1608, Y
    LDA $20

  loc_003036:
    PHA 
    PHX 
    LDA $1F

  loc_00303A:
    PHA 
    LDA #$FF
    STA $7F0B48, X
    INX 
    LDA $96
    STA $7F0B48, X
    INX 
    PLA 
    DEC 
    BNE loc_00303A
    PLX 
    JSR $&code_00329A
    PLA 
    DEC 
    BNE loc_003036
    PLX 

  loc_003056:
    JMP $&code_0020D2
}

code_003059 {
    PLX 
    JSR $&code_00216B
    STA $1F
    CMP #$08
    BCC loc_003056
    JSR $&code_00216B
    STA $20
    CMP #$0A
    BCC loc_003056
    PHY 
    PHX 
    LDA $1607, Y
    CLC 
    ADC $1A
    ASL 
    STA $22
    STZ $23
    LDA $1608, Y
    CLC 
    ADC $1B
    REP #$20
    AND #$00FF
    XBA 
    LSR 
    LSR 
    CLC 
    ADC $22
    TAX 
    SEP #$20
    LDA $1607, Y
    CLC 
    ADC $1A
    INC 
    STA $1A
    LDA $1608, Y
    CLC 
    ADC $1B
    INC 
    INC 
    STA $1B
    LDA $160F, Y
    INC 
    INC 
    STA $160F, Y
    LDA #$00
    STA $1607, Y
    STA $1608, Y
    PHX 
    REP #$20
    LDA #$0C10
    JSR $&code_0031F5
    LDA $1F
    AND #$00FF

  loc_0030BE:
    CMP #$0008
    BEQ loc_0030E4
    PHA 
    SEP #$20
    LDA #$00
    STA $07
    LDA #$03
    STA $08
    JSR $&code_00001B
    REP #$20
    AND #$00FF
    CLC 
    ADC #$0C00
    STA $7F4B50, X
    INX 
    INX 
    PLA 
    DEC 
    BRA loc_0030BE

  loc_0030E4:
    LDA #$0C20
    JSR $&code_0031F5
    LDY #$0004

  loc_0030ED:
    PLA 
    CLC 
    ADC #$0040
    TAX 
    PHX 
    LDA #$0010
    STA $22
    STY $1C
    LDA #$0C18
    SEC 
    SBC $1C
    JSR $&code_0031D0
    DEY 
    BNE loc_0030ED
    LDA $20
    AND #$00FF
    TAY 

  loc_00310D:
    CPY #$000A
    BEQ loc_00313A
    PLA 
    CLC 
    ADC #$0040
    TAX 
    PHX 
    LDA #$0004
    STA $22
    SEP #$20
    LDA #$00
    STA $07
    LDA #$03
    STA $08
    JSR $&code_00001B
    REP #$20
    AND #$00FF
    CLC 
    ADC #$0C08
    JSR $&code_0031D0
    DEY 
    BRA loc_00310D

  loc_00313A:
    LDY #$0004

  loc_00313D:
    PLA 
    CLC 
    ADC #$0040
    TAX 
    PHX 
    LDA #$0010
    STA $22
    STY $1C
    LDA #$0C1C
    SEC 
    SBC $1C
    JSR $&code_0031D0
    DEY 
    BNE loc_00313D
    PLA 
    CLC 
    ADC #$0040
    TAX 
    LDA #$0C1C
    JSR $&code_0031F5
    LDA $1F
    AND #$00FF

  loc_003168:
    CMP #$0008
    BEQ loc_00318E
    PHA 
    SEP #$20
    LDA #$00
    STA $07
    LDA #$03
    STA $08
    JSR $&code_00001B
    REP #$20
    AND #$00FF
    CLC 
    ADC #$0C04
    STA $7F4B50, X
    INX 
    INX 
    PLA 
    DEC 
    BRA loc_003168

  loc_00318E:
    LDA #$0C2C
    JSR $&code_0031F5
    SEP #$20
    JSR $&code_00319E
    PLX 
    PLY 
    JMP $&code_0020D2
}

code_00319E {
    LDA #$80
    TRB $04
    LDA #$C0
    STA $16C8
    LDX #$4400
    STX $16C9
    LDA #$01
    STA $DMAP7
    LDA #$18
    STA $BBAD7
    LDX #$4B50
    STX $A1T7L
    LDA #$7F
    STA $A1B7
    LDX #$0800
    STX $DAS7L
    LDA #$80
    TSB $04
    JSR $&module_00_C708.code_005D5B
    RTS 
}

code_0031D0 {
    PHA 
    STA $7F4B50, X
    INX 
    INX 
    LDA $1F
    AND #$00FF
    DEC 
    DEC 

  loc_0031DE:
    PHA 
    LDA #$0C35
    STA $7F4B50, X
    INX 
    INX 
    PLA 
    DEC 
    BNE loc_0031DE
    PLA 
    CLC 
    ADC $22
    STA $7F4B50, X
    RTS 
}

code_0031F5 {
    LDY #$0004

  loc_0031F8:
    STA $7F4B50, X
    INX 
    INX 
    INC 
    DEY 
    BNE loc_0031F8
    RTS 
}

code_003203 {
    PLX 
    PHY 
    PHX 
    LDA $1607, Y
    CLC 
    ADC $1A
    ASL 
    STA $22
    STZ $23
    LDA $1608, Y
    CLC 
    ADC $1B
    REP #$20
    AND #$00FF
    XBA 
    LSR 
    LSR 
    CLC 
    ADC $22
    TAX 
    LDA #$0C3A
    JSR $&code_003279
    CLC 
    ADC #$0040
    TAX 
    LDY #$0003

  loc_003231:
    LDA #$0C31
    JSR $&code_003256
    LDA #$0C34
    JSR $&code_003256
    LDA #$0C37
    JSR $&code_003256
    DEY 
    BNE loc_003231
    LDA #$0C3D
    JSR $&code_003279
    SEP #$20
    JSR $&code_00319E
    PLX 
    PLY 
    JMP $&code_0020D2
}

code_003256 {
    PHX 
    PHA 
    LDA #$0C3B
    JSR $&code_003292
    PLA 
    PHA 
    JSR $&code_003288
    PLA 
    PHA 
    JSR $&code_003288
    PLA 
    JSR $&code_003288
    LDA #$0C3C
    JSR $&code_003292
    PLA 
    CLC 
    ADC #$0040
    TAX 
    RTS 
}

code_003279 {
    PHX 
    LDY #$0009

  loc_00327D:
    INX 
    INX 
    STA $7F4B50, X
    DEY 
    BNE loc_00327D
    PLA 
    RTS 
}

code_003288 {
    JSR $&code_003292
    JSR $&code_003292
    JSR $&code_003292
    RTS 
}

code_003292 {
    STA $7F4B50, X
    INC 
    INX 
    INX 
    RTS 
}

code_00329A {
    REP #$20
    TXA 
    CLC 
    ADC #$0040
    TAX 
    SEP #$20
    RTS 
}

code_0032A5 {
    PLX 
    LDA $119D
    DEC 
    CMP $F2
    BCS loc_0032B1
    JMP $&code_0020D2

  loc_0032B1:
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2
}

code_0032BA {
    PLX 
    JSR $&code_00216B
    PHX 
    LDX #$A300
    CMP #$20
    BEQ loc_0032D6
    REP #$20
    AND #$001F
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$A400
    TAX 
    SEP #$20

  loc_0032D6:
    STX $1C
    PLX 
    LDA #$7E
    STA $1E
    JSR $&code_00216B
    STA [$1C]
    REP #$20
    INC $1C
    SEP #$20

  loc_0032E8:
    PHA 
    JSR $&code_00216B
    STA [$1C]
    REP #$20
    INC $1C
    SEP #$20
    PLA 
    DEC 
    BNE loc_0032E8
    JMP $&code_0020D2
}

code_0032FB {
    PLX 
    JSR $&code_00216B
    STA $20
    JSR $&code_00216B
    STA $1F
    REP #$20
    LDA $1F
    PHA 
    PHY 
    PHX 
    SEP #$20
    LDA #$00
    STA $1E
    REP #$20
    LDX #$&map_screen.data_00F000
    STX $1C
    LDA $1684
    AND #$0001
    BNE loc_00332F
    SEP #$20
    LDA #$^pool_index_1a1b.command_pool_index_1a1b
    STA $1E
    REP #$20
    LDX #$&pool_index_1a1b.command_pool_index_1a1b
    STX $1C

  loc_00332F:
    LDX #$0000
    LDY #$0000

  loc_003335:
    LDA [$1C], Y
    CMP $1F
    BEQ loc_00333D
    BCS loc_003342

  loc_00333D:
    INY 
    INY 
    INX 
    BRA loc_003335

  loc_003342:
    DEY 
    DEY 
    STY $1F
    DEX 
    SEP #$20
    PLY 
    JSR $&code_00201A
    PLY 
    LDA $1684
    AND #$01
    BEQ loc_003367
    REP #$20
    PLA 
    CLC 
    ADC #$F100
    ORA #$8000
    STA $129C, X
    SEP #$20
    JMP $&code_0020A5

  loc_003367:
    REP #$20
    PLA 
    BIT #$8000
    BEQ loc_00337A
    PHA 
    SEP #$20
    LDA #$1B
    STA $129E, X
    REP #$20
    PLA 

  loc_00337A:
    ORA #$8000
    STA $129C, X
    SEP #$20
    JMP $&code_0020A5
}

code_003385 {
    PLX 
}

code_003386 {
    JSR $&code_00216B
    PHA 
    JSR $&code_00216B
    PHA 
    JSR $&code_0023D3
    PLA 
    STA $1C
    PLA 
    STA $1D
    INC $9B
    LDX $1C
    JSR $&code_001FF7
    JMP $&code_0020A5
}

code_0033A1 {
    PLX 
    LDA $16BE
    BEQ loc_0033D6
    PHX 
    JMP $&code_0032FB
}

code_0033AB {
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    LDX $1C
    LDA $000D, X
    PLX 
    AND #$40
    BEQ loc_0033BD
    JMP $&code_0020D2

  loc_0033BD:
    JSR $&code_0023D3
    BEQ loc_0033CA
    JSR $&code_0023D3
    BEQ loc_0033CA
    JMP $&code_0020D2

  loc_0033CA:
    JMP $&code_0020D7
}

code_0033CD {
    PLX 
    LDA $1615, Y
    BEQ loc_0033D6
    JMP $&code_0020D2

  loc_0033D6:
    JSR $&code_0023D3
    BEQ loc_0033E3
    JSR $&code_0023D3
    BEQ loc_0033E3
    JMP $&code_0020D2

  loc_0033E3:
    JMP $&code_0020D7
}

code_0033E6 {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    LDA $1C
    CLC 
    ADC #$0B
    STA $1C
    LDA ($1C)
    AND #$20
    BEQ loc_0033D6
    JMP $&code_0020D2
}

code_0033FC {
    PLX 
    LDA $F2
    JSR $&module_00_C708.code_004CDE
    LDA $1C
    CLC 
    ADC #$0B
    STA $1C
    LDA ($1C)
    AND #$10
    BEQ loc_0033D6
    JMP $&code_0020D2
}

code_003412 {
    PLX 
    LDA $F7
    AND #$80
    BEQ loc_00341C
    JMP $&code_0020D2

  loc_00341C:
    JSR $&code_0023D3
    BEQ loc_00344C
    LDA $F7
    INC 
    JMP $&code_003439
}

code_003427 {
    PLX 
    LDA $1615, Y
    BEQ loc_003430
    JMP $&code_0020D2

  loc_003430:
    JSR $&code_0023D3
    BEQ loc_00344C
    LDA $1614, Y
    INC 
}

code_003439 {
    PHA 
    JSR $&code_0023D3
    BEQ loc_00344B
    JSR $&code_0023D3
    BEQ loc_00344B
    PLA 
    DEC 
    BNE code_003439
    JMP $&code_0020A5

  loc_00344B:
    PLA 

  loc_00344C:
    JMP $&code_0020D7
}

code_00344F {
    PLX 
    JSR $&code_00216B
    PHX 
    STA $1F
    LDA $119D
    STA $23
    LDX #$0000

  loc_00345E:
    PHX 
    LDA #$0F
    STA $22

  loc_003463:
    LDA $0045, X
    CMP $1F
    BEQ loc_003497
    INX 
    INX 
    DEC $22
    BNE loc_003463
    PLX 
    REP #$20
    TXA 
    CLC 
    ADC #$0080
    TAX 
    SEP #$20
    DEC $23
    BNE loc_00345E
    LDX #$0000
    LDA #$3E
    STA $22

  loc_003486:
    LDA $party_inventory_slot_1, X
    CMP $1F
    BEQ loc_0034A6
    INX 
    INX 
    DEC $22
    BNE loc_003486
    PLX 
    JMP $&code_0020D2

  loc_003497:
    REP #$20
    TXA 
    CLC 
    ADC #$0045
    STA $13FE
    SEP #$20
    PLX 
    BRA loc_0034B2

  loc_0034A6:
    REP #$20
    TXA 
    CLC 
    ADC #$101D
    STA $13FE
    SEP #$20

  loc_0034B2:
    PLX 
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2
}

code_0034BC {
    PLX 
    JSR $&code_00216B
    PHX 
    REP #$20
    AND #$00FF
    TAX 
    LDA $L_script_pageSel, X
    STA $38
    SEP #$20
    PLX 
    LDA #$1C
    STA $3A
    PHX 
    JSR $&module_00_C708.code_0047E9
    PLX 
    JMP $&code_0020D2
}

code_0034DC {
    PLX 
    JSR $&code_00216B
    STA $39
    JSR $&code_00216B
    STA $38
    STZ $3A
    PHX 
    JSR $&module_00_C708.code_0047F2
    PLX 
    JMP $&code_0020D2
}

code_0034F1 {
    LDA #$08
    STA $1C
    LDX #$0000

  loc_0034F8:
    LDA $@map_screen.data_00FF88, X
    CMP #$20
    BNE loc_003504
    LDA #$FE
    BRA loc_00350F

  loc_003504:
    CMP #$3A
    BNE loc_00350C
    LDA #$FB
    BRA loc_00350F

  loc_00350C:
    CLC 
    ADC #$50

  loc_00350F:
    STA $12CE, X
    INX 
    DEC $1C
    BNE loc_0034F8
    LDX #$12CE
    STX $38
    STZ $3A
    PLX 
    JSR $&module_00_C708.code_0047E9
    JMP $&code_0020D2
}

code_003525 {
    PLX 
    JSR $&code_00216B
    STA $39
    JSR $&code_00216B
    STA $38
    STZ $3A
    LDA $1607, Y
    STA $9A
    JSR $&code_00216B
    PHX 
    JSR $&module_00_C708.code_0047F9
    PLX 
    JMP $&code_0020D2
}

code_003542 {
    LDA $1684
    EOR #$01
    STA $1684
    PLX 
    JMP $&code_0020D2
}

code_00354E {
    STZ $1682
    STZ $1683
    LDA $1684
    EOR #$02
    STA $1684
    AND #$02
    BNE loc_003582
    PLX 
    JSR $&code_00216B
    PHX 
    JSR $&module_00_C708.code_004CDE
    LDY #$0000
    LDX #$0000

  loc_00356E:
    LDA $1640, X
    CMP #$4C
    BNE loc_003577
    LDA #$00

  loc_003577:
    STA ($1C), Y
    INX 
    INY 
    CPX #$0008
    BNE loc_00356E
    BRA loc_003590

  loc_003582:
    LDX #$0000

  loc_003585:
    LDA #$4C
    STA $1640, X
    INX 
    CPX #$0008
    BNE loc_003585

  loc_003590:
    PLX 
    JMP $&code_0020D2
}

code_003594 {
    JSR $&code_003613
    PLX 
    JMP $&code_0020D2
}

code_00359B {
    PLX 
    LDA $1615, Y
    CMP #$FE
    BEQ loc_0035E4
    CMP #$00
    BNE loc_0035F3
    LDA $1614, Y
    CMP #$00
    BEQ loc_0035BC
    DEC 
    BEQ loc_0035F3
    DEC 
    BEQ loc_0035E4
    DEC 
    STA $1C
    JSR $&code_003651
    BRA loc_0035D2

  loc_0035BC:
    JSR $&code_0023D3
    LDA $1682
    EOR #$01
    STA $1682
    BNE loc_0035CF
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_0035CF:
    JMP $&code_0020D2

  loc_0035D2:
    JSR $&code_0023D3
    JSR $&code_0023D3
    JSR $&code_0023D3
    JSR $&code_0023D3
    JSR $&code_0023D3
    JMP $&code_0020D2

  loc_0035E4:
    LDA $1640
    CMP #$4C
    BEQ loc_0035D2
    JSR $&code_0023D3
    JSR $&code_0023D3
    BRA loc_0035D2

  loc_0035F3:
    JSR $&code_003613
    LDA $1683
    BEQ loc_00360B
    DEC 
    STA $1C
    STZ $1D
    PHY 
    PHA 
    LDY #$1640
    LDA #$4C
    STA ($1C), Y
    PLA 
    PLY 

  loc_00360B:
    STA $1683
    JSR $&code_003613
    BRA loc_0035D2
}

code_003613 {
    LDA $1683
    CMP #$08
    BEQ loc_003650
    PHX 
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC #$0159
    TAX 
    SEP #$20
    LDA $7F0B48, X
    AND #$FC
    CMP $96
    BNE loc_003636
    LDA #$24
    BRA loc_003638

  loc_003636:
    LDA $96

  loc_003638:
    PHA 
    LDA $7F0B48, X
    AND #$03
    STA $7F0B48, X
    PLA 
    ORA $7F0B48, X
    STA $7F0B48, X
    PLX 
    JSR $&code_002334

  loc_003650:
    RTS 
}

code_003651 {
    PHY 
    LDA $1682
    BNE loc_00365C
    LDY #$F139
    BRA loc_00365F

  loc_00365C:
    LDY #$F249

  loc_00365F:
    STZ $1F
    STZ $20
    LDA $1C
    CLC 
    ADC #$05

  loc_003668:
    INC $1F
    SEC 
    SBC #$0A
    BCS loc_003668
    STZ $1D
    REP #$20
    LDA $1C
    ASL 
    CLC 
    ADC $1C
    CLC 
    ADC $1F
    STA $1C
    LDA ($1C), Y
    SEP #$20
    PLY 
    STA $1C
    LDA $1683
    CMP #$08
    BEQ loc_00369B
    REP #$20
    PHX 
    AND #$00FF
    TAX 
    SEP #$20
    LDA $1C
    STA $1640, X
    PLX 

  loc_00369B:
    JSR $&code_003613
    LDA $1683
    CMP #$08
    BEQ loc_0036A6
    INC 

  loc_0036A6:
    STA $1683
    JSR $&code_003613
    RTS 
}

code_0036AD {
    PLX 
    JSR $&code_003773
    STZ $1E
    JSR $&module_00_C708.code_004C46
    JMP $&code_0020D2
}

code_0036B9 {
    PLX 
    JSR $&code_003773
    STZ $1E
    JSR $&module_00_C708.code_004C79
    JMP $&code_0020D2
}

code_0036C5 {
    PLX 
    JSR $&code_003773
    STZ $1E
    JSR $&code_0036D1
    JMP $&code_0020D2
}

code_0036D1 {
    PHX 
    PHY 
    REP #$20
    LDY #$0000
    LDA [$1C]
    CMP #$03E8
    BCC loc_0036E2
    LDA #$03E7

  loc_0036E2:
    LDX #$0064
    STX $1F
    JSR $&code_0037D8
    LDX #$000A
    STX $1F
    JSR $&code_0037D8
    STA $12CE, Y
    SEP #$20
    PLY 
    PLX 
    STZ $28
    LDA $12CE
    CMP #$00
    BNE loc_003709
    LDA #$FF
    SEC 
    SBC #$80
    STA $28

  loc_003709:
    JSR $&code_0037D2
    LDA $12D0
    CMP #$00
    BNE loc_00371C
    LDA $28
    BEQ loc_00371C
    LDA #$FF
    SEC 
    SBC #$80

  loc_00371C:
    JSR $&code_0037D2
    LDA $12D2
    JSR $&code_0037D2
    RTS 
}

code_003726 {
    PLX 
    LDA $1607, Y
    STA $9A
    JSR $&code_003773
    PHX 
    PHY 
    REP #$20
    LDX $1C
    LDA $L_party_record0_name_lo, X
    JSR $&code_0037F0
    SEP #$20
    LDY #$0000
    STY $1234
    STZ $28

  loc_003746:
    LDY $34
    LDA $12CE, Y
    PLY 
    PLX 
    CMP #$00
    BNE loc_003757
    LDA $28
    BEQ loc_00375C
    LDA #$00

  loc_003757:
    JSR $&code_0037D2
    INC $28

  loc_00375C:
    INC $34
    INC $34
    LDA $34
    CMP #$08
    BEQ loc_00376A
    PHX 
    PHY 
    BRA loc_003746

  loc_00376A:
    LDA $12D6
    JSR $&code_0037D2
    JMP $&code_0020D2
}

code_003773 {
    JSR $&code_00216B
    STA $1D
    JSR $&code_00216B
    STA $1C
    RTS 
}

code_00377E {
    PLX 
    LDA $1607, Y
    STA $9A
    JSR $&code_003773
    PHX 
    PHY 
    REP #$20
    LDX $1C
    LDA $L_party_record0_name_lo, X
    JSR $&code_0037F0
    SEP #$20
    LDY #$0000
    STY $1234
    STZ $28

  loc_00379E:
    LDY $34
    LDA $12CE, Y
    PLY 
    PLX 
    CMP #$00
    BNE loc_0037AF
    LDA $28
    BEQ loc_0037B6
    LDA #$00

  loc_0037AF:
    JSR $&code_0037D2
    INC $28
    BRA loc_0037BB

  loc_0037B6:
    LDA #$FF
    JSR $&code_002443

  loc_0037BB:
    INC $34
    INC $34
    LDA $34
    CMP #$08
    BEQ loc_0037C9
    PHX 
    PHY 
    BRA loc_00379E

  loc_0037C9:
    LDA $12D6
    JSR $&code_0037D2
    JMP $&code_0020D2
}

code_0037D2 {
    ORA #$80
    JSR $&code_002443
    RTS 
}

code_0037D8 {
    STZ $22

  loc_0037DA:
    INC $22
    SEC 
    SBC $1F
    BCS loc_0037DA
    DEC $22
    CLC 
    ADC $1F
    PHA 
    LDA $22
    STA $12CE, Y
    PLA 
    INY 
    INY 
    RTS 
}

code_0037F0 {
    LDY #$0000
    LDX #$2710
    STX $1F
    JSR $&code_0037D8
    LDX #$03E8
    STX $1F
    JSR $&code_0037D8
    LDX #$0064
    STX $1F
    JSR $&code_0037D8
    LDX #$000A
    STX $1F
    JSR $&code_0037D8
    STA $12CE, Y
    RTS 
}

code_003817 {
    PLX 
    JSR $&code_0023D3
    LDA $F7
    STA $69
    AND #$80
    BEQ loc_003827
    LDA #$FF
    STA $69

  loc_003827:
    LDA #$00

  loc_003829:
    PHA 
    DEC 
    CMP $69
    BNE loc_003840
    JSR $&code_0023C6
    PHA 
    JSR $&code_00216B
    STA $34
    JSR $&code_0023D3
    PLA 
    STA $35
    BRA loc_003846

  loc_003840:
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_003846:
    PLA 
    CMP #$02
    BEQ loc_00384E
    INC 
    BRA loc_003829

  loc_00384E:
    LDA $35
    CMP #$1A
    BEQ loc_00385E
    INC $9B
    LDX $34
    JSR $&code_001FF7
    JMP $&code_0020A5

  loc_00385E:
    JMP $&code_0020D7
}

code_003861 {
    PLX 
    JSR $&code_002334
    STZ $9B
    JMP $&code_0020DE
}

code_00386A {
    PLX 
    JSR $&code_0023D3
    LDA $1614, Y
    STA $69
    LDA $1615, Y
    BEQ loc_00387C
    LDA #$FF
    STA $69

  loc_00387C:
    LDA #$00

  loc_00387E:
    PHA 
    DEC 
    CMP $69
    BNE loc_003895
    JSR $&code_0023C6
    PHA 
    JSR $&code_00216B
    STA $34
    JSR $&code_0023D3
    PLA 
    STA $35
    BRA loc_00389B

  loc_003895:
    JSR $&code_0023D3
    JSR $&code_0023D3

  loc_00389B:
    PLA 
    CMP $1616, Y
    BEQ loc_0038A4
    INC 
    BRA loc_00387E

  loc_0038A4:
    LDA $35
    CMP #$1A
    BEQ loc_0038B4
    INC $9B
    LDX $34
    JSR $&code_001FF7
    JMP $&code_0020A5

  loc_0038B4:
    JMP $&code_0020D7
}

code_0038B7 {
    PLX 
    JSR $&code_00216B
    JSR $&module_00_C708.code_0047A4
    INC 
    STA $69
    JSR $&code_00216B
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0F
    STA $6A
    PLA 
    AND #$0F
    SEC 
    SBC $6A
    INC 
    INC 
    STA $6B
    LDA #$FF
    STA $35
    LDA $69
    SEC 
    SBC $6A

  loc_0038E0:
    DEC $6B
    BEQ loc_0038F1
    DEC 
    BEQ loc_0038FA
    PHA 
    JSR $&code_0023D3
    JSR $&code_0023D3
    PLA 
    BRA loc_0038E0

  loc_0038F1:
    LDA $35
    CMP #$FF
    BNE loc_00390B
    JMP $&code_0020D2

  loc_0038FA:
    PHA 
    JSR $&code_00216B
    STA $35
    JSR $&code_00216B
    STA $34
    JSR $&code_0023D3
    PLA 
    BRA loc_0038E0

  loc_00390B:
    LDA $35
    CMP #$1A
    BEQ loc_00391B
    INC $9B
    LDX $34
    JSR $&code_001FF7
    JMP $&code_0020A5

  loc_00391B:
    JMP $&code_0020D7
}

code_00391E {
    PLX 
    JSR $&module_00_C708.code_004C20
    JMP $&code_0020D2
}

code_003925 {
    STA $78
    STZ $79
    ASL $78
    LDA $8C
    BEQ loc_003935
    LDA $78
    ORA #$80
    STA $78

  loc_003935:
    LDX $78
    RTS 
}