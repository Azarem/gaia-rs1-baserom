; Module (Phase 9, scripts/import/code-modules.mjs): tile slots, tilemap blocks and the VRAM transfer queue (bank $09).
---------------------------------------------

?BANK 09

?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_spawn'
?INCLUDE 'engine_core'
?INCLUDE 'sprite_windows'

!L_VMAIN                        002115
!L_VMADDL                       002116
!L_M7A                          00211B
!L_M7B                          00211C
!L_CGADD                        002121
!L_MPYL                         002134
!L_WRMPYA                       004202
!L_WRDIVL                       004204
!L_WRDIVB                       004206
!L_MDMAEN                       00420B
!L_RDDIVL                       004214
!L_RDMPYL                       004216
!DMAP4                          4340

---------------------------------------------

Bank09_AllocTileSlot {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    AND #$C0
    PHA 
    REP #$20
    AND #$00C0
    ASL 
    ASL 
    SEP #$20
    XBA 
    JSL $@display_object_engine.Bank02_Thunk_C6A1
    TXA 
    LDX #$0001
    LDY #$001F

  loc_04CB94:
    BIT $&engine_core.loc_000194+12, X
    BEQ loc_04CB9D
    INX 
    DEY 
    BNE loc_04CB94

  loc_04CB9D:
    ORA $&engine_core.loc_000194+12, X
    STA $&engine_core.loc_000194+12, X
    PLA 
    PHX 
    ORA $01, S
    PLX 
    PLP 
    PLD 
    RTS 
}

Bank09_FreeTileSlot {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    TCD 
    PLA 
    PHB 
    SEP #$20
    STA $01
    REP #$20
    AND #$00C0
    ASL 
    ASL 
    SEP #$20
    XBA 
    JSL $@display_object_engine.Bank02_Thunk_C6A1
    TXA 
    PHA 
    LDA $01
    AND #$1F
    XBA 
    LDA #$00
    XBA 
    TAX 
    PLA 
    EOR #$FF
    AND $&engine_core.loc_000194+12, X
    STA $&engine_core.loc_000194+12, X
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_TextWindowRender_81C6 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000D
    TCD 
    TCS 
    LDA $0E, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    REP #$20
    TXA 
    AND #$00FF
    STA $02
    TXA 
    XBA 
    AND #$00FF
    STA $04
    LDA $01
    LDX $81C6
    LDY #$0180
    AND #$00C0
    CMP #$0040
    BEQ loc_04CC22
    CLC 
    TXA 
    ADC #$0180
    TAX 
    LDY #$0140

  loc_04CC22:
    REP #$20
    BRA loc_04CC42

  loc_04CC26:
    STY $0E
    LDA $02
    SEC 
    SBC $0E
    BNE loc_04CC32
    LDA #$0001

  loc_04CC32:
    STA $0E
    PLX 
    PLY 
    TXA 
    CLC 
    ADC $0E
    TAX 
    TYA 
    SEC 
    SBC $0E
    TAY 
    BEQ loc_04CC57

  loc_04CC42:
    TXA 
    BIT #$0010
    BEQ loc_04CC5A
    AND #$FFE0
    CLC 
    ADC #$0020
    TAX 
    TYA 
    AND #$FFE0
    TAY 
    BNE loc_04CC5A

  loc_04CC57:
    JMP $&code_04CCF5

  loc_04CC5A:
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C7A6
    CPY #$0000
    BEQ loc_04CC57
    PHY 
    PHX 
    LDY $02
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C7C7
    CPY #$0000
    BNE loc_04CC26
    LDY $02
    DEY 
    TXA 
    DEC 
    BIT #$0010
    BNE loc_04CC26
    LDA $04
    STA $06
    BRA loc_04CC94

  loc_04CC86:
    LDY $02
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C7C7
    CPY #$0000
    BNE loc_04CC26

  loc_04CC94:
    LDA $04
    SEC 
    SBC $06
    INC 
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $01, S
    TAX 
    DEC $06
    BNE loc_04CC86
    PLX 
    PLY 
    STX $0A
    LDA $01
    JSR $&Bank09_AllocTileSlot
    STA $0C
    LDX $0A
    LDA $04
    STA $06

  loc_04CCC7:
    LDY $02
    LDA $0C
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDA $04
    SEC 
    SBC $06
    INC 
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $0A
    TAX 
    DEC $06
    BNE loc_04CCC7
    LDX $0A
    BRA loc_04CCF8
}

code_04CCF5 {
    LDX #$0000

  loc_04CCF8:
    PLB 
    STA $0E, S
    TSC 
    CLC 
    ADC #$000D
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_AllocTilemapBlock {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0007
    TCD 
    TCS 
    LDA $08, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    STX $02
    LDX $81C6
    LDY #$0180
    AND #$C0
    CMP #$40
    BEQ loc_04CD4E
    CLC 
    REP #$20
    TXA 
    ADC #$0180
    TAX 
    SEP #$20
    LDY #$0060
    LDA $01
    AND #$C0
    CMP #$80
    BEQ loc_04CD4E
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    LDY #$0140

  loc_04CD4E:
    REP #$20
    TYA 

  loc_04CD51:
    TAY 
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C7A6
    CPY #$0000
    BEQ loc_04CD75
    STY $04
    LDY $02
    JSL $@display_object_engine.Bank02_Thunk_C7C7
    CPY #$0000
    BEQ loc_04CD7A
    TYA 
    CLC 
    ADC $04
    CMP $02
    BEQ loc_04CD75
    BCS loc_04CD51

  loc_04CD75:
    LDX #$0000
    BRA loc_04CD91

  loc_04CD7A:
    TXA 
    SEC 
    SBC $02
    STA $06
    LDA $01
    JSR $&Bank09_AllocTileSlot
    STA $08
    LDX $06
    LDY $02
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX $06

  loc_04CD91:
    PLB 
    STA $08, S
    TSC 
    CLC 
    ADC #$0007
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CD9E {
    JSR $&Bank09_ResolveTilemapAddress
    RTL 
}

Bank09_ResolveTilemapAddress {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0003
    TCD 
    TCS 
    LDA $04, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    STX $02
    CPX #$0000
    BEQ loc_04CE17
    BIT #$20
    BNE loc_04CDCB
    JSR $&Bank09_AllocTilemapBlock
    BRA loc_04CDCE

  loc_04CDCB:
    JSR $&Bank09_TextWindowRender_81C6

  loc_04CDCE:
    REP #$20
    CPX #$0000
    BEQ loc_04CE17
    TXA 
    SEC 
    SBC $81C6
    PHP 
    SEI 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA #$10
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    STA $04
    LDX #$0800
    LDA $01
    AND #$00C0
    CMP #$0040
    BEQ loc_04CE12
    LDA $04
    SEC 
    SBC #$1800
    STA $04
    LDX #$6C00

  loc_04CE12:
    TXA 
    CLC 
    ADC $04
    TAX 

  loc_04CE17:
    PLB 
    STA $04, S
    TSC 
    CLC 
    ADC #$0003
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_ComputeTilemapPointer {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    TXA 
    CMP #$6C00
    BCS loc_04CE5C
    SEC 
    SBC #$0800
    PHP 
    SEI 
    STA $L_WRDIVL
    SEP #$20
    LDA #$10
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001B7+F
    TAX 
    LDA #$0180
    BRA loc_04CE86

  loc_04CE5C:
    SEC 
    SBC #$6C00
    PHP 
    SEI 
    STA $L_WRDIVL
    SEP #$20
    LDA #$10
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    PLP 
    PHA 
    CLC 
    ADC $&engine_core.loc_0001B7+F
    CLC 
    ADC #$0180
    TAX 
    LDA #$01A0

  loc_04CE86:
    SEC 
    SBC $01, S
    PLY 
    TAY 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CE8E {
    JSR $&Bank09_FreeTilemapBlock
    RTL 
}

Bank09_FreeTilemapBlock {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    CPX #$0000
    BEQ loc_04CEBD
    JSR $&Bank09_ComputeTilemapPointer
    LDA $0000, X
    PHA 
    XBA 
    LDA #$00
    XBA 
    JSL $@display_object_engine.Bank02_Thunk_C966
    PLA 
    JSR $&Bank09_FreeTileSlot

  loc_04CEBD:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CEC1 {
    JSR $&Bank09_UpdateTilemapRegion
    RTL 
}

Bank09_UpdateTilemapRegion {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000B
    TCD 
    TCS 
    LDA $0C, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STA $02
    STZ $06
    CPX #$0000
    BNE code_04CEEA
    JMP $&code_04CFB4

  code_04CEEA:
    INC $06
    PHX 
    PHY 
    JSR $&Bank09_ComputeTilemapPointer
    LDA $0000, X
    STA $04
    PHX 
    JSL $@display_object_engine.Bank02_Thunk_C7C7
    TXA 
    SEC 
    SBC $01, S
    PHP 
    SEI 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA #$20
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    CMP #$1000
    BEQ loc_04CF27
    BCC loc_04CF27
    LDA #$1000

  loc_04CF27:
    STA $01, S
    TAX 
    CLC 
    ADC $03, S
    TAY 
    TXA 
    LSR 
    CLC 
    ADC $05, S
    TAX 
    PHX 
    PHY 
    JSR $&Bank09_ComputeTilemapPointer
    TYA 
    BEQ loc_04CF75
    LDA $04
    PHX 
    JSL $@display_object_engine.Bank02_Thunk_C7A6
    TXA 
    SEC 
    SBC $01, S
    PLX 
    CPY #$0000
    BEQ loc_04CF75
    PHP 
    SEI 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA #$20
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    PLY 
    LSR 
    CLC 
    ADC $01, S
    PLX 
    TAX 
    JMP $&code_04CEEA

  loc_04CF75:
    PLY 
    PLX 

  loc_04CF77:
    SEP #$20
    LDA #$03
    XBA 
    LDA $06
    CMP #$01
    BEQ loc_04CF84
    BCS loc_04CF88

  loc_04CF84:
    XBA 
    ORA $03
    XBA 

  loc_04CF88:
    XBA 
    JSR $&Bank09_AllocTransferEntry
    LDA $02
    STA $0004, X
    LDA #$01
    STA $0000, X
    REP #$20
    PLA 
    STA $0005, X
    PLA 
    STA $0002, X
    PLA 
    STA $000C, X
    AND #$1FF0
    LSR 
    LSR 
    LSR 
    LSR 
    PHA 
    JSR $&Bank09_CommitTransferEntry
    PLX 
    DEC $06
    BNE loc_04CF77
}

code_04CFB4 {
    PLB 
    STA $0C, S
    TSC 
    CLC 
    ADC #$000B
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CFC1 {
    JSR $&Bank09_TileIndexToOffset
    RTL 
}

Bank09_TileIndexToOffset {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    TXA 
    AND #$1FF0
    LSR 
    LSR 
    LSR 
    LSR 
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CFE7 {
    JSR $&Bank09_InitTransferQueue
    RTL 
}

Bank09_InitTransferQueue {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX #$0080
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81C8
    LDA #$00
    LDY #$0080
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX #$0080
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81CA
    LDA #$00
    LDY #$0080
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDA #$00
    STA $81CC
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D02D {
    JSR $&Bank09_FreeTransferQueueBuffers
    RTL 
}

Bank09_FreeTransferQueueBuffers {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX $81C8
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    LDX $81CA
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D056 {
    JSR $&Bank09_AllocTransferEntry
    RTL 
}

Bank09_AllocTransferEntry {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    PHA 

  loc_04D06D:
    LDX $81C8
    LDY #$0008

  loc_04D073:
    LDA $000F, X
    BEQ loc_04D08E
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEY 
    BNE loc_04D073
    JSR $&Bank09_ProcessTransferQueue
    JSL $@display_object_engine.Bank02_Thunk_BCFE
    BRA loc_04D06D

  loc_04D08E:
    PLA 
    STA $000F, X
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D09A {
    JSR $&Bank09_ClearTransferEntryField0F
    RTL 
}

Bank09_ClearTransferEntryField0F {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STZ $000F, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D0B8 {
    JSR $&Bank09_CommitTransferEntry
    RTL 
}

Bank09_CommitTransferEntry {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STX $01
    LDA $000F, X
    ORA #$80
    STA $000F, X
    AND #$07
    CMP #$03
    BEQ loc_04D0ED
    CMP #$04
    BEQ loc_04D0F9
    CMP #$05
    BNE loc_04D103
    LDA #$80
    STA $0001, X
    BRA loc_04D103

  loc_04D0ED:
    LDA #$18
    STA $0001, X
    LDA #$80
    STA $000B, X
    BRA loc_04D103

  loc_04D0F9:
    LDA #$22
    STA $0001, X
    LDA #$00
    STA $000B, X

  loc_04D103:
    LDA $81CC
    CMP #$08
    BNE loc_04D110
    JSL $@display_object_engine.Bank02_Thunk_BCFE
    BRA loc_04D103

  loc_04D110:
    INC $8028
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $81CA
    TAY 
    PHY 
    LDA #$0010
    LDX $01
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    LDA $01
    SEC 
    SBC $81C8
    SEP #$20
    PLY 
    STA $000F, Y
    INC $81CC
    DEC $8028
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_FlushTransferQueue {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    TCD 
    PLA 
    PHB 
    SEP #$20
    LDA #$08
    SEC 
    SBC $001980
    STA $01
    LDA $81CC
    CMP $001980
    BEQ loc_04D176
    BCC loc_04D176
    LDA $001980

  loc_04D176:
    PHA 
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    SEC 
    SBC #$1980
    EOR #$FFFF
    INC 
    TAY 
    LDA $01
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    SEC 
    TYA 
    SBC $01, S
    TAY 
    LDA #$1980
    SEC 
    SBC $01, S
    TAX 
    SEP #$20
    LDA #$00
    PHA 
    PHX 
    PHA 
    PHY 
    JSR $&sprite_windows.Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    PLA 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D1D5 {
    JSR $&Bank09_ProcessTransferQueue
    RTL 
}

Bank09_ProcessTransferQueue {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    PHP 
    SEI 
    LDX $81C8
    BEQ loc_04D206
    LDA $81CC
    BEQ loc_04D206
    LDA $0019A0
    BNE loc_04D203
    JSR $&Bank09_FlushTransferQueueA
    BRA loc_04D206

  loc_04D203:
    JSR $&Bank09_FlushTransferQueueB

  loc_04D206:
    INC $8028
    PLP 
    DEC $8028
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_FlushTransferQueueA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    LDA $81CC
    STA $81D0
    LDA $001980
    CMP #$08
    BEQ loc_04D231
    JSR $&Bank09_FlushTransferQueue
    STA $81D0

  loc_04D231:
    LDA $81D0
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    PHA 
    SEC 
    SBC #$1980
    EOR #$FFFF
    INC 
    TAY 
    SEP #$20
    LDA #$7F
    PHA 
    LDX $81CA
    PHX 
    LDA #$00
    PHA 
    PHY 
    JSR $&sprite_windows.Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDA $81D0
    CMP $81CC
    BEQ loc_04D2B5
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $81CA
    TAX 
    LDY $81CA
    LDA $81CC
    SEC 
    SBC $81D0
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    SEP #$20

  loc_04D2B5:
    LDA $81CC
    SEC 
    SBC $81D0
    STA $81CC
    SEI 
    LDA $001980
    SEC 
    SBC $81D0
    STA $001980
    STA $81CE
    PLP 
    PLD 
    RTS 
}

Bank09_FlushTransferQueueB {
    PHD 
    PHP 
    REP #$20
    PHB 
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA $81CC
    STA $01
    LDX $81CA

  loc_04D2E6:
    STX $02
    PEA $0007
    LDA #$7F
    PHA 
    PHX 
    LDA #$00
    PHA 
    PEA $DMAP4
    JSR $&sprite_windows.Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $02
    LDA $000B, X
    STA $L_VMAIN
    BNE loc_04D316
    LDA $000C, X
    STA $L_CGADD
    BRA loc_04D321

  loc_04D316:
    REP #$20
    LDA $000C, X
    STA $L_VMADDL
    SEP #$20

  loc_04D321:
    LDA #$10
    STA $L_MDMAEN
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04D2E6
    LDA $81CC
    STA $81D0
    LDA #$08
    SEC 
    SBC $81CC
    STA $81CE
    STZ $81CC
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D351 {
    JSR $&Bank09_ReleaseTransferEntries
    RTL 
}

Bank09_ReleaseTransferEntries {
    PHD 
    PHP 
    REP #$20
    PHB 
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX $81C8
    BEQ loc_04D3DC
    LDA $001980
    SEC 
    SBC $81CE
    BEQ loc_04D3DC
    STA $01
    LDA $81CE
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$10
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$1900
    TAX 
    SEP #$20

  loc_04D399:
    LDA $00000F, X
    REP #$20
    AND #$00FF
    CLC 
    ADC $81C8
    TAY 
    SEP #$20
    LDA $000F, Y
    AND #$08
    BEQ loc_04D3C2
    LDA $0004, Y
    CMP #$7F
    BNE loc_04D3C2
    PHX 
    PHY 
    LDX $0002, Y
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLY 
    PLX 

  loc_04D3C2:
    LDA #$00
    STA $000F, Y
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04D399
    LDA $001980
    STA $81CE

  loc_04D3DC:
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D3E9; RTL` -> `Bank09_WaitCounterDelta` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D3E5 {
    JSR $&Bank09_WaitCounterDelta
    RTL 
}

---------------------------------------------
; WaitOnAB02 helper: returns `A = $7F:81CC - $7F:81CE + 8`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; WaitOnAB02 helper; returns `A = $7F:81CC - $7F:81CE + 8`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_WaitCounterDelta {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA #$08
    SEC 
    SBC $81CE
    CLC 
    ADC $81CC
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D40A {
    JSR $&Bank09_InitSpriteWindowPool
    RTL 
}

Bank09_InitSpriteWindowPool {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    LDX #$0020
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81E8
    LDY #$0020
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX #$0180
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81EA
    LDY #$0180
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDA #$0030
    STA $01
    LDX $81EA
    STX $81EC

  loc_04D455:
    TXA 
    CLC 
    ADC #$0008
    STA $0006, X
    TAX 
    DEC $01
    BNE loc_04D455
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D46C {
    JSR $&Bank09_FreeSpriteWindowBuffers
    RTL 
}

Bank09_FreeSpriteWindowBuffers {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDX $81EA
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    LDX $81E8
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}