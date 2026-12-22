; Module (Phase 9, scripts/import/code-modules.mjs): tile-row upload and tile pattern drawing (bank $09).
---------------------------------------------

?BANK 09

?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_objects'
?INCLUDE 'engine_core'
?INCLUDE 'sprite_windows'
?INCLUDE 'tilemap_transfer'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_status_flags     000C
!L_BG1HOFS                      00210D
!L_BG1VOFS                      00210E
!L_WRMPYA                       004202
!L_WRDIVL                       004204
!L_WRDIVH                       004205
!L_WRDIVB                       004206
!L_RDDIVL                       004214
!L_RDMPYL                       004216

---------------------------------------------

; `$C037` (`Bank09_TileRowUpload_819C`) and `$C086` (`Bank09_TileRowUpload_819A`); called from `$CAF8` and `$CADA`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_TileRowUpload_819C {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$A000
    TAX 
    SEP #$20
    LDY #$0020
    PHY 
    LDA #$15
    PHA 
    PHX 
    LDX $&engine_core.loc_000194+8
    BEQ loc_04C06C
    JSR $&sprite_windows.Bank09_MarkSlotUsed

  loc_04C06C:
    LDA #$7F
    PHA 
    LDA #$01
    JSR $&sprite_windows.Bank09_AllocDisplaySlot
    STX $&engine_core.loc_000194+8
    PHX 
    JSR $&sprite_windows.Bank09_TransferToVram
    TDC 
    TCS 
    LDX $&engine_core.loc_000194+8
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLP 
    PLD 
    RTS 
}

Bank09_TileRowUpload_819A {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$A000
    TAX 
    SEP #$20
    LDY #$0020
    PHY 
    LDA #$15
    PHA 
    PHX 
    LDX $&engine_core.loc_000194+6
    BEQ loc_04C0BB
    JSR $&sprite_windows.Bank09_MarkSlotUsed

  loc_04C0BB:
    LDA #$7F
    PHA 
    LDA #$01
    JSR $&sprite_windows.Bank09_AllocDisplaySlot
    STX $&engine_core.loc_000194+6
    PHX 
    JSR $&sprite_windows.Bank09_TransferToVram
    TDC 
    TCS 
    LDX $&engine_core.loc_000194+6
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLP 
    PLD 
    RTS 
}

Bank09_QueueBank03TileTransfer {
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
    ASL 
    ASL 
    XBA 
    LDA #$00
    REP #$20
    CLC 
    ADC #$8000
    PHA 
    LDA #$0003
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    PLA 
    STA $0002, X
    LDA #$0400
    STA $0005, X
    LDA #$0400
    STA $party_record0_status_flags, X
    SEP #$20
    LDA #$01
    STA $party_record0_name_lo, X
    LDA #$0C
    STA $party_record0_name_hi, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    PLP 
    PLD 
    RTS 
}

Bank09_QueueTileGraphicsUpload {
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
    ASL 
    ASL 
    XBA 
    LDA #$00
    REP #$20
    CLC 
    ADC #$8020
    PHA 
    LDA #$0003
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    PLA 
    STA $0002, X
    LDA #$07E0
    STA $0005, X
    LDA #$0010
    STA $party_record0_status_flags, X
    SEP #$20
    LDA #$01
    STA $party_record0_name_lo, X
    LDA #$0C
    STA $party_record0_name_hi, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    PLP 
    PLD 
    RTS 
}

Bank09_ExpandCompressedTiles {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0005
    TCD 
    TCS 
    LDA $06, S
    LDA #$0800
    STA $02
    STX $04
    STY $06

  loc_04C16C:
    SEP #$20
    LDA $1E0000, X
    INX 
    BIT #$E0
    BNE loc_04C17D
    STA $party_record0_name_lo, Y
    INY 
    BRA loc_04C1AE

  loc_04C17D:
    PHX 
    PHA 
    AND #$0F
    INC 
    ASL 
    STA $01
    PLA 
    LSR 
    LSR 
    LSR 
    DEC 
    DEC 
    REP #$20
    AND #$001E
    PHA 
    TYA 
    SEC 
    SBC $01, S
    PLX 
    TAX 
    INC $02
    SEP #$20

  loc_04C19B:
    LDA $party_record0_name_lo, X
    STA $party_record0_name_lo, Y
    REP #$20
    DEC $02
    SEP #$20
    INX 
    INY 
    DEC $01
    BNE loc_04C19B
    PLX 

  loc_04C1AE:
    REP #$20
    DEC $02
    BNE loc_04C16C
    STA $06, S
    TSC 
    CLC 
    ADC #$0005
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_BuildTileBlockPattern {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    PHY 
    JSR $&Bank09_QueueBank03TileTransfer
    PLX 
    LDY $&engine_core.loc_000194+4
    JSR $&Bank09_ExpandCompressedTiles
    LDX $&engine_core.loc_000194+4
    REP #$20
    LDA #$0400
    STA $01

  loc_04C1E5:
    LDA $party_record0_name_lo, X
    STA $03
    ASL 
    ASL 
    ASL 
    AND #$C000
    STA $05
    LDA $03
    LDY #$0400
    AND #$0400
    BEQ loc_04C1FF
    LDY #$0800

  loc_04C1FF:
    TYA 
    ORA $05
    STA $05
    LDA $03
    LSR 
    LSR 
    LSR 
    AND #$0060
    ORA $05
    STA $05
    LDA $03
    AND #$001F
    ORA $05
    STA $party_record0_name_lo, X
    INX 
    INX 
    DEC $01
    BNE loc_04C1E5
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTileColumnForward {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    STA $01
    STX $02
    STY $04
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    STA $08

  loc_04C269:
    LDX $02
    LDA $01
    STA $07

  loc_04C26F:
    LDA $01
    STA $06
    PHY 

  loc_04C274:
    REP #$20
    TXA 
    AND #$C03F
    CLC 
    ADC #$0440
    STA $party_record0_name_lo, Y
    INY 
    INY 
    INX 
    SEP #$20
    DEC $06
    BNE loc_04C274
    PLY 
    CLC 
    REP #$20
    TYA 
    ADC #$0040
    TAY 
    SEP #$20
    DEC $07
    BNE loc_04C26F
    LDA $01
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC $04
    TAY 
    STA $04
    SEP #$20
    DEC $08
    BNE loc_04C269
    LDA $01
    DEC 
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    ASL 
    CLC 
    ADC $04
    TAY 
    SEP #$20
    REP #$20
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTileColumnBackward {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0006
    TCD 
    TCS 
    LDA $07, S
    SEP #$20
    STA $01
    STX $02
    STY $04
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    STA $08

  loc_04C318:
    LDX $02
    LDA $01
    STA $07

  loc_04C31E:
    LDA $01
    STA $06
    PHY 
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC $01, S
    TAY 

  loc_04C32D:
    DEY 
    DEY 
    REP #$20
    TXA 
    AND #$C03F
    CLC 
    ADC #$0440
    STA $party_record0_name_lo, Y
    INX 
    SEP #$20
    DEC $06
    BNE loc_04C32D
    PLY 
    CLC 
    REP #$20
    TYA 
    ADC #$0040
    TAY 
    SEP #$20
    DEC $07
    BNE loc_04C31E
    LDA $01
    REP #$20
    AND #$00FF
    ASL 
    CLC 
    ADC $04
    TAY 
    STA $04
    SEP #$20
    DEC $08
    BNE loc_04C318
    LDA $01
    DEC 
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$20
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    ASL 
    CLC 
    ADC $04
    TAY 
    SEP #$20
    REP #$20
    STA $07, S
    TSC 
    CLC 
    ADC #$0006
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTilePatternA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    STX $02
    STY $04
    STA $01
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    INC 
    LSR 
    STA $06

  loc_04C3D3:
    LDA $01
    JSR $&Bank09_DrawTileColumnForward
    LDX $02
    LDA $01
    JSR $&Bank09_DrawTileColumnForward
    LDX $02
    DEC $06
    BNE loc_04C3D3
    REP #$20
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTilePatternB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    STX $02
    STY $04
    STA $01
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    INC 
    LSR 
    STA $06

  loc_04C432:
    LDA $01
    JSR $&Bank09_DrawTileColumnForward
    LDX $02
    LDA $01
    JSR $&Bank09_DrawTileColumnBackward
    LDX $02
    DEC $06
    BNE loc_04C432
    REP #$20
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTilePatternC {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0004
    TCD 
    TCS 
    LDA $05, S
    SEP #$20
    STX $02
    STY $04
    STA $01
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    INC 
    LSR 
    INC 
    LSR 
    INC 
    LSR 
    STA $06

  loc_04C495:
    LDA $01
    JSR $&Bank09_DrawTileColumnBackward
    LDX $02
    LDA $01
    JSR $&Bank09_DrawTileColumnForward
    LDX $02
    DEC $06
    BNE loc_04C495
    LDA $01
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $01
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $02
    STA $02
    TAX 
    SEP #$20
    LDA #$20
    CLC 
    ADC $01
    DEC 
    PHP 
    SEI 
    STA $L_WRDIVL
    LDA #$00
    STA $L_WRDIVH
    LDA $01
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    SEP #$20
    PLP 
    INC 
    LSR 
    INC 
    LSR 
    INC 
    LSR 
    PHA 
    ASL 
    ASL 
    SEC 
    SBC $01, S
    STA $06
    PLA 

  loc_04C4FB:
    LDA $01
    JSR $&Bank09_DrawTileColumnForward
    LDX $02
    LDA $01
    JSR $&Bank09_DrawTileColumnBackward
    LDX $02
    DEC $06
    BNE loc_04C4FB
    REP #$20
    STA $05, S
    TSC 
    CLC 
    ADC #$0004
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_RecordTilePatternA {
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
    PHY 
    JSR $&Bank09_QueueBank03TileTransfer
    LDY $&engine_core.loc_000194+4
    PLX 
    LDA #$02
    JSR $&Bank09_DrawTilePatternC
    PLP 
    PLD 
    RTS 
}

Bank09_RecordTilePatternB {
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
    PHY 
    JSR $&Bank09_QueueBank03TileTransfer
    LDY $&engine_core.loc_000194+4
    PLX 
    LDA #$02
    JSR $&Bank09_DrawTilePatternB
    PLP 
    PLD 
    RTS 
}

Bank09_RecordTilePatternC {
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
    PHY 
    JSR $&Bank09_QueueBank03TileTransfer
    LDY $&engine_core.loc_000194+4
    PLX 
    LDA #$04
    JSR $&Bank09_DrawTilePatternA
    PLP 
    PLD 
    RTS 
}

Bank09_RecordTilePatternD {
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
    PHY 
    JSR $&Bank09_QueueBank03TileTransfer
    LDY $&engine_core.loc_000194+4
    CLC 
    REP #$20
    TYA 
    ADC #$0180
    TAY 
    SEP #$20
    PLX 
    LDA $1E0000, X
    XBA 
    LDA $1E0000, X
    REP #$20
    AND #$C03F
    CLC 
    ADC #$0440
    STA $party_record0_name_lo, Y
    TYX 
    INY 
    INY 
    LDA #$067E
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    PLP 
    PLD 
    RTS 
}

Bank09_ExpandTileBlock {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA #$08
    STA $02

  loc_04C5BE:
    LDA #$08
    STA $01

  loc_04C5C2:
    LDA $1E0000, X
    XBA 
    LDA $1E0000, X
    REP #$20
    AND #$C03F
    BEQ loc_04C5D9
    CLC 
    ADC #$0800
    STA $party_record0_name_lo, Y

  loc_04C5D9:
    INX 
    INY 
    INY 
    SEP #$20
    DEC $01
    BNE loc_04C5C2
    REP #$20
    TYA 
    CLC 
    ADC #$0030
    TAY 
    SEP #$20
    DEC $02
    BNE loc_04C5BE
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_DrawTileBlock {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0008
    TCD 
    TCS 
    LDA $09, S
    SEP #$20
    STA $0A
    STX $08
    LDA $08
    AND #$0F
    STA $01
    LDA $08
    LSR 
    LSR 
    LSR 
    LSR 
    REP #$20
    AND #$00FF
    STA $02
    SEP #$20
    LDA $09
    JSR $&Bank09_TileRowUpload_819A
    REP #$20
    LDA $02
    CLC 
    ADC #$BE68
    TAX 
    SEP #$20
    LDA $1E0000, X
    JSR $&Bank09_QueueTileGraphicsUpload
    REP #$20
    LDA $0A
    AND #$00FF
    BNE loc_04C68D
    LDA $02
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$40
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $02
    CLC 
    ADC #$C278
    STA $04
    LDA $02
    CLC 
    ADC #$BE78
    STA $02
    LDA $&engine_core.loc_000194+4
    CLC 
    ADC #$0030
    STA $06

  loc_04C66F:
    SEP #$20
    LDX $02
    LSR $01
    BCC loc_04C679
    LDX $04

  loc_04C679:
    LDY $06
    JSR $&Bank09_ExpandTileBlock
    REP #$20
    LDA $06
    SEC 
    SBC #$0010
    STA $06
    CMP $&engine_core.loc_000194+4
    BCS loc_04C66F

  loc_04C68D:
    STA $09, S
    TSC 
    CLC 
    ADC #$0008
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_SetTileRowFlag {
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
    STZ $&engine_core.loc_000194+10
    CMP #$05
    BEQ loc_04C6B6
    CMP #$06
    BEQ loc_04C6B6
    CMP #$0D
    BEQ loc_04C6B6
    BRA loc_04C6BB

  loc_04C6B6:
    LDA #$01
    STA $&engine_core.loc_000194+10

  loc_04C6BB:
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_04C6BE [
  &Bank09_BuildTileBlockPattern   ;00
  &Bank09_RecordTilePatternA   ;01
  &Bank09_RecordTilePatternB   ;02
  &Bank09_RecordTilePatternC   ;03
]
---------------------------------------------

; Indexed stub; tile-record dispatcher (`$C6CA`). (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)
; Thunk `$C6C6` and body `$C6CA` (`Bank09_RecordDispatch`), called from bank-2 `$D8` through `$AA36`; indexes 4-byte records at `$1E:BDE8`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_Thunk_C6C6 {
    JSR $&Bank09_RecordDispatch
    RTL 
}

---------------------------------------------
; Context endpoints outside the gap: record dispatch then `$800`-byte VRAM upload. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)
; Masks its argument to 5 bits and indexes 4-byte records at `$1E:BDE8`. Byte 0 is passed to `$C037` (`Bank09_TileRowUpload_819C`); `(byte 1 >> 3) & $1E` is stored to `$7F:81A2` and used as the X index of the local jump table at `$C6BE`; the low nibble of byte 1 is the A argument and bytes 2-3 are loaded into Y for that dispatch. It finishes with calls to `$C5F7` (`Bank09_DrawTileBlock`) and `$C699` (`Bank09_SetTileRowFlag`). (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Indexed context endpoints called by `$D8`)

Bank09_RecordDispatch {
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
    STA $01
    PHX 
    REP #$20
    AND #$001F
    ASL 
    ASL 
    TAX 
    SEP #$20
    STX $02
    LDA $@display_objects.display_object_records, X
    JSR $&Bank09_TileRowUpload_819C
    LDX $02
    LDA $@display_objects.display_object_records+1, X
    LSR 
    LSR 
    LSR 
    REP #$20
    AND #$001E
    STA $81A2
    PHA 
    LDA $@display_objects.display_object_records+2, X
    TAY 
    SEP #$20
    LDA $@display_objects.display_object_records+1, X
    AND #$0F
    PLX 
    JSR ($&binary_04C6BE, X)
    PLX 
    LDA #$00
    XBA 
    LDA $01
    CMP #$1E
    BCC loc_04C724
    XBA 
    LDA #$01
    XBA 

  loc_04C724:
    XBA 
    JSR $&Bank09_DrawTileBlock
    LDA $01
    JSR $&Bank09_SetTileRowFlag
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
; Indexed stub; queues `$800` bytes from `$7F:8198` to VRAM `$4000` (`$C73A`). (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)
; Thunk `$C736` and body `$C73A` (`Bank09_QueueVramUpload_4000`), called from bank-2 `$D8` through `$AA3B`; queues `$800` bytes from `$7F:8198` to VRAM `$4000`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_Thunk_C736 {
    JSR $&Bank09_QueueVramUpload_4000
    RTL 
}

---------------------------------------------
; Calls `$D05A` (`Bank09_AllocTransferEntry`) with `A=3`, fills a transfer entry with source `$7F:8198`, VRAM destination `$4000`, length `$800`, then calls `$D0BC` (`Bank09_CommitTransferEntry`) and `JSL $02:BCFE`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Indexed context endpoints called by `$D8`)

Bank09_QueueVramUpload_4000 {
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
    LDA #$03
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    REP #$20
    LDA $8198
    STA $0002, X
    LDA #$4000
    STA $000C, X
    LDA #$0800
    STA $0005, X
    SEP #$20
    LDA #$7F
    STA $0004, X
    LDA #$01
    STA $0000, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    JSL $@display_object_engine.Bank02_Thunk_BCFE
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Indexed stub; endpoint not named here. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)
; Indexed thunk/body pairs `$C77D`/`$C781` (`Bank09_QueueVramUpload_4400`) and `$C7C4`/`$C7C8` (`Bank09_GetTileRowFlag`); `$C7C8` ends at `$C7E2`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_Thunk_C77D {
    JSR $&Bank09_QueueVramUpload_4400
    RTL 
}

Bank09_QueueVramUpload_4400 {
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
    LDA #$03
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    REP #$20
    LDA $8198
    STA $0002, X
    LDA #$4400
    STA $000C, X
    LDA #$0800
    STA $0005, X
    SEP #$20
    LDA #$7F
    STA $0004, X
    LDA #$01
    STA $0000, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    JSL $@display_object_engine.Bank02_Thunk_BCFE
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Indexed stub; endpoint `$C7C8` ends at `$C7E2`, the start of the gap map. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C7C4 {
    JSR $&Bank09_GetTileRowFlag
    RTL 
}

Bank09_GetTileRowFlag {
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
    LDA $81A4
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; no in-gap callers. `$C7E6` applies packed signed BG1 X/Y deltas to shadows and PPU registers. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)
; 18 thunks, 18 endpoint bodies, helper `$C846`, and 2 zero padding bytes; detailed map below. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_Thunk_C7E2 {
    JSR $&Bank09_BG1ScrollDeltaDirect
    RTL 
}

---------------------------------------------
; No in-gap caller; applies a packed signed X/Y scroll delta directly to shadows and PPU registers. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollDeltaDirect {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    XBA 
    REP #$20
    AND #$00FF
    BIT #$0080
    BEQ loc_04C809
    ORA #$FF80

  loc_04C809:
    LDX #$8188
    CLC 
    ADC $0006, X
    STA $0006, X
    SEP #$20
    STA $L_BG1VOFS
    XBA 
    STA $L_BG1VOFS
    LDA $01
    REP #$20
    AND #$00FF
    BIT #$0080
    BEQ loc_04C82D
    ORA #$FF80

  loc_04C82D:
    CLC 
    ADC $0004, X
    STA $0004, X
    SEP #$20
    STA $L_BG1HOFS
    XBA 
    STA $L_BG1HOFS
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_BG1ScrollStage {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDA $party_record0_name_hi, X
    STA $&engine_core.loc_000194+A
    LDA $0006, X
    STA $&engine_core.loc_000194+C
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; BG1 Y scroll +arg, ungated. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C85F {
    JSR $&Bank09_BG1ScrollYAdd
    RTL 
}

---------------------------------------------
; BG1 Y scroll `+= arg`, ungated. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)
; Timed alternation of ungated Y `+4`/`-4`; handler initializes `+$02=2`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollYAdd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $0006, X
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; BG1 Y scroll -arg, ungated. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C884 {
    JSR $&Bank09_BG1ScrollYSub
    RTL 
}

---------------------------------------------
; BG1 Y scroll `-= arg`, ungated. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollYSub {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $0006, X
    SEC 
    SBC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; BG1 X scroll +arg, ungated. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C8A9 {
    JSR $&Bank09_BG1ScrollXAdd
    RTL 
}

---------------------------------------------
; BG1 X scroll `+= arg`, ungated. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollXAdd {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $party_record0_name_hi, X
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; BG1 X scroll -arg, ungated. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C8CE {
    JSR $&Bank09_BG1ScrollXSub
    RTL 
}

---------------------------------------------
; BG1 X scroll `-= arg`, ungated. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollXSub {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $party_record0_name_hi, X
    SEC 
    SBC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; gated BG1 Y scroll +arg. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C8F3 {
    JSR $&Bank09_BG1ScrollYAddGated
    RTL 
}

---------------------------------------------
; Gated BG1 Y scroll `+= arg`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)
; Timed alternation of gated Y `+arg`/`-arg`; handler does not initialize `+$02`, so first entry at zero wraps to `$FF`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollYAddGated {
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
    XBA 
    LDA $&engine_core.loc_000194+E
    BEQ loc_04C922
    XBA 
    REP #$20
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $0006, X
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    SEP #$20

  loc_04C922:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; gated BG1 Y scroll -arg. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C925 {
    JSR $&Bank09_BG1ScrollYSubGated
    RTL 
}

---------------------------------------------
; Gated BG1 Y scroll `-= arg`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollYSubGated {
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
    XBA 
    LDA $&engine_core.loc_000194+E
    BEQ loc_04C954
    XBA 
    REP #$20
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $0006, X
    SEC 
    SBC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    SEP #$20

  loc_04C954:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; gated BG1 X scroll +arg. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C957 {
    JSR $&Bank09_BG1ScrollXAddGated
    RTL 
}

---------------------------------------------
; Gated BG1 X scroll `+= arg`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollXAddGated {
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
    XBA 
    LDA $&engine_core.loc_000194+E
    BEQ loc_04C986
    XBA 
    REP #$20
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $party_record0_name_hi, X
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    SEP #$20

  loc_04C986:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; gated BG1 X scroll -arg. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C989 {
    JSR $&Bank09_BG1ScrollXSubGated
    RTL 
}

---------------------------------------------
; Gated BG1 X scroll `-= arg`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollXSubGated {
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
    XBA 
    LDA $&engine_core.loc_000194+E
    BEQ loc_04C9B8
    XBA 
    REP #$20
    AND #$00FF
    PHA 
    LDX #$8188
    LDA $party_record0_name_hi, X
    SEC 
    SBC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_BG1ScrollStage
    SEP #$20

  loc_04C9B8:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; no in-gap callers. `$C9BF` flushes staged scroll to PPU `$210D/$210E`. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C9BB {
    JSR $&Bank09_BG1ScrollFlush
    RTL 
}

---------------------------------------------
; No in-gap caller; flushes staged scroll words to PPU `$210D/$210E`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_BG1ScrollFlush {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    LDA #$02
    STA $01
    LDY #$0000
    LDX #$0000

  loc_04C9DC:
    LDA $819E, Y
    STA $L_BG1HOFS, X
    INY 
    LDA $819E, Y
    STA $L_BG1HOFS, X
    INX 
    INY 
    DEC $01
    BNE loc_04C9DC
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot A (`$7F:819A`) shift-left/requeue. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_C9F8 {
    JSR $&Bank09_TileRowShiftA
    RTL 
}

---------------------------------------------
; Slot A phases: shift/requeue, save, restore/requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)
; Shift 30 bytes left and requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowShiftA {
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
    LDX $819A
    JSR $&sprite_windows.Bank09_TileRowShiftBuffer
    LDX $819A
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot A save 32 bytes to handle+`$200`. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CA1F {
    JSR $&Bank09_TileRowSaveA
    RTL 
}

---------------------------------------------
; Save 32 bytes to handle+`$200`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowSaveA {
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
    LDX $819A
    JSR $&sprite_windows.Bank09_TileRowSaveBackup
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot A restore/requeue. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CA40 {
    JSR $&Bank09_TileRowRestoreA
    RTL 
}

---------------------------------------------
; Restore from handle+`$200` and requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowRestoreA {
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
    LDX $819A
    JSR $&sprite_windows.Bank09_TileRowRestoreBackup
    LDX $819A
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot B (`$7F:819C`) shift-left/requeue. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CA67 {
    JSR $&Bank09_TileRowShiftB
    RTL 
}

---------------------------------------------
; Slot B phases: shift/requeue, save, restore/requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)
; Shift 30 bytes left and requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowShiftB {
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
    LDX $819C
    JSR $&sprite_windows.Bank09_TileRowShiftBuffer
    LDX $819C
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot B save 32 bytes to handle+`$200`. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CA8E {
    JSR $&Bank09_TileRowSaveB
    RTL 
}

---------------------------------------------
; Save 32 bytes to handle+`$200`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowSaveB {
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
    LDX $819C
    JSR $&sprite_windows.Bank09_TileRowSaveBackup
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; slot B restore/requeue. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CAAF {
    JSR $&Bank09_TileRowRestoreB
    RTL 
}

---------------------------------------------
; Restore from handle+`$200` and requeue. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Tile-row endpoint behavior)

Bank09_TileRowRestoreB {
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
    LDX $819C
    JSR $&sprite_windows.Bank09_TileRowRestoreBackup
    LDX $819C
    JSR $&sprite_windows.Bank09_QueueSlotUpload
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; tile-row upload on channel `$819A` via `$C086`. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CAD6 {
    JSR $&Bank09_TileRowQueue819A
    RTL 
}

---------------------------------------------
; Queue tile-row upload on channel `$819A` through `$C086`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_TileRowQueue819A {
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
    JSR $&Bank09_TileRowUpload_819A
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Hidden stub; tile-row upload on channel `$819C` via `$C037`. (rs1-baserom rs1-bank02-display-object-opcodes.md, Far-call stubs `$02:AA31-$02:AA9F`)

Bank09_Thunk_CAF4 {
    JSR $&Bank09_TileRowQueue819C
    RTL 
}

---------------------------------------------
; Queue tile-row upload on channel `$819C` through `$C037`. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank-2 caller opcode table)

Bank09_TileRowQueue819C {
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
    JSR $&Bank09_TileRowUpload_819C
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_04CB12 [
  #00   ;00
  #00   ;01
]
---------------------------------------------

; Thunk `$CB14` and body `$CB18` (`Bank09_InitTilemapBuffer`); outside this map. (rs1-baserom rs1-bank09-scroll-tilemap-api.md, Bank context range map)

Bank09_Thunk_CB14 {
    JSR $&Bank09_InitTilemapBuffer
    RTL 
}

Bank09_InitTilemapBuffer {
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
    LDX #$0320
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81C6
    LDY #$0320
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDY #$0020
    LDX #$81A6
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_CB4E {
    JSR $&Bank09_FreeTilemapBuffer
    RTL 
}

Bank09_FreeTilemapBuffer {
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
    LDX $81C6
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}