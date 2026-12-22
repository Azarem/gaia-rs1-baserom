; Module (Phase 9, scripts/import/code-modules.mjs): sprite windows, node chains and the bank-$09 display-object bodies.
---------------------------------------------

?BANK 09

?INCLUDE 'bank03_slots_b800'
?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_spawn'
?INCLUDE 'display_objects'
?INCLUDE 'engine_core'
?INCLUDE 'tilemap_transfer'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_status_flags     000C
!party_record0_state_gate       0014
!party_record0_dexterity        0018
!party_record0_intelligence     001A
!party_record0_willpower        001B
!party_record0_compassion       001C
!L_M7A                          00211B
!L_M7B                          00211C
!L_MPYL                         002134
!L_MPYM                         002135
!L_WRMPYA                       004202
!L_WRDIVL                       004204
!L_WRDIVB                       004206
!L_RDDIVL                       004214
!L_RDMPYL                       004216
!party_record1_name_lo          0080

---------------------------------------------

; Allocates the 32-byte sprite-window record from `$7F:81E8` through `$02:C4C0` with `A=$0120`; writes type 7. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Allocates the 32-byte sprite-window record from `$7F:81E8` through `$02:C4C0` with `A=$0120` and writes type 7. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_AllocSpriteWindowRecord {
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
    LDX $&engine_core.code_0001CB+1D
    LDA #$01
    XBA 
    LDA #$20
    JSL $@display_object_engine.Bank02_Thunk_C4C0
    LDA #$07
    STA $party_record0_name_lo, X
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Allocates a node chain from the `$7F:81EC` free list, attaches sprite records through `$DB30`, and frees the chain through `$D510` on failure. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Allocates a node chain from the `$7F:81EC` free list, unlinks each node, clears `+$06`, attaches a sprite record through `$DB30`, and calls `$D510` when `$DB30` returns zero. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_AllocNodeChain {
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
    AND #$00FF
    STA $01
    LDA $&engine_core.code_0001CB+21
    STA $05
    LDX $&engine_core.code_0001CB+21

  loc_04D4D0:
    TXY 
    LDX $0006, Y
    BEQ loc_04D504
    DEC $01
    BNE loc_04D4D0
    STX $&engine_core.code_0001CB+21
    TYX 
    STZ $0006, X
    LDX $05

  loc_04D4E3:
    STX $03
    JSR $&Bank09_AllocSpriteRecord
    CPX #$0000
    BEQ loc_04D4FC
    TXA 
    LDY $03
    STA $party_record0_name_lo, Y
    LDX $0006, Y
    BNE loc_04D4E3
    LDX $05
    BRA loc_04D504

  loc_04D4FC:
    LDX $05
    JSR $&Bank09_FreeNodeChain
    LDX #$0000

  loc_04D504:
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

---------------------------------------------
; Frees a node chain, releases sprite records through `$DB94`, and pushes nodes onto the `$7F:81EC` free list. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Frees a node chain at X, calls `$DB94` when word `+$00` is nonzero, clears `+$00`, and pushes each node onto the `$7F:81EC` free-list head. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_FreeNodeChain {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    TXY 
    BEQ loc_04D539

  loc_04D51C:
    STY $01
    LDX $party_record0_name_lo, Y
    BEQ loc_04D526
    JSR $&Bank09_FreeSpriteRecord

  loc_04D526:
    LDX $01
    STZ $party_record0_name_lo, X
    LDA $&engine_core.code_0001CB+21
    LDY $0006, X
    STA $0006, X
    STX $&engine_core.code_0001CB+21
    BNE loc_04D51C

  loc_04D539:
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Computes `((A*$20 + X)*2 + Y)` with the PPU multiplier and returns the tilemap offset in `X`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Computes `((A*$20 + X)*2 + Y)` with the PPU multiplier and returns the tilemap offset in X. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_ComputeTilemapOffset {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    STY $01
    STX $03
    LDA $04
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
    STZ $04
    CLC 
    ADC $03
    ASL 
    CLC 
    ADC $01
    TAX 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Rounds and halves the 16-bit argument, multiplies through `$4202`/`$4216`, and returns the row factor. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Rounds the 16-bit argument with `ADC #$0101`/`AND #$FEFE`, halves it, multiplies through `$4202`/`$4216`, and returns the row factor. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_ComputeRowFactor {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    TYA 
    CLC 
    ADC #$0101
    AND #$FEFE
    LSR 
    STA $01
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $02
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Emits a rectangle of tile records through `$D57F` and `$D4B5`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Emits a rectangle of tile records: loops over row and column counts, reads a word per source entry at Y, fills X-linked record fields, and advances Y by 4 or `$80` per row. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_EmitTileRecordRect {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000C
    TCD 
    TCS 
    LDA $0D, S
    SEP #$20
    STX $05
    STY $01
    JSR $&Bank09_ComputeRowFactor
    JSR $&Bank09_AllocNodeChain
    STX $07
    LDY $05
    LDA $02
    INC 
    LSR 
    STA $04

  loc_04D5D4:
    STY $09
    LDA $01
    INC 
    LSR 
    STA $03

  loc_04D5DC:
    REP #$20
    LDA $party_record0_name_lo, Y
    BEQ loc_04D624
    PHY 
    LDY $party_record0_name_lo, X
    STA $0D
    AND #$03FF
    STA $party_record0_name_hi, Y
    SEP #$20
    LDA $0E
    AND #$C0
    EOR #$40
    ORA #$02
    STA $party_record0_name_hi, X
    LDA $0E
    LSR 
    LSR 
    AND #$07
    STA $0006, Y
    LDA $03
    DEC 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0002, X
    LDA $02
    INC 
    LSR 
    SEC 
    SBC $04
    ASL 
    ASL 
    ASL 
    ASL 
    STA $0003, X
    REP #$20
    LDA $0006, X
    TAX 
    PLY 

  loc_04D624:
    CLC 
    TYA 
    ADC #$0004
    TAY 
    SEP #$20
    DEC $03
    BNE loc_04D5DC
    LDY $09
    CLC 
    REP #$20
    TYA 
    ADC #$0080
    TAY 
    SEP #$20
    DEC $04
    BNE loc_04D5D4
    LDX $07
    REP #$20
    STA $0D, S
    TSC 
    CLC 
    ADC #$000C
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D654; RTL` -> `Bank09_SpriteWindowOpen` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D650 {
    JSR $&Bank09_SpriteWindowOpen
    RTL 
}

---------------------------------------------
; OpenSpriteWindow setup: allocates the screen record, copies `$800` bytes, fills the window/sprite fields and calls the `$D495`, `$D542` and `$D5B0` helpers. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; OpenSpriteWindow setup; calls `$D495` (`Bank09_AllocSpriteWindowRecord`), `$D542` (`Bank09_ComputeTilemapOffset`), `$D5B0` (`Bank09_EmitTileRecordRect`) and bank-2 helpers. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_SpriteWindowOpen {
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
    JSR $&Bank09_AllocSpriteWindowRecord
    STX $06
    LDA $01
    XBA 
    LDA #$88
    XBA 
    JSL $@display_object_engine.Bank02_Thunk_DD07
    STX $02
    REP #$20
    LDA $06
    CLC 
    ADC #$0010
    TAY 
    LDA #$0010
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    LDX #$0800
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $04
    LDY #$0800
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDY $04
    LDX $02
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_E24E
    LDX $04
    JSL $@display_object_engine.Bank02_Thunk_E2CA
    STY $08
    LDY $04
    JSR $&Bank09_ComputeTilemapOffset
    LDY $08
    JSR $&Bank09_EmitTileRecordRect
    TXA 
    LDX $06
    STA $001C, X
    LDA $02
    STA $0016, X
    LDA $08
    SEP #$20
    ASL 
    ASL 
    STA $001A, X
    ASL 
    STA $0008, X
    XBA 
    ASL 
    ASL 
    STA $001B, X
    ASL 
    STA $0009, X
    LDX $04
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    LDX $06
    PLB 
    REP #$20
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

---------------------------------------------
; `JSR $09:D6FB; RTL` -> `Bank09_SpriteWindowClose` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D6F7 {
    JSR $&Bank09_SpriteWindowClose
    RTL 
}

---------------------------------------------
; CloseSpriteWindow teardown: frees the child chain through `$D510`, releases the screen record through `$02:DD82`/`$02:C785`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; CloseSpriteWindow teardown; calls `$D510` (`Bank09_FreeNodeChain`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_SpriteWindowClose {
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
    LDY $001C, X
    TYX 
    JSR $&Bank09_FreeNodeChain
    LDX $01
    LDY $0016, X
    TYX 
    JSL $@display_object_engine.Bank02_Thunk_DD82
    LDX $01
    LDY #$0020
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Refreshes child sprite positions and calls `$DBF1` per child. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Refreshes child sprite positions: applies `X+$01` bit-`$40`/`$80` centering to the Y=`X+$1C` child chain and calls `$DBF1` per child. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_RefreshChildPositions {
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
    LDA #$03
    STA $01
    LDA $0001, X
    AND #$C0
    STA $0A
    REP #$20
    LDA $party_record0_intelligence, X
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $party_record0_name_hi, X
    STA $02
    LDA $party_record0_willpower, X
    AND #$00FF
    EOR #$FFFF
    INC 
    CLC 
    ADC $0006, X
    STA $04
    LDA $party_record0_name_hi, X
    STA $06
    LDA $0006, X
    STA $08
    LDY $party_record0_compassion, X
    SEP #$20
    BEQ loc_04D7DE

  loc_04D781:
    LDX $party_record0_name_lo, Y
    LDA $0A
    EOR $party_record0_name_hi, Y
    STA $party_record0_name_lo, X
    LDA $0002, Y
    REP #$20
    AND #$00FF
    CLC 
    ADC $02
    STA $0002, X
    LDA $0A
    AND #$0040
    BEQ loc_04D7AF
    LDA $06
    ASL 
    SEC 
    SBC $0002, X
    SEC 
    SBC #$0008
    STA $0002, X

  loc_04D7AF:
    LDA $0003, Y
    AND #$00FF
    CLC 
    ADC $04
    SEP #$20
    STA $0001, X
    LDA $0A
    AND #$80
    BEQ loc_04D7D2
    LDA $08
    SEC 
    SBC $0001, X
    CLC 
    ADC $08
    SEC 
    SBC #$08
    STA $0001, X

  loc_04D7D2:
    PHY 
    LDA $01
    JSR $&Bank09_SetSpriteAttr
    PLX 
    LDY $0006, X
    BNE loc_04D781

  loc_04D7DE:
    REP #$20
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

---------------------------------------------
; Commits the child chain through `$DBD3` per child. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Commits the child chain at `X+$1C`: walks the chain, calls `$DBD3` for each child, and advances through `+$06`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_CommitChildChain {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDY $party_record0_compassion, X

  loc_04D7FA:
    STY $01
    LDX $party_record0_name_lo, Y
    JSR $&Bank09_CommitSpriteRecord
    LDX $01
    LDY $0006, X
    BNE loc_04D7FA
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; Sign-extends 8-bit `A` to 16-bit. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))
; Sign-extends 8-bit A: masks A to `$00FF` and sets the high byte to `$FF` when bit 7 is set. (rs1-baserom rs1-bank09-display-object-farcalls.md, Nested helpers (9))

Bank09_SignExtend8To16 {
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
    BIT #$0080
    BEQ loc_04D825
    ORA #$FF80

  loc_04D825:
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D82C; RTL` -> `Bank09_SpriteWindowSetLayout` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D828 {
    JSR $&Bank09_SpriteWindowSetLayout
    RTL 
}

---------------------------------------------
; WindowLayoutParams: maps X/Y through `$D810`, writes `X+$04/$06`, refreshes children, and calls `$F4CB`/`$F2E3`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; WindowLayoutParams; calls `$D810` (`Bank09_SignExtend8To16`), `$D733` (`Bank09_RefreshChildPositions`), `$D7EC` (`Bank09_CommitChildChain`), `$F4CB` (`Bank09_GetTileBufferSlot`), `$F2E3` (`Bank09_ComputeObjectBounds`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_SpriteWindowSetLayout {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $01
    STY $03
    JSL $@display_object_engine.Bank02_Thunk_C455
    LDX $01
    LDA $03
    JSR $&Bank09_SignExtend8To16
    ASL 
    ASL 
    ASL 
    STA $05
    LDA $001A, X
    AND #$00FF
    CLC 
    ADC $05
    STA $0004, X
    LDA $04
    JSR $&Bank09_SignExtend8To16
    ASL 
    ASL 
    ASL 
    STA $05
    LDA $001B, X
    AND #$00FF
    CLC 
    ADC $05
    STA $0006, X
    JSR $&Bank09_RefreshChildPositions
    LDX $01
    JSR $&Bank09_CommitChildChain
    LDA #$0000
    JSR $&Bank09_GetTileBufferSlot
    LDY $01
    LDA $0016, Y
    TAY 
    LDA $03
    JSR $&Bank09_ComputeObjectBounds
    PLB 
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

---------------------------------------------
; `JSR $09:D8A5; RTL` -> `Bank09_SpriteWindowGetLayoutWord` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D8A1 {
    JSR $&Bank09_SpriteWindowGetLayoutWord
    RTL 
}

---------------------------------------------
; WindowLayoutParams helper: returns the 16-bit word at `X+$18` in `X`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; WindowLayoutParams helper; returns word `X+$18` in X. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_SpriteWindowGetLayoutWord {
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
    LDA $0018, X
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D8C6; RTL` -> `Bank09_Class7MoveUp` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D8C2 {
    JSR $&Bank09_Class7MoveUp
    RTL 
}

---------------------------------------------
; Class-7 MoveUp: subtracts the masked argument from `X+$06`, then calls `$D733`/`$D7EC`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-7 MoveUp; adjusts `X+$06`, calls `$D733` (`Bank09_RefreshChildPositions`)/`$D7EC` (`Bank09_CommitChildChain`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class7MoveUp {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $0006, X
    SEC 
    SBC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_RefreshChildPositions
    PLX 
    JSR $&Bank09_CommitChildChain
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D8ED; RTL` -> `Bank09_Class7MoveRight` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D8E9 {
    JSR $&Bank09_Class7MoveRight
    RTL 
}

---------------------------------------------
; Class-7 MoveRight: adds the masked argument to `X+$06`, then calls `$D733`/`$D7EC`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-7 MoveRight; adjusts `X+$06`, calls `$D733` (`Bank09_RefreshChildPositions`)/`$D7EC` (`Bank09_CommitChildChain`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class7MoveRight {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $0006, X
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    JSR $&Bank09_RefreshChildPositions
    PLX 
    JSR $&Bank09_CommitChildChain
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D914; RTL` -> `Bank09_Class7MoveLeft` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D910 {
    JSR $&Bank09_Class7MoveLeft
    RTL 
}

---------------------------------------------
; Class-7 MoveLeft: subtracts the masked argument from `X+$04`, then calls `$D733`/`$D7EC`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-7 MoveLeft; adjusts `X+$04`, calls `$D733` (`Bank09_RefreshChildPositions`)/`$D7EC` (`Bank09_CommitChildChain`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class7MoveLeft {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    SEC 
    SBC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_RefreshChildPositions
    PLX 
    JSR $&Bank09_CommitChildChain
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:D93B; RTL` -> `Bank09_Class7MoveDown` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_D937 {
    JSR $&Bank09_Class7MoveDown
    RTL 
}

---------------------------------------------
; Class-7 MoveDown: adds the masked argument to `X+$04`, then calls `$D733`/`$D7EC`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-7 MoveDown; adjusts `X+$04`, calls `$D733` (`Bank09_RefreshChildPositions`)/`$D7EC` (`Bank09_CommitChildChain`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class7MoveDown {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_RefreshChildPositions
    PLX 
    JSR $&Bank09_CommitChildChain
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D95E {
    JSR $&Bank09_InitSpritePool
    RTL 
}

Bank09_InitSpritePool {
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
    LDX #$0800
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81EE
    LDY #$0800
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX #$0220
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81F0
    LDX $81EE
    LDA #$80
    STA $01

  loc_04D999:
    PHX 
    LDA #$F0
    STA $0001, X
    STZ $0002, X
    STZ $0003, X
    LDA #$80
    SEC 
    SBC $01
    STA $0007, X
    LDA $01
    DEC 
    STA $0008, X
    LDA #$03
    STA $0009, X
    STZ $000A, X
    JSR $&Bank09_UpdateOamShadow
    PLX 
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04D999
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_D9D4 {
    JSR $&Bank09_FreeSpritePoolBuffers
    RTL 
}

Bank09_FreeSpritePoolBuffers {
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
    LDX $81EE
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    LDX $81F0
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_UpdateOamShadow {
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
    TXY 
    LDA $0007, X
    STA $01
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    CLC 
    ADC $81F0
    TAX 
    SEP #$20
    LDA $000A, Y
    BEQ loc_04DA34
    LDA $0003, Y
    BEQ loc_04DA3C
    CMP #$FF
    BNE loc_04DA34
    LDA $0002, Y
    CMP #$F0
    BEQ loc_04DA34
    BCS loc_04DA3C

  loc_04DA34:
    LDA #$F0
    STA $0001, X
    JMP $&code_04DABE

  loc_04DA3C:
    LDA $0009, Y
    AND #$03
    ASL 
    ASL 
    ASL 
    PHA 
    LDA $0006, Y
    AND #$07
    ORA $01, S
    ASL 
    STA $01, S
    LDA $0005, Y
    AND #$01
    ORA $01, S
    STA $01, S
    LDA $0000, Y
    AND #$C0
    ORA $01, S
    STA $0003, X
    LDA $0004, Y
    STA $0002, X
    LDA $0001, Y
    STA $0001, X
    LDA $0002, Y
    STA $0000, X
    LDA $0000, Y
    AND #$02
    STA $01, S
    LDA $0003, Y
    AND #$01
    ORA $01, S
    STA $01, S
    LDA $01
    AND #$03
    INC 
    STA $02
    LDA #$03
    STA $03
    PLA 

  loc_04DA90:
    DEC $02
    BEQ loc_04DA9C
    ASL 
    ASL 
    ASL $03
    ASL $03
    BRA loc_04DA90

  loc_04DA9C:
    PHA 
    LDA $03
    EOR #$FF
    STA $03
    LDA $01
    LSR 
    LSR 
    REP #$20
    AND #$001F
    CLC 
    ADC $81F0
    TAX 
    SEP #$20
    LDA $0200, X
    AND $03
    ORA $01, S
    STA $0200, X
    PLA 
}

code_04DABE {
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_FindFreeSpriteRecord {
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
    LDX $81EE
    BEQ loc_04DB26
    STA $01
    CLC 
    REP #$20
    TXA 
    ADC #$0800
    TAX 
    SEP #$20
    LDY #$0080

  loc_04DAE6:
    SEC 
    REP #$20
    TXA 
    SBC #$0010
    TAX 
    SEP #$20
    LDA $000A, X
    BNE loc_04DAFC
    LDA $0009, X
    CMP $01
    BEQ loc_04DB26

  loc_04DAFC:
    DEY 
    BNE loc_04DAE6
    LDA #$01
    STA $81F2
    CLC 
    REP #$20
    TXA 
    ADC #$0800
    TAX 
    SEP #$20
    LDY #$0080

  loc_04DB11:
    SEC 
    REP #$20
    TXA 
    SBC #$0010
    TAX 
    SEP #$20
    LDA $000A, X
    BEQ loc_04DB26
    DEY 
    BNE loc_04DB11
    LDX #$0000

  loc_04DB26:
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:DB30; RTL` -> `Bank09_AllocSpriteRecord` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_DB2C {
    JSR $&Bank09_AllocSpriteRecord
    RTL 
}

---------------------------------------------
; Allocates a 16-byte sprite record from the `$7F:81EE` pool with type `A` through `$DAC6` and marks `+$0A` active. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Allocates a sprite record from the `$7F:81EE` pool with type `A` and marks `+$0A` active. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_AllocSpriteRecord {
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
    JSR $&Bank09_FindFreeSpriteRecord
    CPX #$0000
    BEQ loc_04DB50
    LDA #$01
    STA $000A, X

  loc_04DB50:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DB54 {
    JSR $&Bank09_ResetSpriteRecord
    RTL 
}

Bank09_ResetSpriteRecord {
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
    LDA #$F0
    STA $0001, X
    STZ $0002, X
    STZ $0003, X
    LDA $0007, X
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    CLC 
    ADC $81F0
    TAX 
    SEP #$20
    LDA #$F0
    STA $0001, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DB90 {
    JSR $&Bank09_FreeSpriteRecord
    RTL 
}

Bank09_FreeSpriteRecord {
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
    LDA #$F0
    STA $0001, X
    STZ $0002, X
    STZ $0003, X
    STZ $000A, X
    LDA $0007, X
    REP #$20
    AND #$00FF
    ASL 
    ASL 
    CLC 
    ADC $81F0
    TAX 
    SEP #$20
    LDA #$F0
    STA $0001, X
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:DBD3; RTL` -> `Bank09_CommitSpriteRecord` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_DBCF {
    JSR $&Bank09_CommitSpriteRecord
    RTL 
}

---------------------------------------------
; Commits the sprite record at `X` to the `$7F:81F0` OAM shadow table through `$D9FD`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Commits the sprite record at `X` to the `$7F:81F0` OAM shadow table through `$D9FD` (`Bank09_UpdateOamShadow`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_CommitSpriteRecord {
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
    JSR $&Bank09_UpdateOamShadow
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:DBF1; RTL` -> `Bank09_SetSpriteAttr` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_DBED {
    JSR $&Bank09_SetSpriteAttr
    RTL 
}

---------------------------------------------
; Sets record `+$09` to `A` when it differs and sets the `$7F:81F2` dirty flag. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))

Bank09_SetSpriteAttr {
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
    CMP $0009, X
    BEQ loc_04DC11
    STA $0009, X
    LDA #$01
    STA $81F2

  loc_04DC11:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DC15 {
    JSR $&Bank09_UploadOamShadow
    RTL 
}

Bank09_UploadOamShadow {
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
    LDX $81F0
    BEQ loc_04DC6D
    LDA $8020
    BIT #$02
    BNE loc_04DC52
    CLC 
    REP #$20
    TXA 
    ADC #$0140
    TAX 
    SEP #$20
    PEA $00E0
    LDA #$7F
    PHA 
    PHX 
    LDA #$00
    PHA 
    LDY #$1B40
    PHY 
    BRA loc_04DC60

  loc_04DC52:
    PEA $0220
    LDA #$7F
    PHA 
    PHX 
    LDA #$00
    PHA 
    LDY #$1A00
    PHY 

  loc_04DC60:
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20

  loc_04DC6D:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DC71 {
    JSR $&Bank09_RefreshAllSpriteRecords
    RTL 
}

Bank09_RefreshAllSpriteRecords {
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
    LDA #$80
    STA $01
    LDX $81EE

  loc_04DC8F:
    LDA $000A, X
    BNE loc_04DCA7
    LDA #$F0
    STA $0001, X
    STZ $0002, X
    STZ $0003, X
    STZ $0000, X
    LDA #$03
    STA $0009, X

  loc_04DCA7:
    INC $000A, X
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04DC8F
    LDA #$01
    STA $81F2
    JSR $&Bank09_RebuildOamShadow
    LDA #$80
    STA $01
    LDX $81EE

  loc_04DCC7:
    DEC $000A, X
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04DCC7
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_CompareRecordField08 {
    PHX 
    LDX $0000, Y
    LDA $0008, X
    PLX 
    LDY $0000, X
    CMP $0008, Y
    RTS 
}

Bank09_Thunk_DCEE {
    JSR $&Bank09_RebuildOamShadow
    RTL 
}

Bank09_RebuildOamShadow {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    INC $8028
    LDA $81F2
    BEQ loc_04DD8F
    STZ $81F2
    LDX #$0400
    JSL $@display_object_spawn.Bank02_Thunk_8182
    CPX #$0000
    BEQ loc_04DD8F
    STX $03
    LDY #$0400
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDA #$80
    STA $01
    LDX $81EE

  loc_04DD32:
    LDA $0009, X
    XBA 
    LDA $0008, X
    ASL 
    REP #$20
    CLC 
    ADC $03
    TAY 
    TXA 
    STA $0000, Y
    CLC 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04DD32
    REP #$20
    LDA #$0400
    CLC 
    ADC $03
    TAX 
    SEP #$20
    LDA #$80
    STA $01
    LDA #$00

  loc_04DD60:
    DEX 
    DEX 
    LDY $0000, X
    BEQ loc_04DD60
    STA $0007, Y
    INC 
    DEC $01
    BNE loc_04DD60
    LDX $03
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    LDX $81EE
    LDA #$80
    STA $01

  loc_04DD7C:
    PHX 
    JSR $&Bank09_UpdateOamShadow
    PLX 
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20
    DEC $01
    BNE loc_04DD7C

  loc_04DD8F:
    DEC $8028
    PLB 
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

Bank09_Thunk_DDA1 {
    JSR $&Bank09_InitSpriteOrderTable
    RTL 
}

Bank09_InitSpriteOrderTable {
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
    LDX #$0400
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81F4
    LDY #$0400
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX $81F4
    LDY #$0010

  loc_04DDD4:
    LDA #$8000
    STA $0000, X
    CLC 
    TXA 
    ADC #$0020
    TAX 
    DEY 
    BNE loc_04DDD4
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DDE7 {
    JSR $&Bank09_FreeSpriteOrderTable
    RTL 
}

Bank09_FreeSpriteOrderTable {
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
    LDX $81F4
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DE09 {
    JSR $&Bank09_AllocDisplaySlot
    RTL 
}

Bank09_AllocDisplaySlot {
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
    LDX $81F4
    CMP #$01
    BEQ loc_04DE5C
    CMP #$03
    BEQ loc_04DE4D
    CMP #$08
    BEQ loc_04DE3E
    CLC 
    REP #$20
    TXA 
    ADC #$01C0
    TAX 
    SEP #$20
    LDY #$0002
    BRA loc_04DE69

  loc_04DE3E:
    CLC 
    REP #$20
    TXA 
    ADC #$0100
    TAX 
    SEP #$20
    LDY #$0006
    BRA loc_04DE69

  loc_04DE4D:
    CLC 
    REP #$20
    TXA 
    ADC #$0060
    TAX 
    SEP #$20
    LDY #$0005
    BRA loc_04DE69

  loc_04DE5C:
    CLC 
    REP #$20
    TXA 
    ADC #$0020
    TAX 
    SEP #$20
    LDY #$0002

  loc_04DE69:
    REP #$20

  loc_04DE6B:
    LDA #$8000
    BIT $0000, X
    BNE loc_04DE81
    CLC 
    TXA 
    ADC #$0020
    TAX 
    DEY 
    BNE loc_04DE6B
    LDX #$0000
    BRA loc_04DE84

  loc_04DE81:
    STZ $0000, X

  loc_04DE84:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DE88 {
    JSR $&Bank09_MarkSlotUsed
    RTL 
}

Bank09_MarkSlotUsed {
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
    LDA #$8000
    STA $0000, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DEAB {
    JSR $&Bank09_QueueSlotUpload
    RTL 
}

Bank09_QueueSlotUpload {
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
    STX $01
    STZ $0000, X
    LDA #$0004
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    LDA #$0020
    STA $0005, X
    LDA $01
    STA $0002, X
    LDA $01
    SEC 
    SBC $81F4
    LSR 
    SEP #$20
    PHA 
    STA $000C, X
    LDA #$7F
    STA $0004, X
    LDA #$00
    STA $0000, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    PLA 
    LSR 
    LSR 
    LSR 
    LSR 
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DF00 {
    JSR $&Bank09_QueueFixedUpload
    RTL 
}

Bank09_QueueFixedUpload {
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
    LDA #$0004
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    LDA #$0020
    STA $0005, X
    LDA #$&bank15_palette_b160
    STA $0002, X
    SEP #$20
    LDA #$F0
    STA $000C, X
    LDA #$^bank15_palette_b160
    STA $0004, X
    LDA #$00
    STA $0000, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_04DF43 [
  #00   ;00
  #00   ;01
  #FF   ;02
  #7F   ;03
  #00   ;04
  #00   ;05
  #00   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #00   ;0A
  #00   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
  #00   ;10
  #00   ;11
  #00   ;12
  #00   ;13
  #00   ;14
  #00   ;15
  #00   ;16
  #00   ;17
  #00   ;18
  #00   ;19
  #00   ;1A
  #00   ;1B
  #00   ;1C
  #00   ;1D
  #00   ;1E
  #00   ;1F
]
---------------------------------------------

; `JSR $09:DF67; RTL` -> `Bank09_WaitTimerAlloc` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_DF63 {
    JSR $&Bank09_WaitTimerAlloc
    RTL 
}

---------------------------------------------
; Wait timing object: allocates a 4-byte record through `$D05A`, fills `+$05`, `+$02`, `+$0C`, `+$04`, `+$00`, then calls `$D0BC`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Wait timing object allocator; fills a 4-byte record and calls `$D0BC` (`Bank09_CommitTransferEntry`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_WaitTimerAlloc {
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
    LDA #$04
    JSR $&tilemap_transfer.Bank09_AllocTransferEntry
    REP #$20
    LDA #$0020
    STA $0005, X
    LDA #$&binary_04DF43
    STA $0002, X
    LDA $01
    SEC 
    SBC $81F4
    LSR 
    SEP #$20
    PHA 
    STA $000C, X
    LDA #$^binary_04DF43
    STA $0004, X
    LDA #$00
    STA $0000, X
    JSR $&tilemap_transfer.Bank09_CommitTransferEntry
    PLA 
    LSR 
    LSR 
    LSR 
    LSR 
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:DFB9; RTL` -> `Bank09_TileRowShiftBuffer` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_DFB5 {
    JSR $&Bank09_TileRowShiftBuffer
    RTL 
}

---------------------------------------------
; Existing tile-row helper: shifts 30 bytes left through handle+`$02` and requeues. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Existing tile-row shift helper; 30-byte shift via `$02:C7E8`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_TileRowShiftBuffer {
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
    STX $01
    TXY 
    CLC 
    TXA 
    ADC #$0002
    TAX 
    LDA #$001E
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    LDX $01
    LDA $0000, X
    STA $001E, X
    STZ $0000, X
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_DFF2 {
    JSR $&Bank09_ComputeSlotIndex
    RTL 
}

Bank09_ComputeSlotIndex {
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
    SEC 
    SBC $81F4
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    AND #$0007
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:E020; RTL` -> `Bank09_TileRowSaveBackup` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E01C {
    JSR $&Bank09_TileRowSaveBackup
    RTL 
}

---------------------------------------------
; Existing tile-row helper: saves 32 bytes to handle+`$200`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Existing tile-row save helper; 32 bytes to handle+`$200`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_TileRowSaveBackup {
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
    CLC 
    ADC #$0200
    TAY 
    LDA #$0020
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:E04A; RTL` -> `Bank09_TileRowRestoreBackup` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E046 {
    JSR $&Bank09_TileRowRestoreBackup
    RTL 
}

---------------------------------------------
; Existing tile-row helper: restores 32 bytes from handle+`$200`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Existing tile-row restore helper; 32 bytes from handle+`$200`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_TileRowRestoreBackup {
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
    CLC 
    ADC #$0200
    TXY 
    TAX 
    LDA #$0020
    JSL $@display_object_engine.Bank02_Thunk_C7E8
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E071 {
    JSR $&Bank09_InitDisplayObjectPool
    RTL 
}

Bank09_InitDisplayObjectPool {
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
    LDX #$01E0
    JSL $@display_object_spawn.Bank02_Thunk_8182
    STX $81F6
    LDY #$01E0
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E0A2 {
    JSR $&Bank09_FreeDisplayObjectPool
    RTL 
}

Bank09_FreeDisplayObjectPool {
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
    LDX $81F6
    JSL $@display_object_spawn.Bank02_Thunk_81AE
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_AllocDisplayObject {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    LDX $81F6
    LDY #$0006

  loc_04E0D8:
    LDA $0000, X
    BEQ loc_04E0EB
    CLC 
    TXA 
    ADC #$0050
    TAX 
    DEY 
    BNE loc_04E0D8
    LDX #$0000
    BRA loc_04E11D

  loc_04E0EB:
    LDA #$0008
    STA $01
    CLC 
    TXA 
    ADC #$0010
    TAX 

  loc_04E0F6:
    DEX 
    DEX 
    STX $03
    LDA #$0003
    JSR $&Bank09_AllocSpriteRecord
    TXA 
    LDX $03
    STA $0020, X
    DEC $01
    BNE loc_04E0F6
    SEP #$20
    LDA #$18
    STA $0009, X
    LDA #$10
    STA $0008, X
    LDA #$02
    STA $0000, X
    REP #$20

  loc_04E11D:
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_GetChildSpriteRecord {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    DEC 
    ASL 
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    PLX 
    TAX 
    LDY $0020, X
    TYX 
    PLP 
    PLD 
    RTS 
}

Bank09_ComputePaletteAddress {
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
    BIT #$80
    BNE loc_04E177
    XBA 
    AND #$0F
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$0A
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$FD00
    TAX 
    SEP #$20
    BRA loc_04E1BC

  loc_04E177:
    AND #$0F
    XBA 
    AND #$0F
    PHA 
    XBA 
    PHP 
    SEI 
    XBA 
    LDA #$10
    XBA 
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    SEP #$20
    PLP 
    CLC 
    ADC $01, S
    REP #$20
    AND #$00FF
    TAX 
    LDA $@data_09FDA0, X
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$0A
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$FE20
    TAX 
    SEP #$20
    PLA 

  loc_04E1BC:
    PLP 
    PLD 
    RTS 
}

Bank09_QueuePaletteUpload {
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
    PEA $0020
    XBA 
    PHA 
    PHX 
    XBA 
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
    CLC 
    ADC $01, S
    STA $01, S
    SEP #$20
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    PLP 
    PLD 
    RTS 
}

Bank09_ComputePaletteSlot {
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
    BIT #$80
    BNE loc_04E24B
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA #$08
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$0080
    XBA 
    PHA 
    SEP #$20
    XBA 
    LDA #$13
    XBA 
    PLA 
    BEQ loc_04E246
    XBA 
    LDA #$14
    XBA 
    LDA $01, S
    CLC 
    ADC #$80
    STA $01, S
    LDA #$00

  loc_04E246:
    PHA 
    PLX 
    XBA 
    BRA loc_04E250

  loc_04E24B:
    LDX #$E900
    LDA #$11

  loc_04E250:
    PLP 
    PLD 
    RTS 
}

Bank09_BuildDisplayObject {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$000E
    TCD 
    TCS 
    LDA $0F, S
    SEP #$20
    AND #$0F
    STA $01
    STX $0A
    XBA 
    STA $10
    JSR $&Bank09_ComputePaletteSlot
    STA $0E
    STX $02
    LDX #$0100
    JSL $@display_object_spawn.Bank02_Thunk_8182
    REP #$20
    TXA 
    LDX $0A
    STA $000E, X
    STA $08
    STX $0C
    SEP #$20
    STZ $0000, X
    LDA $01
    XBA 
    LDA $10
    XBA 
    JSR $&Bank09_ComputePaletteAddress
    STX $06
    LDA #$03
    STA $05
    STZ $0F

  loc_04E29C:
    LDA #$03
    STA $04

  loc_04E2A0:
    LDX $0C
    STZ $0001, X
    LDX $06
    LDA $090000, X
    BEQ loc_04E2CD
    LDX $02
    LDY $08
    XBA 
    LDA $0E
    XBA 
    JSR $&Bank09_QueuePaletteUpload
    REP #$20
    LDA $08
    CLC 
    ADC #$0020
    STA $08
    SEP #$20
    INC $0F
    LDX $0C
    LDA $0F
    STA $0001, X

  loc_04E2CD:
    REP #$20
    INC $06
    INC $0C
    SEP #$20
    DEC $04
    BNE loc_04E2A0
    DEC $05
    BNE loc_04E29C
    LDY $0A
    LDX $06
    LDA $090000, X
    PHA 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $000A, Y
    PLA 
    AND #$0F
    STA $000B, Y
    LDA #$80
    LDX #$0008
    JSR $&tilemap_transfer.Bank09_ResolveTilemapAddress
    STX $02
    LDX $0A
    LDY $000E, X
    LDX $02
    LDA #$7F
    XBA 
    LDA #$08
    XBA 
    JSR $&tilemap_transfer.Bank09_UpdateTilemapRegion
    LDX $02
    REP #$20
    TXA 
    LDY $0A
    STA $000C, Y
    STA $0F, S
    TSC 
    CLC 
    ADC #$000E
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_BuildDisplayObjectPair {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    STX $02
    STA $04
    LDA $0014, X
    STA $01
    CLC 
    REP #$20
    TXA 
    ADC #$0030
    TAX 
    SEP #$20
    LDA $04
    LSR 
    LSR 
    LSR 
    LSR 
    XBA 
    LDA $01
    XBA 
    JSR $&Bank09_BuildDisplayObject
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    LDA $04
    AND #$0F
    XBA 
    LDA $01
    XBA 
    JSR $&Bank09_BuildDisplayObject
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:E377; RTL` -> `Bank09_UploadDescriptorToVram` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E373 {
    JSR $&Bank09_UploadDescriptorToVram
    RTL 
}

---------------------------------------------
; Computes VRAM `$AC40 + index*$20`, queues a 32-byte `$7F` DMA transfer through `$EED4`, then enqueues a wait record through `$DEAF`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Uploads a 32-byte descriptor to VRAM `$AC40 + index*$20` through `$EED4` (`Bank09_TransferToVram`) and enqueues a wait record through `$DEAF` (`Bank09_QueueSlotUpload`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_UploadDescriptorToVram {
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
    BIT #$80
    BEQ loc_04E393
    AND #$7F
    CLC 
    ADC #$18

  loc_04E393:
    STA $01
    REP #$20
    STX $02
    TXY 
    LDA $01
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
    ADC #$AC40
    TAX 
    SEP #$20
    PEA $0020
    LDA #$15
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $02
    JSR $&Bank09_QueueSlotUpload
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_QueueDescriptorUpload {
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
    STA $01
    LDA #$08
    JSR $&Bank09_AllocDisplaySlot
    CPX #$0000
    BEQ loc_04E3FE
    STX $02
    LDA $01
    JSR $&Bank09_UploadDescriptorToVram
    LDX $02

  loc_04E3FE:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E406 {
    JSR $&Bank09_CreateDisplayObject
    RTL 
}

Bank09_CreateDisplayObject {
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
    XBA 
    STA $01
    LDA #$00
    XBA 
    TAX 
    LDA $@display_objects.display_object_aux_views, X
    STA $04
    LDA $@display_objects.display_object_descriptor_table, X
    STA $05
    JSR $&Bank09_AllocDisplayObject
    REP #$20
    CPX #$0000
    BEQ loc_04E46F
    STX $02
    SEP #$20
    LDA $05
    JSR $&Bank09_QueueDescriptorUpload
    REP #$20
    CPX #$0000
    BEQ loc_04E46F
    TXA 
    LDX $02
    STA $0012, X
    SEP #$20
    LDA #$FF
    STA $001E, X
    LDA $04
    STA $0014, X
    LDA $05
    STA $0015, X
    XBA 
    LDA $01
    JSR $&Bank09_BuildDisplayObjectPair
    LDX $02
    REP #$20

  loc_04E46F:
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

---------------------------------------------
; `JSR $09:E480; RTL` -> `Bank09_Class2Enter` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E47C {
    JSR $&Bank09_Class2Enter
    RTL 
}

---------------------------------------------
; Class-2 toggle/enter body: updates the record at X through `$E3DD` (`Bank09_QueueDescriptorUpload`), `$E323` (`Bank09_BuildDisplayObjectPair`), `$E9C2` (`Bank09_PaletteA`), `$DB30` (`Bank09_AllocSpriteRecord`), `$DFF6` (`Bank09_ComputeSlotIndex`), `$E6A8` (`Bank09_SetChildField`), `$CFC5` (`Bank09_TileIndexToOffset`) and `$E6CE` (`Bank09_SetChildFieldB`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 toggle/enter body. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2Enter {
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
    XBA 
    LDA $0015, X
    XBA 
    LDA $0017, Y
    CMP #$0F
    BNE loc_04E4AB
    XBA 
    LDA #$28
    XBA 

  loc_04E4AB:
    XBA 
    JSR $&Bank09_QueueDescriptorUpload
    CPX #$0000
    BEQ loc_04E531
    REP #$20
    TXA 
    LDX $02
    STA $0012, X
    LDA $01
    JSR $&Bank09_BuildDisplayObjectPair
    LDX $02
    LDA $0017, X
    AND #$00FF
    ASL 
    TAX 
    SEP #$20
    LDA $@binary_04EA3C, X
    LDX $02
    JSR $&Bank09_PaletteA
    LDX $02
    LDA $0001, X
    AND #$F7
    STA $0001, X
    LDA #$08
    STA $04
    PHX 
    CLC 
    REP #$20
    TXA 
    ADC #$0010
    TAX 
    SEP #$20

  loc_04E4EF:
    DEX 
    DEX 
    STX $02
    LDA #$03
    JSR $&Bank09_AllocSpriteRecord
    STZ $0000, X
    REP #$20
    TXA 
    LDX $02
    STA $0020, X
    SEP #$20
    DEC $04
    BNE loc_04E4EF
    PLY 
    STY $02
    LDX $0012, Y
    JSR $&Bank09_ComputeSlotIndex
    LDX $02
    JSR $&Bank09_SetChildField
    LDY $02
    LDX $003C, Y
    LDA $0001, Y
    AND #$10
    BEQ loc_04E526
    LDX $004C, Y

  loc_04E526:
    JSR $&tilemap_transfer.Bank09_TileIndexToOffset
    TXY 
    LDX $02
    LDA #$00
    JSR $&Bank09_SetChildFieldB

  loc_04E531:
    PLB 
    REP #$20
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

Bank09_ResetChildSprites {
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
    STZ $0030, X
    STZ $0040, X
    LDA #$08
    STA $01
    TXY 

  loc_04E557:
    STY $02
    LDX $0020, Y
    BEQ loc_04E563
    JSR $&Bank09_ResetSpriteRecord
    LDY $02

  loc_04E563:
    INY 
    INY 
    DEC $01
    BNE loc_04E557
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_RenderChildSprites {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0011
    TCD 
    TCS 
    LDA $12, S
    SEP #$20
    STA $01
    STX $0E
    XBA 
    LDA $003A, X
    XBA 
    AND #$10
    BEQ loc_04E593
    XBA 
    LDA $004A, X
    XBA 

  loc_04E593:
    XBA 
    LSR 
    LSR 
    LSR 
    INC 
    STA $12
    STZ $13
    TXY 
    LDA $01
    AND #$10
    REP #$20
    BEQ loc_04E5AB
    CLC 
    TYA 
    ADC #$0010
    TAY 

  loc_04E5AB:
    CLC 
    TYA 
    ADC #$0030
    TAY 
    SEP #$20
    LDA #$10
    STA $0000, Y
    REP #$20
    LDA $000B, Y
    AND #$00FF
    CLC 
    ADC $0006, X
    SEC 
    SBC #$0008
    STA $08
    LDA $000A, Y
    AND #$00FF
    CLC 
    ADC $0004, X
    SEC 
    SBC #$0008
    STA $0A
    LDA #$0003
    STA $04

  loc_04E5DF:
    LDA #$0003
    SEC 
    SBC $04
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $08
    STA $06
    LDA #$0003
    STA $02
    LDA $01
    AND #$0020
    BEQ loc_04E5FE
    LDA #$00F0
    STA $06

  loc_04E5FE:
    STY $0C
    LDA $0001, Y
    AND #$00FF
    BEQ loc_04E63E
    JSR $&Bank09_GetChildSpriteRecord
    LDA $01
    AND #$0040
    BNE loc_04E61D
    STZ $0000, X
    LDA #$0003
    SEC 
    SBC $02
    BRA loc_04E628

  loc_04E61D:
    LDA #$0040
    STA $0000, X
    LDA $02
    SEC 
    SBC $12

  loc_04E628:
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $0A
    STA $0002, X
    SEP #$20
    LDA $06
    STA $0001, X
    REP #$20
    LDX $0E
    LDY $0C

  loc_04E63E:
    INY 
    DEC $02
    BNE loc_04E5FE
    DEC $04
    BNE loc_04E5DF
    STA $12, S
    TSC 
    CLC 
    ADC #$0011
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_CommitChildSprites {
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
    STA $01
    TXY 

  loc_04E664:
    LDX $0020, Y
    BEQ loc_04E66E
    PHY 
    JSR $&Bank09_CommitSpriteRecord
    PLY 

  loc_04E66E:
    INY 
    INY 
    DEC $01
    BNE loc_04E664
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_SetChildSpriteAttr {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STA $02
    STA $0016, X
    LDA #$08
    STA $01
    TXY 

  loc_04E68F:
    LDX $0020, Y
    BEQ loc_04E69B
    PHY 
    LDA $02
    JSR $&Bank09_SetSpriteAttr
    PLY 

  loc_04E69B:
    INY 
    INY 
    DEC $01
    BNE loc_04E68F
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_SetChildField {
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
    PHA 
    LDA #$08
    STA $01
    PLA 

  loc_04E6BA:
    LDY $0020, X
    BEQ loc_04E6C2
    STA $0006, Y

  loc_04E6C2:
    INX 
    INX 
    DEC $01
    BNE loc_04E6BA
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_SetChildFieldB {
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
    STX $06
    STY $04
    TXY 
    AND #$0010
    BEQ loc_04E6EC
    CLC 
    TYA 
    ADC #$0010
    TAY 

  loc_04E6EC:
    CLC 
    TYA 
    ADC #$0030
    TAY 
    SEP #$20
    LDA #$10
    STA $0000, Y
    LDA #$09
    STA $01

  loc_04E6FD:
    STY $02
    LDA $0001, Y
    BEQ loc_04E717
    JSR $&Bank09_GetChildSpriteRecord
    REP #$20
    LDA $04
    STA $0004, X
    INC 
    STA $04
    SEP #$20
    LDX $06
    LDY $02

  loc_04E717:
    INY 
    DEC $01
    BNE loc_04E6FD
    REP #$20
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

Bank09_Thunk_E72A {
    JSR $&Bank09_RebuildDisplayObjectPair
    RTL 
}

Bank09_RebuildDisplayObjectPair {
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
    STA $04
    XBA 
    STA $05
    XBA 
    LDA $0014, X
    STA $01
    STX $02
    CMP #$10
    BCS loc_04E776
    LDY $003C, X
    BEQ loc_04E75F
    TYX 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock

  loc_04E75F:
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0030
    TAX 
    SEP #$20
    LDA $04
    XBA 
    LDA $01
    XBA 
    JSR $&Bank09_BuildDisplayObject
    LDX $02

  loc_04E776:
    LDA $05
    CMP #$10
    BCS loc_04E79A
    LDY $004C, X
    BEQ loc_04E785
    TYX 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock

  loc_04E785:
    LDX $02
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    LDA $05
    XBA 
    LDA $01
    XBA 
    JSR $&Bank09_BuildDisplayObject

  loc_04E79A:
    PLB 
    REP #$20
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

Bank09_Thunk_E7A9 {
    JSR $&Bank09_UpdateDisplayObject
    RTL 
}

Bank09_UpdateDisplayObject {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STX $02
    JSL $@display_object_engine.Bank02_Thunk_C455
    INC $8028
    STA $01
    JSR $&Bank09_ResetChildSprites
    LDY $02
    LDX $0012, Y
    JSR $&Bank09_ComputeSlotIndex
    LDX $02
    JSR $&Bank09_SetChildField
    LDY $02
    LDX $003C, Y
    LDA $01
    AND #$10
    BEQ loc_04E7ED
    LDX $004C, Y

  loc_04E7ED:
    JSR $&tilemap_transfer.Bank09_TileIndexToOffset
    TXY 
    LDX $02
    LDA $01
    JSR $&Bank09_SetChildFieldB
    LDX $02
    LDA $01
    JSR $&Bank09_RenderChildSprites
    LDX $02
    LDA #$03
    JSR $&Bank09_SetChildSpriteAttr
    LDX $02
    JSR $&Bank09_CommitChildSprites
    DEC $8028
    PLB 
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E818 {
    JSR $&Bank09_RenderDisplayObject
    RTL 
}

Bank09_RenderDisplayObject {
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
    PHX 
    LDA $0001, X
    JSR $&Bank09_RenderChildSprites
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E83E {
    JSR $&Bank09_SetDisplayObjectAttr
    RTL 
}

Bank09_SetDisplayObjectAttr {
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
    LDA #$01
    PHX 
    JSR $&Bank09_SetChildSpriteAttr
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E863 {
    JSR $&Bank09_FreeDisplayObject
    RTL 
}

Bank09_FreeDisplayObject {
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
    STX $02
    TXY 
    LDX $0012, Y
    JSR $&Bank09_MarkSlotUsed
    LDY $02
    LDX $003C, Y
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDY $02
    LDX $004C, Y
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDA #$08
    STA $01
    LDY $02
    PHY 

  loc_04E89A:
    LDX $0020, Y
    BEQ loc_04E8A4
    JSR $&Bank09_FreeSpriteRecord
    LDY $02

  loc_04E8A4:
    INY 
    INY 
    STY $02
    DEC $01
    BNE loc_04E89A
    PLX 
    LDA #$00
    STA $0000, X
    LDY #$0050
    LDA #$00
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E8C4 {
    JSR $&Bank09_DestroyDisplayObject
    RTL 
}

Bank09_DestroyDisplayObject {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $03
    TXY 
    LDX $0012, Y
    JSR $&Bank09_MarkSlotUsed
    LDX $03
    STZ $0012, X
    LDY $003C, X
    TYX 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDX $03
    STZ $003C, X
    LDY $004C, X
    TYX 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDX $03
    STZ $004C, X
    PHX 
    LDA #$0008
    STA $01

  loc_04E90D:
    LDY $0020, X
    TYX 
    BEQ loc_04E91B
    JSR $&Bank09_FreeSpriteRecord
    LDX $03
    STZ $0020, X

  loc_04E91B:
    INX 
    INX 
    STX $03
    DEC $01
    BNE loc_04E90D
    PLX 
    LDA $0001, X
    ORA #$0008
    STA $0001, X
    PLB 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_E939 {
    JSR $&Bank09_FindDisplayObject
    RTL 
}

Bank09_FindDisplayObject {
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
    STX $01
    LDY #$0006
    LDX $81F6

  loc_04E959:
    LDA $0010, X
    CMP $01
    BEQ loc_04E96C
    CLC 
    TXA 
    ADC #$0050
    TAX 
    DEY 
    BNE loc_04E959
    LDX #$0000

  loc_04E96C:
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:E97A; RTL` -> `Bank09_PaletteB` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E976 {
    JSR $&Bank09_PaletteB
    RTL 
}

---------------------------------------------
; Palette B body: selects offset `$30`/`$40` from `X+$01` bit 4, calls `$CE92`, `$E253` and `$E7AD`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Palette B body; calls `$CE92` (`Bank09_FreeTilemapBlock`), `$E253` (`Bank09_BuildDisplayObject`), `$E7AD` (`Bank09_UpdateDisplayObject`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_PaletteB {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHA 
    STX $01
    LDA $0001, X
    LDY #$0030
    AND #$10
    BEQ loc_04E995
    LDY #$0040

  loc_04E995:
    CLC 
    REP #$20
    TYA 
    ADC $01
    TAY 
    SEP #$20
    LDX $party_record0_status_flags, Y
    PHY 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDX $01
    LDA $party_record0_state_gate, X
    PLX 
    XBA 
    PLA 
    JSR $&Bank09_BuildDisplayObject
    LDX $01
    LDA #$00
    JSR $&Bank09_UpdateDisplayObject
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:E9C2; RTL` -> `Bank09_PaletteA` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E9BE {
    JSR $&Bank09_PaletteA
    RTL 
}

---------------------------------------------
; Palette A body: selects offset `$40`/`$30` from `X+$01` bit 4, calls `$CE92` and `$E253`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Palette A body; calls `$CE92` (`Bank09_FreeTilemapBlock`), `$E253` (`Bank09_BuildDisplayObject`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_PaletteA {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    STX $01
    PHA 
    LDA $0001, X
    LDY #$0040
    AND #$10
    BEQ loc_04E9DD
    LDY #$0030

  loc_04E9DD:
    CLC 
    REP #$20
    TYA 
    ADC $01
    TAY 
    SEP #$20
    LDX $000C, Y
    PHY 
    JSR $&tilemap_transfer.Bank09_FreeTilemapBlock
    LDX $01
    LDA $0014, X
    PLX 
    XBA 
    PLA 
    JSR $&Bank09_BuildDisplayObject
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EA03; RTL` -> `Bank09_Class2AssignLinkIndex` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_E9FF {
    JSR $&Bank09_Class2AssignLinkIndex
    RTL 
}

---------------------------------------------
; Class-2 C579 body: calls `$F540` and `$02:C6C3`, increments the result unless `$FF`, stores it at `X+$17`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 C579 body; calls `$F540` (`Bank09_GetObjectField0C`) and `$02:C6C3`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2AssignLinkIndex {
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
    STX $02
    CMP #$10
    LDY $0010, X
    TYX 
    JSR $&Bank09_GetObjectField0C
    JSL $@display_object_engine.Bank02_Thunk_C6C3
    INC 
    BEQ loc_04EA2C
    STA $01

  loc_04EA2C:
    LDX $02
    LDA $01
    STA $0017, X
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

binary_04EA3C [
  #00   ;00
  #01   ;01
  #00   ;02
  #01   ;03
  #02   ;04
  #02   ;05
  #02   ;06
  #02   ;07
  #00   ;08
  #01   ;09
  #02   ;0A
  #02   ;0B
  #02   ;0C
  #02   ;0D
  #02   ;0E
  #02   ;0F
  #02   ;10
  #02   ;11
  #00   ;12
  #01   ;13
  #00   ;14
  #01   ;15
  #02   ;16
  #02   ;17
  #00   ;18
  #01   ;19
  #02   ;1A
  #02   ;1B
  #0F   ;1C
  #0F   ;1D
  #02   ;1E
  #02   ;1F
  #0F   ;20
  #0F   ;21
  #07   ;22
  #07   ;23
  #04   ;24
  #04   ;25
]
---------------------------------------------

; `JSR $09:EA66; RTL` -> `Bank09_LinkSpriteFirstPass` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EA62 {
    JSR $&Bank09_LinkSpriteFirstPass
    RTL 
}

---------------------------------------------
; LinkSprite first-pass: calls `$EA03`, looks up `$09:EA3C[(X+$17)*2]`, calls `$E9C2` and `$E377`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; LinkSprite first pass; calls `$EA03` (`Bank09_Class2AssignLinkIndex`), `$E9C2` (`Bank09_PaletteA`), `$E377` (`Bank09_UploadDescriptorToVram`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_LinkSpriteFirstPass {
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
    STX $01
    LDA $0017, X
    JSR $&Bank09_Class2AssignLinkIndex
    AND #$00FF
    ASL 
    TAX 
    SEP #$20
    LDA $@binary_04EA3C, X
    LDX $01
    JSR $&Bank09_PaletteA
    LDY $01
    XBA 
    LDA $0015, Y
    XBA 
    LDA $0017, Y
    CMP #$0F
    BNE loc_04EAA4
    XBA 
    LDA #$28
    XBA 

  loc_04EAA4:
    XBA 
    LDX $0012, Y
    JSR $&Bank09_UploadDescriptorToVram
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EAB7; RTL` -> `Bank09_LinkSpriteSecondPass` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EAB3 {
    JSR $&Bank09_LinkSpriteSecondPass
    RTL 
}

---------------------------------------------
; LinkSprite/ToggleClass2Flag second pass: calls `$E7AD` with `A=$1E`, looks up `$09:EA3C[(X+$17)*2+1]` and calls `$E9C2`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; LinkSprite/ToggleClass2Flag second pass; calls `$E7AD` (`Bank09_UpdateDisplayObject`), `$E9C2` (`Bank09_PaletteA`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_LinkSpriteSecondPass {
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
    STX $01
    LDA #$001E
    JSR $&Bank09_UpdateDisplayObject
    LDX $01
    LDA $0017, X
    AND #$00FF
    ASL 
    INC 
    TAX 
    SEP #$20
    LDA $@binary_04EA3C, X
    LDX $01
    JSR $&Bank09_PaletteA
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EAF1 {
    JSR $&Bank09_DecrementObjectCounter
    RTL 
}

Bank09_DecrementObjectCounter {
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

  loc_04EB03:
    DEC $party_record0_dexterity, X
    DEC $01
    BNE loc_04EB03
    LDY $0010, X
    TYX 
    LDA #$00
    JSR $&Bank09_AdjustObjectField70
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EB19 {
    JSR $&Bank09_IncrementObjectCounter
    RTL 
}

Bank09_IncrementObjectCounter {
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

  loc_04EB2B:
    INC $party_record0_dexterity, X
    DEC $01
    BNE loc_04EB2B
    LDY $0010, X
    TYX 
    LDA #$00
    JSR $&Bank09_AdjustObjectField70
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EB45; RTL` -> `Bank09_Class2MoveUp` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EB41 {
    JSR $&Bank09_Class2MoveUp
    RTL 
}

---------------------------------------------
; Class-2 MoveUp: subtracts the masked argument from `X+$06`, then calls `$E571`/`$E653`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 MoveUp; calls `$E571` (`Bank09_RenderChildSprites`)/`$E653` (`Bank09_CommitChildSprites`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2MoveUp {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $0006, X
    SEC 
    SBC $01, S
    STA $0006, X
    PLA 
    LDA $0001, X
    JSR $&Bank09_RenderChildSprites
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EB6F; RTL` -> `Bank09_Class2MoveRight` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EB6B {
    JSR $&Bank09_Class2MoveRight
    RTL 
}

---------------------------------------------
; Class-2 MoveRight: adds the masked argument to `X+$06`, then calls `$E571`/`$E653`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 MoveRight; calls `$E571` (`Bank09_RenderChildSprites`)/`$E653` (`Bank09_CommitChildSprites`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2MoveRight {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $0006, X
    CLC 
    ADC $01, S
    STA $0006, X
    PLA 
    LDA $0001, X
    JSR $&Bank09_RenderChildSprites
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EB99; RTL` -> `Bank09_Class2MoveLeft` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EB95 {
    JSR $&Bank09_Class2MoveLeft
    RTL 
}

---------------------------------------------
; Class-2 MoveLeft: subtracts the masked argument from `X+$04`, then calls `$E571`/`$E653`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 MoveLeft; calls `$E571` (`Bank09_RenderChildSprites`)/`$E653` (`Bank09_CommitChildSprites`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2MoveLeft {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    SEC 
    SBC $01, S
    STA $party_record0_name_hi, X
    PLA 
    LDA $0001, X
    JSR $&Bank09_RenderChildSprites
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EBC3; RTL` -> `Bank09_Class2MoveDown` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EBBF {
    JSR $&Bank09_Class2MoveDown
    RTL 
}

---------------------------------------------
; Class-2 MoveDown: adds the masked argument to `X+$04`, then calls `$E571`/`$E653`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Class-2 MoveDown; calls `$E571` (`Bank09_RenderChildSprites`)/`$E653` (`Bank09_CommitChildSprites`). (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Class2MoveDown {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHX 
    AND #$00FF
    PHA 
    LDA $party_record0_name_hi, X
    CLC 
    ADC $01, S
    STA $party_record0_name_hi, X
    PLA 
    LDA $0001, X
    JSR $&Bank09_RenderChildSprites
    PLX 
    JSR $&Bank09_CommitChildSprites
    PLP 
    PLD 
    RTS 
}

Bank09_SignExtendByteToX {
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
    BIT #$0080
    BEQ loc_04EBFE
    ORA #$FF80

  loc_04EBFE:
    TAX 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EC02 {
    JSR $&Bank09_AddSignedPositionPair
    RTL 
}

Bank09_AddSignedPositionPair {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STX $01
    PHA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    CLC 
    ADC $party_record0_name_hi, X
    STA $party_record0_name_hi, X
    PLA 
    XBA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    CLC 
    ADC $0006, X
    STA $0006, X
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EC37 {
    JSR $&Bank09_SetPositionPairBytes
    RTL 
}

Bank09_SetPositionPairBytes {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STX $01
    PHA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    AND #$00FF
    STA $party_record0_name_hi, X
    PLA 
    XBA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    AND #$00FF
    STA $0006, X
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EC6A {
    JSR $&Bank09_AddPosXSetPosYBytes
    RTL 
}

Bank09_AddPosXSetPosYBytes {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STX $01
    PHA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    CLC 
    ADC $party_record0_name_hi, X
    STA $party_record0_name_hi, X
    PLA 
    XBA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    AND #$00FF
    STA $0006, X
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EC9E {
    JSR $&Bank09_SetPosXAddPosYBytes
    RTL 
}

Bank09_SetPosXAddPosYBytes {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    STX $01
    PHA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    AND #$00FF
    STA $party_record0_name_hi, X
    PLA 
    JSR $&Bank09_SignExtendByteToX
    TXA 
    LDX $01
    CLC 
    ADC $0006, X
    STA $0006, X
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:ECD5; RTL` -> `Bank09_AnimationTick` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_ECD1 {
    JSR $&Bank09_AnimationTick
    RTL 
}

---------------------------------------------
; AnimationTick: PPU multiply update, calls `$02:C63B`, adjusts `X+$04/$06/$1A/$1C`, then calls `$E571`/`$E653`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; AnimationTick; PPU multiply update and child sync. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_AnimationTick {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0009
    TCD 
    TCS 
    LDA $0A, S
    SEP #$20
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    STA $01
    STX $02
    STY $04
    REP #$20
    LDA $0008, X
    LSR 
    AND #$7F7F
    SEC 
    SBC $04
    EOR #$FFFF
    CLC 
    ADC #$0101
    STA $04
    SEP #$20
    SEC 
    SBC $0004, X
    BCS loc_04ED12
    EOR #$FF
    INC 

  loc_04ED12:
    STA $07
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $07
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    STA $0A
    SEP #$20
    LDA $05
    SEC 
    SBC $0006, X
    BCS loc_04ED39
    EOR #$FF
    INC 

  loc_04ED39:
    STA $09
    REP #$20
    PHP 
    SEI 
    SEP #$20
    XBA 
    LDA $09
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC $0A
    TAX 
    JSL $@display_object_engine.Bank02_Thunk_C63B
    SEP #$20
    STA $0A
    LDA $07
    XBA 
    LDA #$00
    REP #$20
    PHP 
    SEI 
    STA $L_WRDIVL
    SEP #$20
    LDA $0A
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    PLP 
    BIT #$FF00
    BNE loc_04ED98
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
    BRA loc_04ED9E

  loc_04ED98:
    LDA $01
    XBA 
    AND #$FF00

  loc_04ED9E:
    STA $06
    LDA $09
    XBA 
    AND #$FF00
    PHP 
    SEI 
    STA $L_WRDIVL
    SEP #$20
    LDA $0A
    STA $L_WRDIVB
    REP #$20
    PHA 
    PLA 
    PHA 
    PLA 
    LDA $L_RDDIVL
    PLP 
    BIT #$FF00
    BNE loc_04EDDA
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
    BRA loc_04EDE0

  loc_04EDDA:
    LDA $01
    XBA 
    AND #$FF00

  loc_04EDE0:
    STA $08
    SEP #$20
    LDX $02
    LDA $0004, X
    CMP $04
    BEQ loc_04EDEF
    BCS loc_04EE02

  loc_04EDEF:
    LDA $001A, X
    CLC 
    ADC $06
    STA $001A, X
    LDA $0004, X
    ADC $07
    STA $0004, X
    BRA loc_04EE13

  loc_04EE02:
    LDA $001A, X
    SEC 
    SBC $06
    STA $001A, X
    LDA $0004, X
    SBC $07
    STA $0004, X

  loc_04EE13:
    LDA $0006, X
    CMP $05
    BEQ loc_04EE1C
    BCS loc_04EE2F

  loc_04EE1C:
    LDA $001C, X
    CLC 
    ADC $08
    STA $001C, X
    LDA $0006, X
    ADC $09
    STA $0006, X
    BRA loc_04EE40

  loc_04EE2F:
    LDA $001C, X
    SEC 
    SBC $08
    STA $001C, X
    LDA $0006, X
    SBC $09
    STA $0006, X

  loc_04EE40:
    LDA #$00
    JSR $&Bank09_RenderChildSprites
    LDX $02
    JSR $&Bank09_CommitChildSprites
    LDA $0A
    SEC 
    SBC $01
    BCS loc_04EE53
    LDA #$00

  loc_04EE53:
    PLB 
    REP #$20
    STA $0A, S
    TSC 
    CLC 
    ADC #$0009
    TCS 
    PLA 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EE66; RTL` -> `Bank09_TwoPhasePaletteOpFirstPass` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EE62 {
    JSR $&Bank09_TwoPhasePaletteOpFirstPass
    RTL 
}

---------------------------------------------
; TwoPhasePaletteOp first pass: copies `X+$14/$15` to `X+$1E/$1F` when `X+$1E` is `$FF`, then swaps via `XBA`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))

Bank09_TwoPhasePaletteOpFirstPass {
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
    XBA 
    LDA $001E, X
    CMP #$FF
    BNE loc_04EE8D
    LDA $0014, X
    STA $001E, X
    LDA $0015, X
    STA $001F, X

  loc_04EE8D:
    LDA $0014, X
    XBA 
    STA $0014, X
    STA $0015, X
    XBA 
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:EEA0; RTL` -> `Bank09_TwoPhasePaletteOpBFirstPass` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_EE9C {
    JSR $&Bank09_TwoPhasePaletteOpBFirstPass
    RTL 
}

---------------------------------------------
; TwoPhasePaletteOpB first pass: copies `X+$1E/$1F` back to `X+$14/$15` when `X+$1E` is not `$FF`, writes `$FF` to `X+$1E/$1F`. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))

Bank09_TwoPhasePaletteOpBFirstPass {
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
    LDA $001E, X
    CMP #$FF
    BEQ loc_04EED0
    LDA $001E, X
    STA $0014, X
    LDA $001F, X
    STA $0015, X
    LDA #$FF
    STA $001E, X
    LDA #$FF
    STA $001F, X

  loc_04EED0:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_TransferToVram {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    SEC 
    SBC #$0002
    TCD 
    TCS 
    LDA $03, S
    SEP #$20
    PHB 
    PHA 
    LDA #$00
    PHA 
    PLB 
    PLA 
    REP #$20
    LDA $10
    CMP #$0000
    BEQ code_04EF42
    DEC 
    STA $10
    SEP #$20
    LDA #$54
    STA $01
    LDA $0C
    STA $02
    LDA $0F
    STA $03
    LDA #$60
    STA $04
    LDY $0A
    LDX $0D
    INC $11
    PHP 
    REP #$20
    LDA #$EF24
    PHA 
    TDC 
    CLC 
    ADC #$0000
    PHA 
    SEP #$20
    LDA #$00
    XBA 
    LDA $10
    SEI 
    RTS 
}
---------------------------------------------

binary_04EF25 [
  #EB   ;00
  #AF   ;01
  #28   ;02
  #80   ;03
  #7F   ;04
  #1A   ;05
  #8F   ;06
  #28   ;07
  #80   ;08
  #7F   ;09
  #28   ;0A
  #AF   ;0B
  #28   ;0C
  #80   ;0D
  #7F   ;0E
  #3A   ;0F
  #8F   ;10
  #28   ;11
  #80   ;12
  #7F   ;13
  #EB   ;14
  #85   ;15
  #10   ;16
  #C6   ;17
  #11   ;18
  #D0   ;19
  #CF   ;1A
  #C2   ;1B
  #20   ;1C
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.22.4 Upper-half opcodes and the bank-9 scroll/tile-row API"; docs/reference/rs1-bank09-display-object-farcalls.md "Endpoint range map (73 entries)"; docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)"; rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD".

code_04EF42 {
    PLB 
    SEP #$20
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EF4E {
    JSR $&Bank09_InitTileBuffer
    RTL 
}

Bank09_InitTileBuffer {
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
    LDA #$0006
    STA $01
    LDX #$6000

  loc_04EF6E:
    LDA #$8000
    STA $000C, X
    CLC 
    TXA 
    ADC #$0100
    TAX 
    DEC $01
    BNE loc_04EF6E
    LDX #$7000
    LDY #$1000
    LDA #$00FF
    JSL $@display_object_engine.Bank02_Thunk_C785
    LDX #$6700
    LDY #$0100
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLB 
    SEP #$20
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_AllocTileBufferSlot {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY #$0010

  loc_04EFAF:
    LDA $000C, X
    AND #$8000
    BNE loc_04EFC5
    CLC 
    TXA 
    ADC #$0100
    TAX 
    DEY 
    BNE loc_04EFAF
    LDX #$0000
    BRA loc_04EFD1

  loc_04EFC5:
    PHX 
    LDY #$0100
    LDA #$0000
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLX 

  loc_04EFD1:
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_EFD4 {
    JSR $&Bank09_SetObjectBounds
    RTL 
}

Bank09_SetObjectBounds {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $01
    STA $03
    LDA #$0302
    STA $07
    LDA #$0000
    STA $05
    LDY $01
    SEP #$20
    LDA $04
    CLC 
    ADC $06
    STA $006D, Y
    CLC 
    ADC $08
    DEC 
    STA $006F, Y
    LDA $03
    CLC 
    ADC $05
    STA $006C, Y
    CLC 
    ADC $07
    DEC 
    STA $006E, Y
    PLB 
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

Bank09_UploadObjectTileRow {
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
    XBA 
    STA $01
    XBA 
    STY $04
    LDA #$00
    REP #$20
    LSR 
    TAX 
    ASL 
    CLC 
    ADC #$6000
    TAY 
    STA $02
    PEA $party_record1_name_lo
    SEP #$20
    LDA #$00
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    LDX $02
    REP #$20
    LDA $04
    JSR $&Bank09_SetObjectBounds
    LDX $02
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

Bank09_LookupObjectTile {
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
    LDY $0000, X
    LDA $0003, X
    PHA 
    REP #$20
    TYX 
    LDA $1E000C, X
    TAY 
    SEP #$20
    PLA 
    XBA 
    LDA $1E000E, X
    AND #$80
    BEQ loc_04F0CA
    PHX 
    TYX 
    PLY 
    LDA $1E0000, X
    XBA 
    AND #$C0
    BEQ loc_04F0BB
    XBA 
    ASL 
    XBA 

  loc_04F0BB:
    LDA #$00
    XBA 
    INC 
    REP #$20
    TYX 
    CLC 
    ADC $1E000C, X
    TAY 
    SEP #$20

  loc_04F0CA:
    TYX 
    PLP 
    PLD 
    RTS 
}

Bank09_UploadObjectTiles {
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
    STA $01
    PHX 
    TYX 
    CLC 
    REP #$20
    TXA 
    ADC #$0053
    TAX 
    SEP #$20
    STX $02
    LDY #$0010
    LDA #$FF
    JSL $@display_object_engine.Bank02_Thunk_C785
    PLX 
    JSR $&Bank09_LookupObjectTile
    LDA $01
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    BEQ loc_04F120
    ASL 
    REP #$20
    AND #$000E
    PHA 
    SEP #$20
    LDA #$1E
    PHA 
    PHX 
    LDA #$7F
    PHA 
    LDY $02
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20

  loc_04F120:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_ComputeObjectTileAddress {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    PHX 
    JSR $&Bank09_LookupObjectTile
    PLY 
    PHX 
    LDX $0000, Y
    LDA $1E000F, X
    PLX 
    AND #$E0
    BEQ loc_04F156
    LSR 
    LSR 
    LSR 
    LSR 
    REP #$20
    AND #$000E
    PHX 
    CLC 
    ADC $01, S
    PLX 
    TAX 
    SEP #$20

  loc_04F156:
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_CopyObjectTileData {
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
    ASL 
    ASL 
    ASL 
    STA $01
    STY $02
    LDA $0002, X
    CMP #$FE
    BCC loc_04F18D
    CLC 
    REP #$20
    TYA 
    ADC #$0026
    TAY 
    SEP #$20
    TYX 
    LDA #$FF
    LDY #$001E
    JSL $@display_object_engine.Bank02_Thunk_C785
    BRA loc_04F1E3

  loc_04F18D:
    JSR $&Bank09_ComputeObjectTileAddress
    LDY $02
    CLC 
    REP #$20
    TYA 
    ADC #$0026
    TAY 
    SEP #$20

  loc_04F19C:
    ASL $01
    BCC loc_04F1C4
    LDA $1E0000, X
    BIT #$80
    BNE loc_04F1B6
    STA $0000, Y
    LDA $1E0001, X
    STA $0014, Y
    INX 
    INX 
    BRA loc_04F1C4

  loc_04F1B6:
    AND #$7F
    STA $0001, Y
    LDA $1E0001, X
    STA $0015, Y
    INX 
    INX 

  loc_04F1C4:
    INY 
    INY 
    LDA $01
    BNE loc_04F19C
    REP #$20
    LDX $02
    CLC 
    TXA 
    ADC #$0026
    TAX 
    LDY $02
    CLC 
    TYA 
    ADC #$0030
    TAY 
    LDA #$0008
    JSL $@display_object_engine.Bank02_Thunk_C7E8

  loc_04F1E3:
    SEP #$20
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

Bank09_ComputeObjectVramAddress {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHY 
    PHA 
    STA $0010, Y
    LDA #$0066
    JSL $@display_object_engine.Bank02_Thunk_CB8C
    PLX 
    PHX 
    AND #$007F
    PHA 
    TXA 
    LSR 
    PHP 
    SEI 
    PHP 
    SEI 
    TXA 
    SEP #$20
    STA $L_M7A
    XBA 
    STA $L_M7A
    LDA $01, S
    STA $L_M7B
    STA $L_M7B
    REP #$20
    LDA $L_MPYL
    PLP 
    LDA $L_MPYM
    PLP 
    LSR 
    PLX 
    PLX 
    PHA 
    TXA 
    SEC 
    SBC $01, S
    PLY 
    PLY 
    STA $000E, Y
    PLP 
    PLD 
    RTS 
}

Bank09_UploadObjectPalette {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHY 
    TXA 
    CLC 
    ADC #$0004
    PHA 
    TAX 
    TYA 
    CLC 
    ADC #$0016
    TAY 
    SEP #$20
    PEA $party_record0_header_08_09
    LDA #$1E
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    PLX 
    REP #$20
    PLA 
    CLC 
    ADC #$001E
    TAY 
    SEP #$20
    PEA $party_record0_header_08_09
    LDA #$1E
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    PLP 
    PLD 
    RTS 
}

Bank09_UploadObjectDescriptor {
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
    LDA #$0A
    REP #$20
    STA $L_WRMPYA
    PHA 
    PLA 
    LDA $L_RDMPYL
    PLP 
    CLC 
    ADC #$E340
    TAX 
    CLC 
    TYA 
    ADC #$0000
    TAY 
    SEP #$20
    PEA $party_record0_character_id
    LDA #$1C
    PHA 
    PHX 
    LDA #$7F
    PHA 
    PHY 
    JSR $&Bank09_TransferToVram
    REP #$20
    TSC 
    CLC 
    ADC #$0008
    TCS 
    SEP #$20
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F2DF {
    JSR $&Bank09_ComputeObjectBounds
    RTL 
}

Bank09_ComputeObjectBounds {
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
    PHB 
    PHA 
    LDA #$7F
    PHA 
    PLB 
    PLA 
    REP #$20
    STX $01
    STA $03
    TYX 
    JSL $@display_object_engine.Bank02_Thunk_E3F6
    STY $07
    STX $05
    LDY $01
    SEP #$20
    LDA $04
    CLC 
    ADC $06
    STA $006D, Y
    CLC 
    ADC $08
    DEC 
    STA $006F, Y
    LDA $03
    CLC 
    ADC $05
    STA $006C, Y
    CLC 
    ADC $07
    DEC 
    STA $006E, Y
    PLB 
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

Bank09_BuildTileObject {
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
    STX $03
    STY $07
    LDY $0000, X
    STY $01
    LDX #$7000
    JSR $&Bank09_AllocTileBufferSlot
    REP #$20
    CPX #$0000
    BEQ loc_04F3B6
    STX $05
    LDY $03
    LDA $07
    JSR $&Bank09_ComputeObjectBounds
    SEP #$20
    LDY $05
    LDX $03
    LDA $0002, X
    STA $000A, Y
    JSR $&Bank09_UploadObjectDescriptor
    LDY $05
    LDX $01
    LDA $1E0002, X
    STA $0066, Y
    LDA $1E0003, X
    STA $000B, Y
    LDA $1E000F, X
    LDX $03
    JSR $&Bank09_UploadObjectTiles
    LDX $01
    LDA $1E000F, X
    LDY $05
    LDX $03
    JSR $&Bank09_CopyObjectTileData
    REP #$20
    LDY $05
    LDX $01
    LDA $1E0000, X
    JSR $&Bank09_ComputeObjectVramAddress
    LDX $01
    LDY $05
    JSR $&Bank09_UploadObjectPalette
    LDX $05

  loc_04F3B6:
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

Bank09_Thunk_F3C2 {
    JSR $&Bank09_CreateObject
    RTL 
}

Bank09_CreateObject {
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
    CMP #$00
    BNE loc_04F3E2
    JSR $&Bank09_UploadObjectTileRow
    BRA loc_04F3E5

  loc_04F3E2:
    JSR $&Bank09_BuildTileObject

  loc_04F3E5:
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F3E9 {
    JSR $&Bank09_ClearObjectFields
    RTL 
}

Bank09_ClearObjectFields {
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
    STZ $000E, X
    STZ $0010, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F40C {
    JSR $&Bank09_GetObjectField0A
    RTL 
}

Bank09_GetObjectField0A {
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
    LDA $000A, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F42A {
    JSR $&Bank09_GetObjectField0E
    RTL 
}

Bank09_GetObjectField0E {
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
    TXY 
    LDX $000E, Y
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F449 {
    JSR $&Bank09_ReadBank10Table
    RTL 
}

Bank09_ReadBank10Table {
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
    AND #$00FF
    TAX 
    SEP #$20
    LDA $001000, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F470 {
    JSR $&Bank09_ReadNodeWord6C
    RTL 
}

Bank09_ReadNodeWord6C {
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
    LDA $006D, X
    XBA 
    LDA $006C, X
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F492 {
    JSR $&Bank09_GetObjectBounds
    RTL 
}

Bank09_GetObjectBounds {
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
    LDA $006F, X
    INC 
    SEC 
    SBC $006D, X
    XBA 
    LDA $006E, X
    INC 
    SEC 
    SBC $006C, X
    TAY 
    LDA $006D, X
    XBA 
    LDA $006C, X
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F4C7 {
    JSR $&Bank09_GetTileBufferSlot
    RTL 
}

Bank09_GetTileBufferSlot {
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
    AND #$00FF
    XBA 
    CLC 
    ADC #$6000
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F4ED {
    JSR $&Bank09_AdjustObjectField70
    RTL 
}

Bank09_AdjustObjectField70 {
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
    CLC 
    ADC $0070, X
    STA $0070, X
    JSL $@bank03_slots_b800.Bank03_Slot_B800
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:F517; RTL` -> `Bank09_SpawnTableLookup` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_F513 {
    JSR $&Bank09_SpawnTableLookup
    RTL 
}

---------------------------------------------
; Spawn helper: indexes the `$7F:6F00` word table with a `$6000`-based X argument and returns the word in X. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Spawn helper; `$7F:6F00` word-table lookup. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_SpawnTableLookup {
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
    SEC 
    SBC #$6000
    XBA 
    ASL 
    TAX 
    LDA $6F00, X
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank09_Thunk_F53C {
    JSR $&Bank09_GetObjectField0C
    RTL 
}

Bank09_GetObjectField0C {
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
    LDA $000C, X
    TAX 
    PLB 
    PLP 
    PLD 
    RTS 
}

---------------------------------------------
; `JSR $09:F561; RTL` -> `Bank09_BattleUnit0GetField0A` (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_Thunk_F55D {
    JSR $&Bank09_BattleUnit0GetField0A
    RTL 
}

---------------------------------------------
; Reads and returns the byte at `$7F:600A` in A. (rs1-baserom rs1-bank09-display-object-farcalls.md, Bank-2 call paths (32))
; Returns byte `$7F:600A` in A. (rs1-baserom rs1-bank09-display-object-farcalls.md, Endpoint range map (73 entries))

Bank09_BattleUnit0GetField0A {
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
    LDA $600A
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_04F57B [
  #EF   ;00
  #0B   ;01
  #FC   ;02
  #F2   ;03
  #77   ;04
  #FF   ;05
  #E3   ;06
  #FF   ;07
  #F7   ;08
  #FF   ;09
  #FF   ;0A
  #E5   ;0B
  #ED   ;0C
  #F7   ;0D
  #CF   ;0E
  #DF   ;0F
  #F9   ;10
  #A7   ;11
  #B7   ;12
  #39   ;13
  #37   ;14
  #FF   ;15
  #77   ;16
  #BF   ;17
  #EF   ;18
  #17   ;19
  #E3   ;1A
  #F1   ;1B
  #EF   ;1C
  #7F   ;1D
  #A7   ;1E
  #FF   ;1F
  #ED   ;20
  #9A   ;21
  #77   ;22
  #7B   ;23
  #1F   ;24
  #FB   ;25
  #FF   ;26
  #DB   ;27
  #FD   ;28
  #F6   ;29
  #BF   ;2A
  #7F   ;2B
  #FF   ;2C
  #FF   ;2D
  #EE   ;2E
  #EE   ;2F
  #EB   ;30
  #5F   ;31
  #3F   ;32
  #75   ;33
  #2C   ;34
  #FF   ;35
  #DF   ;36
  #FB   ;37
  #FD   ;38
  #FF   ;39
  #FD   ;3A
  #FF   ;3B
  #9B   ;3C
  #FC   ;3D
  #FF   ;3E
  #CB   ;3F
  #7C   ;40
  #D3   ;41
  #67   ;42
  #79   ;43
  #F3   ;44
  #DF   ;45
  #FF   ;46
  #BF   ;47
  #FF   ;48
  #BB   ;49
  #DA   ;4A
  #EB   ;4B
  #D7   ;4C
  #FE   ;4D
  #FD   ;4E
  #AF   ;4F
  #7D   ;50
  #D7   ;51
  #F9   ;52
  #AD   ;53
  #1C   ;54
  #7F   ;55
  #FF   ;56
  #BE   ;57
  #DF   ;58
  #FF   ;59
  #5B   ;5A
  #FD   ;5B
  #73   ;5C
  #DF   ;5D
  #5B   ;5E
  #33   ;5F
  #F7   ;60
  #FE   ;61
  #57   ;62
  #37   ;63
  #9B   ;64
  #FF   ;65
  #7F   ;66
  #DF   ;67
  #CF   ;68
  #AF   ;69
  #7C   ;6A
  #FF   ;6B
  #7F   ;6C
  #D6   ;6D
  #E3   ;6E
  #5F   ;6F
  #77   ;70
  #FF   ;71
  #F6   ;72
  #F3   ;73
  #6D   ;74
  #FF   ;75
  #F7   ;76
  #FF   ;77
  #7B   ;78
  #FF   ;79
  #FF   ;7A
  #6E   ;7B
  #F7   ;7C
  #FB   ;7D
  #F7   ;7E
  #DF   ;7F
  #B7   ;80
  #5B   ;81
  #A5   ;82
  #7B   ;83
  #8B   ;84
  #2D   ;85
  #BE   ;86
  #2D   ;87
  #D6   ;88
  #FF   ;89
  #CC   ;8A
  #F9   ;8B
  #7F   ;8C
  #DF   ;8D
  #B2   ;8E
  #FC   ;8F
  #FD   ;90
  #BF   ;91
  #03   ;92
  #CC   ;93
  #0B   ;94
  #9B   ;95
  #FA   ;96
  #EF   ;97
  #4E   ;98
  #7D   ;99
  #41   ;9A
  #CB   ;9B
  #EB   ;9C
  #F6   ;9D
  #EF   ;9E
  #EA   ;9F
  #DE   ;A0
  #9C   ;A1
  #B3   ;A2
  #29   ;A3
  #C7   ;A4
  #DE   ;A5
  #7B   ;A6
  #AF   ;A7
  #DC   ;A8
  #7D   ;A9
  #DF   ;AA
  #32   ;AB
  #CB   ;AC
  #9B   ;AD
  #AF   ;AE
  #43   ;AF
  #97   ;B0
  #3B   ;B1
  #B8   ;B2
  #7C   ;B3
  #E6   ;B4
  #7A   ;B5
  #72   ;B6
  #BB   ;B7
  #FF   ;B8
  #C3   ;B9
  #7A   ;BA
  #7D   ;BB
  #3E   ;BC
  #17   ;BD
  #BB   ;BE
  #59   ;BF
  #FB   ;C0
  #05   ;C1
  #42   ;C2
  #0D   ;C3
  #90   ;C4
  #9E   ;C5
  #3F   ;C6
  #BE   ;C7
  #36   ;C8
  #75   ;C9
  #F6   ;CA
  #DF   ;CB
  #FB   ;CC
  #7F   ;CD
  #DF   ;CE
  #D7   ;CF
  #73   ;D0
  #1E   ;D1
  #9E   ;D2
  #CE   ;D3
  #90   ;D4
  #63   ;D5
  #78   ;D6
  #8B   ;D7
  #BE   ;D8
  #FF   ;D9
  #F8   ;DA
  #FE   ;DB
  #FC   ;DC
  #EB   ;DD
  #EB   ;DE
  #CF   ;DF
  #CD   ;E0
  #F2   ;E1
  #A3   ;E2
  #0D   ;E3
  #09   ;E4
  #A4   ;E5
  #0B   ;E6
  #C5   ;E7
  #4F   ;E8
  #FE   ;E9
  #7E   ;EA
  #EE   ;EB
  #FF   ;EC
  #7F   ;ED
  #2E   ;EE
  #B1   ;EF
  #E8   ;F0
  #BA   ;F1
  #3F   ;F2
  #38   ;F3
  #BE   ;F4
  #AE   ;F5
  #2A   ;F6
  #49   ;F7
  #7E   ;F8
  #DF   ;F9
  #2E   ;FA
  #DC   ;FB
  #F7   ;FC
  #CE   ;FD
  #CC   ;FE
  #71   ;FF
  #42   ;100
  #50   ;101
  #85   ;102
  #F1   ;103
  #04   ;104
  #CF   ;105
  #9E   ;106
  #DE   ;107
  #57   ;108
  #FE   ;109
  #BB   ;10A
  #BB   ;10B
  #EF   ;10C
  #FF   ;10D
  #FF   ;10E
  #D7   ;10F
  #F8   ;110
  #BE   ;111
  #4C   ;112
  #6E   ;113
  #12   ;114
  #37   ;115
  #6F   ;116
  #EE   ;117
  #AF   ;118
  #A6   ;119
  #E5   ;11A
  #4C   ;11B
  #2F   ;11C
  #EF   ;11D
  #F9   ;11E
  #DB   ;11F
  #1D   ;120
  #62   ;121
  #2B   ;122
  #A2   ;123
  #92   ;124
  #5C   ;125
  #CF   ;126
  #F5   ;127
  #FF   ;128
  #EE   ;129
  #EF   ;12A
  #B9   ;12B
  #F7   ;12C
  #BF   ;12D
  #DE   ;12E
  #ED   ;12F
  #7B   ;130
  #BD   ;131
  #7A   ;132
  #32   ;133
  #9B   ;134
  #CB   ;135
  #86   ;136
  #6B   ;137
  #D2   ;138
  #FB   ;139
  #F5   ;13A
  #FC   ;13B
  #B7   ;13C
  #EC   ;13D
  #76   ;13E
  #19   ;13F
  #9E   ;140
  #DF   ;141
  #53   ;142
  #77   ;143
  #82   ;144
  #AC   ;145
  #68   ;146
  #FF   ;147
  #79   ;148
  #D7   ;149
  #FC   ;14A
  #F8   ;14B
  #FA   ;14C
  #F4   ;14D
  #DB   ;14E
  #FB   ;14F
  #EB   ;150
  #FA   ;151
  #A1   ;152
  #91   ;153
  #8A   ;154
  #59   ;155
  #BA   ;156
  #5E   ;157
  #7B   ;158
  #5E   ;159
  #AF   ;15A
  #9F   ;15B
  #7F   ;15C
  #7B   ;15D
  #C7   ;15E
  #CD   ;15F
  #F2   ;160
  #AD   ;161
  #E2   ;162
  #CA   ;163
  #05   ;164
  #5C   ;165
  #25   ;166
  #67   ;167
  #DF   ;168
  #D3   ;169
  #4E   ;16A
  #DD   ;16B
  #DF   ;16C
  #7F   ;16D
  #F5   ;16E
  #F5   ;16F
  #51   ;170
  #76   ;171
  #80   ;172
  #FC   ;173
  #51   ;174
  #AA   ;175
  #AD   ;176
  #DD   ;177
  #D9   ;178
  #DB   ;179
  #F3   ;17A
  #B2   ;17B
  #5E   ;17C
  #2B   ;17D
  #FE   ;17E
  #AA   ;17F
  #22   ;180
  #00   ;181
  #C4   ;182
  #56   ;183
  #05   ;184
  #F7   ;185
  #FE   ;186
  #BD   ;187
  #FF   ;188
  #A7   ;189
  #7F   ;18A
  #BF   ;18B
  #B7   ;18C
  #EE   ;18D
  #CE   ;18E
  #B1   ;18F
  #6F   ;190
  #46   ;191
  #01   ;192
  #B7   ;193
  #E7   ;194
  #FF   ;195
  #FF   ;196
  #3F   ;197
  #FF   ;198
  #5B   ;199
  #F7   ;19A
  #CF   ;19B
  #DB   ;19C
  #FF   ;19D
  #F7   ;19E
  #FF   ;19F
  #55   ;1A0
  #EF   ;1A1
  #EF   ;1A2
  #FF   ;1A3
  #BB   ;1A4
  #DF   ;1A5
  #FF   ;1A6
  #DF   ;1A7
  #7F   ;1A8
  #4F   ;1A9
  #FF   ;1AA
  #6B   ;1AB
  #F3   ;1AC
  #4A   ;1AD
  #DF   ;1AE
  #5A   ;1AF
  #DF   ;1B0
  #BF   ;1B1
  #4B   ;1B2
  #80   ;1B3
  #7D   ;1B4
  #9F   ;1B5
  #FF   ;1B6
  #FF   ;1B7
  #BF   ;1B8
  #B2   ;1B9
  #DF   ;1BA
  #BF   ;1BB
  #FF   ;1BC
  #FB   ;1BD
  #FB   ;1BE
  #7E   ;1BF
  #FB   ;1C0
  #B9   ;1C1
  #7B   ;1C2
  #FE   ;1C3
  #07   ;1C4
  #F9   ;1C5
  #BE   ;1C6
  #FF   ;1C7
  #FF   ;1C8
  #DF   ;1C9
  #AB   ;1CA
  #FB   ;1CB
  #BF   ;1CC
  #FE   ;1CD
  #EF   ;1CE
  #F9   ;1CF
  #F3   ;1D0
  #F9   ;1D1
  #36   ;1D2
  #2C   ;1D3
  #9F   ;1D4
  #FF   ;1D5
  #FF   ;1D6
  #7F   ;1D7
  #F7   ;1D8
  #0E   ;1D9
  #9F   ;1DA
  #7B   ;1DB
  #3F   ;1DC
  #FF   ;1DD
  #FF   ;1DE
  #F6   ;1DF
  #D9   ;1E0
  #FF   ;1E1
  #37   ;1E2
  #69   ;1E3
  #F9   ;1E4
  #F5   ;1E5
  #FF   ;1E6
  #FF   ;1E7
  #FF   ;1E8
  #BF   ;1E9
  #ED   ;1EA
  #DD   ;1EB
  #E7   ;1EC
  #F9   ;1ED
  #AF   ;1EE
  #EF   ;1EF
  #B3   ;1F0
  #FF   ;1F1
  #C3   ;1F2
  #D9   ;1F3
  #DD   ;1F4
  #FF   ;1F5
  #EE   ;1F6
  #BF   ;1F7
  #EF   ;1F8
  #FD   ;1F9
  #F6   ;1FA
  #7F   ;1FB
  #BB   ;1FC
  #F3   ;1FD
  #BF   ;1FE
  #7F   ;1FF
  #FD   ;200
  #8D   ;201
  #BB   ;202
  #68   ;203
  #0F   ;204
  #FF   ;205
  #DF   ;206
  #FF   ;207
  #DB   ;208
  #85   ;209
  #E9   ;20A
  #FF   ;20B
  #7D   ;20C
  #CB   ;20D
  #7B   ;20E
  #FF   ;20F
  #BF   ;210
  #DB   ;211
  #13   ;212
  #13   ;213
  #7B   ;214
  #AE   ;215
  #FB   ;216
  #7F   ;217
  #FF   ;218
  #97   ;219
  #4B   ;21A
  #FF   ;21B
  #F8   ;21C
  #BF   ;21D
  #F3   ;21E
  #7A   ;21F
  #57   ;220
  #FF   ;221
  #F6   ;222
  #EA   ;223
  #DB   ;224
  #FF   ;225
  #EE   ;226
  #FF   ;227
  #FF   ;228
  #FD   ;229
  #AE   ;22A
  #FE   ;22B
  #DB   ;22C
  #D1   ;22D
  #BF   ;22E
  #FF   ;22F
  #FF   ;230
  #DF   ;231
  #BF   ;232
  #FF   ;233
  #5A   ;234
  #FF   ;235
  #FB   ;236
  #CF   ;237
  #FF   ;238
  #FB   ;239
  #7E   ;23A
  #3F   ;23B
  #8E   ;23C
  #D7   ;23D
  #7F   ;23E
  #DD   ;23F
  #FF   ;240
  #B6   ;241
  #5A   ;242
  #7F   ;243
  #2A   ;244
  #FF   ;245
  #FF   ;246
  #FB   ;247
  #F7   ;248
  #AD   ;249
  #7B   ;24A
  #EB   ;24B
  #EF   ;24C
  #BF   ;24D
  #67   ;24E
  #B6   ;24F
  #FD   ;250
  #BF   ;251
  #EE   ;252
  #87   ;253
  #36   ;254
  #FF   ;255
  #B9   ;256
  #FF   ;257
  #FF   ;258
  #FF   ;259
  #FB   ;25A
  #F3   ;25B
  #39   ;25C
  #7F   ;25D
  #D7   ;25E
  #FF   ;25F
  #DF   ;260
  #1F   ;261
  #96   ;262
  #15   ;263
  #CD   ;264
  #EF   ;265
  #FF   ;266
  #FF   ;267
  #DF   ;268
  #BD   ;269
  #FD   ;26A
  #FF   ;26B
  #FD   ;26C
  #B3   ;26D
  #FF   ;26E
  #FB   ;26F
  #9F   ;270
  #FC   ;271
  #FF   ;272
  #F9   ;273
  #AB   ;274
  #FF   ;275
  #7D   ;276
  #B7   ;277
  #BD   ;278
  #EE   ;279
  #FF   ;27A
  #FD   ;27B
  #C3   ;27C
  #B7   ;27D
  #FF   ;27E
  #BC   ;27F
  #FE   ;280
  #3D   ;281
  #DD   ;282
  #FC   ;283
  #6B   ;284
  #7F   ;285
  #F4   ;286
  #6C   ;287
  #FF   ;288
  #E9   ;289
  #6C   ;28A
  #FF   ;28B
  #96   ;28C
  #EF   ;28D
  #E3   ;28E
  #C7   ;28F
  #FB   ;290
  #A7   ;291
  #FF   ;292
  #FE   ;293
  #BF   ;294
  #7D   ;295
  #18   ;296
  #DB   ;297
  #FF   ;298
  #1F   ;299
  #FC   ;29A
  #F2   ;29B
  #7F   ;29C
  #7F   ;29D
  #BF   ;29E
  #F5   ;29F
  #74   ;2A0
  #FE   ;2A1
  #91   ;2A2
  #8D   ;2A3
  #21   ;2A4
  #2F   ;2A5
  #FA   ;2A6
  #87   ;2A7
  #CF   ;2A8
  #B6   ;2A9
  #AD   ;2AA
  #9F   ;2AB
  #FF   ;2AC
  #7F   ;2AD
  #AE   ;2AE
  #FC   ;2AF
  #FE   ;2B0
  #FA   ;2B1
  #BF   ;2B2
  #D5   ;2B3
  #0B   ;2B4
  #1E   ;2B5
  #FC   ;2B6
  #67   ;2B7
  #FC   ;2B8
  #76   ;2B9
  #AA   ;2BA
  #6C   ;2BB
  #9F   ;2BC
  #EF   ;2BD
  #1D   ;2BE
  #66   ;2BF
  #D7   ;2C0
  #1E   ;2C1
  #C2   ;2C2
  #30   ;2C3
  #50   ;2C4
  #EA   ;2C5
  #9A   ;2C6
  #DD   ;2C7
  #D9   ;2C8
  #FE   ;2C9
  #79   ;2CA
  #BC   ;2CB
  #BD   ;2CC
  #F8   ;2CD
  #BF   ;2CE
  #FE   ;2CF
  #EF   ;2D0
  #FF   ;2D1
  #9B   ;2D2
  #55   ;2D3
  #DD   ;2D4
  #EE   ;2D5
  #F9   ;2D6
  #FB   ;2D7
  #5D   ;2D8
  #78   ;2D9
  #59   ;2DA
  #B4   ;2DB
  #BE   ;2DC
  #BB   ;2DD
  #FB   ;2DE
  #53   ;2DF
  #6A   ;2E0
  #8B   ;2E1
  #BF   ;2E2
  #47   ;2E3
  #4B   ;2E4
  #5F   ;2E5
  #6F   ;2E6
  #9D   ;2E7
  #DF   ;2E8
  #9D   ;2E9
  #9F   ;2EA
  #FF   ;2EB
  #F9   ;2EC
  #FB   ;2ED
  #AF   ;2EE
  #FE   ;2EF
  #B1   ;2F0
  #13   ;2F1
  #DF   ;2F2
  #6E   ;2F3
  #49   ;2F4
  #52   ;2F5
  #5B   ;2F6
  #4F   ;2F7
  #B4   ;2F8
  #F3   ;2F9
  #BE   ;2FA
  #1B   ;2FB
  #FE   ;2FC
  #67   ;2FD
  #2D   ;2FE
  #FF   ;2FF
  #FD   ;300
  #89   ;301
  #CB   ;302
  #A3   ;303
  #06   ;304
  #EB   ;305
  #6B   ;306
  #DE   ;307
  #3B   ;308
  #B9   ;309
  #61   ;30A
  #7F   ;30B
  #BA   ;30C
  #7F   ;30D
  #BF   ;30E
  #9B   ;30F
  #BF   ;310
  #3C   ;311
  #FD   ;312
  #DD   ;313
  #C9   ;314
  #72   ;315
  #99   ;316
  #27   ;317
  #7B   ;318
  #87   ;319
  #9F   ;31A
  #DD   ;31B
  #46   ;31C
  #D1   ;31D
  #B9   ;31E
  #D1   ;31F
  #FC   ;320
  #9E   ;321
  #1C   ;322
  #DC   ;323
  #01   ;324
  #96   ;325
  #D7   ;326
  #FD   ;327
  #FF   ;328
  #C9   ;329
  #FB   ;32A
  #ED   ;32B
  #18   ;32C
  #BF   ;32D
  #FE   ;32E
  #A7   ;32F
  #CC   ;330
  #EB   ;331
  #4A   ;332
  #23   ;333
  #23   ;334
  #53   ;335
  #45   ;336
  #DC   ;337
  #37   ;338
  #EA   ;339
  #F7   ;33A
  #FF   ;33B
  #DB   ;33C
  #3F   ;33D
  #87   ;33E
  #25   ;33F
  #B6   ;340
  #71   ;341
  #A7   ;342
  #10   ;343
  #DD   ;344
  #A7   ;345
  #C8   ;346
  #B9   ;347
  #7B   ;348
  #2F   ;349
  #DF   ;34A
  #FF   ;34B
  #4B   ;34C
  #FB   ;34D
  #F5   ;34E
  #F7   ;34F
  #F7   ;350
  #B7   ;351
  #66   ;352
  #75   ;353
  #07   ;354
  #64   ;355
  #E6   ;356
  #2D   ;357
  #C3   ;358
  #BA   ;359
  #7F   ;35A
  #ED   ;35B
  #ED   ;35C
  #7E   ;35D
  #A9   ;35E
  #EC   ;35F
  #33   ;360
  #B1   ;361
  #EF   ;362
  #9C   ;363
  #E4   ;364
  #C2   ;365
  #1A   ;366
  #DD   ;367
  #B6   ;368
  #B5   ;369
  #DD   ;36A
  #F3   ;36B
  #FF   ;36C
  #73   ;36D
  #AB   ;36E
  #3D   ;36F
  #F2   ;370
  #F3   ;371
  #2D   ;372
  #32   ;373
  #33   ;374
  #80   ;375
  #E9   ;376
  #E9   ;377
  #CE   ;378
  #DD   ;379
  #C5   ;37A
  #36   ;37B
  #EA   ;37C
  #4B   ;37D
  #B7   ;37E
  #AB   ;37F
  #8B   ;380
  #80   ;381
  #35   ;382
  #07   ;383
  #60   ;384
  #B6   ;385
  #BE   ;386
  #FF   ;387
  #87   ;388
  #DF   ;389
  #F7   ;38A
  #71   ;38B
  #AF   ;38C
  #73   ;38D
  #2F   ;38E
  #03   ;38F
  #EF   ;390
  #F7   ;391
  #F6   ;392
  #D1   ;393
  #CF   ;394
  #FE   ;395
  #FF   ;396
  #FF   ;397
  #D7   ;398
  #FE   ;399
  #B7   ;39A
  #D6   ;39B
  #9F   ;39C
  #0E   ;39D
  #FD   ;39E
  #8B   ;39F
  #1B   ;3A0
  #93   ;3A1
  #EC   ;3A2
  #3D   ;3A3
  #C1   ;3A4
  #7F   ;3A5
  #FF   ;3A6
  #BF   ;3A7
  #DF   ;3A8
  #B7   ;3A9
  #6F   ;3AA
  #CF   ;3AB
  #57   ;3AC
  #7A   ;3AD
  #DC   ;3AE
  #FE   ;3AF
  #FF   ;3B0
  #FF   ;3B1
  #FD   ;3B2
  #95   ;3B3
  #04   ;3B4
  #FF   ;3B5
  #FF   ;3B6
  #FE   ;3B7
  #E5   ;3B8
  #DF   ;3B9
  #A6   ;3BA
  #FF   ;3BB
  #E7   ;3BC
  #ED   ;3BD
  #FB   ;3BE
  #D7   ;3BF
  #FE   ;3C0
  #FF   ;3C1
  #EB   ;3C2
  #63   ;3C3
  #7D   ;3C4
  #DF   ;3C5
  #7F   ;3C6
  #EF   ;3C7
  #FF   ;3C8
  #EB   ;3C9
  #FD   ;3CA
  #F9   ;3CB
  #7D   ;3CC
  #6D   ;3CD
  #2F   ;3CE
  #7F   ;3CF
  #DD   ;3D0
  #C6   ;3D1
  #74   ;3D2
  #75   ;3D3
  #6A   ;3D4
  #FF   ;3D5
  #FF   ;3D6
  #7F   ;3D7
  #FF   ;3D8
  #FF   ;3D9
  #E3   ;3DA
  #FB   ;3DB
  #DF   ;3DC
  #7F   ;3DD
  #CB   ;3DE
  #FF   ;3DF
  #FB   ;3E0
  #5F   ;3E1
  #FD   ;3E2
  #2D   ;3E3
  #FF   ;3E4
  #DF   ;3E5
  #FF   ;3E6
  #FB   ;3E7
  #F5   ;3E8
  #B8   ;3E9
  #FF   ;3EA
  #3F   ;3EB
  #F9   ;3EC
  #BB   ;3ED
  #FA   ;3EE
  #EF   ;3EF
  #CB   ;3F0
  #F5   ;3F1
  #F7   ;3F2
  #7A   ;3F3
  #FB   ;3F4
  #FF   ;3F5
  #BF   ;3F6
  #FE   ;3F7
  #7F   ;3F8
  #6E   ;3F9
  #FF   ;3FA
  #07   ;3FB
  #EF   ;3FC
  #FE   ;3FD
  #9F   ;3FE
  #DF   ;3FF
  #FF   ;400
  #ED   ;401
  #0B   ;402
  #77   ;403
  #3B   ;404
  #F7   ;405
  #FE   ;406
  #FF   ;407
  #CF   ;408
  #FF   ;409
  #FF   ;40A
  #FE   ;40B
  #9C   ;40C
  #EA   ;40D
  #F5   ;40E
  #7F   ;40F
  #BE   ;410
  #E3   ;411
  #EF   ;412
  #D4   ;413
  #CD   ;414
  #FF   ;415
  #F7   ;416
  #FD   ;417
  #FD   ;418
  #FF   ;419
  #D7   ;41A
  #BC   ;41B
  #EF   ;41C
  #BF   ;41D
  #FF   ;41E
  #FE   ;41F
  #7F   ;420
  #1F   ;421
  #D6   ;422
  #FD   ;423
  #A7   ;424
  #EF   ;425
  #FF   ;426
  #FF   ;427
  #EF   ;428
  #FB   ;429
  #FA   ;42A
  #96   ;42B
  #3D   ;42C
  #FE   ;42D
  #EF   ;42E
  #FB   ;42F
  #FF   ;430
  #BF   ;431
  #FE   ;432
  #CA   ;433
  #7E   ;434
  #FF   ;435
  #FF   ;436
  #FF   ;437
  #9F   ;438
  #F9   ;439
  #AE   ;43A
  #DF   ;43B
  #9F   ;43C
  #CF   ;43D
  #BF   ;43E
  #D7   ;43F
  #FE   ;440
  #F7   ;441
  #0F   ;442
  #A6   ;443
  #13   ;444
  #DF   ;445
  #FF   ;446
  #7F   ;447
  #5F   ;448
  #3A   ;449
  #B7   ;44A
  #EF   ;44B
  #EF   ;44C
  #FF   ;44D
  #D9   ;44E
  #7D   ;44F
  #FB   ;450
  #DF   ;451
  #6B   ;452
  #EF   ;453
  #3D   ;454
  #BF   ;455
  #FF   ;456
  #FF   ;457
  #FF   ;458
  #FE   ;459
  #FD   ;45A
  #9C   ;45B
  #FD   ;45C
  #F7   ;45D
  #FD   ;45E
  #DF   ;45F
  #EB   ;460
  #D7   ;461
  #9F   ;462
  #F2   ;463
  #D7   ;464
  #FF   ;465
  #FF   ;466
  #FE   ;467
  #FC   ;468
  #F7   ;469
  #F6   ;46A
  #DC   ;46B
  #FB   ;46C
  #3D   ;46D
  #9D   ;46E
  #FF   ;46F
  #77   ;470
  #3C   ;471
  #BF   ;472
  #F4   ;473
  #9F   ;474
  #F7   ;475
  #FF   ;476
  #FF   ;477
  #FF   ;478
  #DF   ;479
  #BF   ;47A
  #DF   ;47B
  #F7   ;47C
  #DF   ;47D
  #FF   ;47E
  #B4   ;47F
  #EF   ;480
  #6F   ;481
  #9B   ;482
  #75   ;483
  #45   ;484
  #BB   ;485
  #C3   ;486
  #C3   ;487
  #38   ;488
  #7C   ;489
  #BF   ;48A
  #FE   ;48B
  #FE   ;48C
  #FD   ;48D
  #FF   ;48E
  #FF   ;48F
  #FF   ;490
  #FD   ;491
  #38   ;492
  #4F   ;493
  #7F   ;494
  #36   ;495
  #7D   ;496
  #E0   ;497
  #DA   ;498
  #5E   ;499
  #AE   ;49A
  #F7   ;49B
  #FF   ;49C
  #FE   ;49D
  #FF   ;49E
  #FE   ;49F
  #0A   ;4A0
  #BF   ;4A1
  #29   ;4A2
  #6A   ;4A3
  #1C   ;4A4
  #87   ;4A5
  #7E   ;4A6
  #EE   ;4A7
  #D7   ;4A8
  #DD   ;4A9
  #CB   ;4AA
  #CB   ;4AB
  #FC   ;4AC
  #FB   ;4AD
  #5D   ;4AE
  #7F   ;4AF
  #F7   ;4B0
  #CB   ;4B1
  #F4   ;4B2
  #B1   ;4B3
  #D6   ;4B4
  #B7   ;4B5
  #E0   ;4B6
  #D8   ;4B7
  #3E   ;4B8
  #86   ;4B9
  #6F   ;4BA
  #F3   ;4BB
  #F0   ;4BC
  #36   ;4BD
  #A0   ;4BE
  #8B   ;4BF
  #3F   ;4C0
  #D3   ;4C1
  #21   ;4C2
  #31   ;4C3
  #74   ;4C4
  #7E   ;4C5
  #8D   ;4C6
  #72   ;4C7
  #7C   ;4C8
  #DE   ;4C9
  #DF   ;4CA
  #8F   ;4CB
  #F7   ;4CC
  #B9   ;4CD
  #FE   ;4CE
  #FD   ;4CF
  #DF   ;4D0
  #7D   ;4D1
  #F2   ;4D2
  #DD   ;4D3
  #F1   ;4D4
  #4A   ;4D5
  #59   ;4D6
  #8C   ;4D7
  #1F   ;4D8
  #45   ;4D9
  #A6   ;4DA
  #6B   ;4DB
  #6B   ;4DC
  #3D   ;4DD
  #FF   ;4DE
  #7E   ;4DF
  #4C   ;4E0
  #2A   ;4E1
  #18   ;4E2
  #A5   ;4E3
  #AC   ;4E4
  #4D   ;4E5
  #6A   ;4E6
  #F2   ;4E7
  #31   ;4E8
  #1E   ;4E9
  #BC   ;4EA
  #EF   ;4EB
  #FC   ;4EC
  #FF   ;4ED
  #F8   ;4EE
  #1F   ;4EF
  #F3   ;4F0
  #C7   ;4F1
  #88   ;4F2
  #2B   ;4F3
  #E4   ;4F4
  #CB   ;4F5
  #06   ;4F6
  #2D   ;4F7
  #EE   ;4F8
  #F6   ;4F9
  #BC   ;4FA
  #6E   ;4FB
  #7E   ;4FC
  #EE   ;4FD
  #36   ;4FE
  #DF   ;4FF
  #77   ;500
  #06   ;501
  #E5   ;502
  #9C   ;503
  #20   ;504
  #A2   ;505
  #FF   ;506
  #EC   ;507
  #7E   ;508
  #4F   ;509
  #FA   ;50A
  #6F   ;50B
  #F7   ;50C
  #7D   ;50D
  #CF   ;50E
  #FD   ;50F
  #FF   ;510
  #FE   ;511
  #A4   ;512
  #8F   ;513
  #3C   ;514
  #17   ;515
  #57   ;516
  #B9   ;517
  #F6   ;518
  #CF   ;519
  #39   ;51A
  #FF   ;51B
  #FE   ;51C
  #BB   ;51D
  #FF   ;51E
  #DB   ;51F
  #DF   ;520
  #66   ;521
  #35   ;522
  #6E   ;523
  #27   ;524
  #F5   ;525
  #F3   ;526
  #AD   ;527
  #9D   ;528
  #FD   ;529
  #CE   ;52A
  #DA   ;52B
  #BD   ;52C
  #FD   ;52D
  #BD   ;52E
  #7F   ;52F
  #03   ;530
  #9D   ;531
  #E7   ;532
  #98   ;533
  #D5   ;534
  #73   ;535
  #9A   ;536
  #CC   ;537
  #FE   ;538
  #47   ;539
  #78   ;53A
  #F5   ;53B
  #FB   ;53C
  #DC   ;53D
  #BF   ;53E
  #4E   ;53F
  #F5   ;540
  #04   ;541
  #64   ;542
  #A0   ;543
  #0F   ;544
  #57   ;545
  #F5   ;546
  #D7   ;547
  #E3   ;548
  #F7   ;549
  #EF   ;54A
  #F6   ;54B
  #F7   ;54C
  #79   ;54D
  #FB   ;54E
  #EF   ;54F
  #3B   ;550
  #D5   ;551
  #6F   ;552
  #1F   ;553
  #93   ;554
  #51   ;555
  #FF   ;556
  #D3   ;557
  #FD   ;558
  #FE   ;559
  #B5   ;55A
  #BF   ;55B
  #FF   ;55C
  #DE   ;55D
  #DF   ;55E
  #A1   ;55F
  #F0   ;560
  #58   ;561
  #F9   ;562
  #09   ;563
  #3B   ;564
  #A5   ;565
  #36   ;566
  #F5   ;567
  #F6   ;568
  #D5   ;569
  #DF   ;56A
  #AC   ;56B
  #FB   ;56C
  #60   ;56D
  #5D   ;56E
  #97   ;56F
  #B0   ;570
  #AE   ;571
  #D9   ;572
  #CE   ;573
  #06   ;574
  #C2   ;575
  #C5   ;576
  #35   ;577
  #ED   ;578
  #FE   ;579
  #FB   ;57A
  #9E   ;57B
  #7F   ;57C
  #F9   ;57D
  #AF   ;57E
  #4C   ;57F
  #0A   ;580
  #5A   ;581
  #0F   ;582
  #8D   ;583
  #C3   ;584
  #5C   ;585
  #24   ;586
  #86   ;587
  #F0   ;588
  #10   ;589
  #C5   ;58A
  #92   ;58B
  #63   ;58C
  #98   ;58D
  #02   ;58E
  #C3   ;58F
  #00   ;590
  #2E   ;591
  #50   ;592
  #08   ;593
  #00   ;594
  #FD   ;595
  #ED   ;596
  #4B   ;597
  #46   ;598
  #C1   ;599
  #CA   ;59A
  #2B   ;59B
  #C1   ;59C
  #9E   ;59D
  #92   ;59E
  #CC   ;59F
  #92   ;5A0
  #83   ;5A1
  #D0   ;5A2
  #38   ;5A3
  #81   ;5A4
  #51   ;5A5
  #CF   ;5A6
  #5A   ;5A7
  #1A   ;5A8
  #E0   ;5A9
  #55   ;5AA
  #28   ;5AB
  #CC   ;5AC
  #4C   ;5AD
  #06   ;5AE
  #41   ;5AF
  #94   ;5B0
  #00   ;5B1
  #B1   ;5B2
  #04   ;5B3
  #A0   ;5B4
  #F6   ;5B5
  #8A   ;5B6
  #69   ;5B7
  #08   ;5B8
  #22   ;5B9
  #66   ;5BA
  #11   ;5BB
  #C8   ;5BC
  #4A   ;5BD
  #63   ;5BE
  #31   ;5BF
  #84   ;5C0
  #20   ;5C1
  #00   ;5C2
  #06   ;5C3
  #00   ;5C4
  #9D   ;5C5
  #E0   ;5C6
  #D7   ;5C7
  #DF   ;5C8
  #00   ;5C9
  #24   ;5CA
  #80   ;5CB
  #59   ;5CC
  #C0   ;5CD
  #A0   ;5CE
  #56   ;5CF
  #C0   ;5D0
  #0C   ;5D1
  #00   ;5D2
  #00   ;5D3
  #00   ;5D4
  #BA   ;5D5
  #FB   ;5D6
  #81   ;5D7
  #3D   ;5D8
  #84   ;5D9
  #C0   ;5DA
  #82   ;5DB
  #84   ;5DC
  #D0   ;5DD
  #88   ;5DE
  #D2   ;5DF
  #08   ;5E0
  #80   ;5E1
  #00   ;5E2
  #40   ;5E3
  #20   ;5E4
  #AB   ;5E5
  #86   ;5E6
  #86   ;5E7
  #6C   ;5E8
  #50   ;5E9
  #80   ;5EA
  #66   ;5EB
  #4C   ;5EC
  #2C   ;5ED
  #20   ;5EE
  #45   ;5EF
  #39   ;5F0
  #28   ;5F1
  #A2   ;5F2
  #00   ;5F3
  #41   ;5F4
  #96   ;5F5
  #ED   ;5F6
  #40   ;5F7
  #C0   ;5F8
  #04   ;5F9
  #00   ;5FA
  #84   ;5FB
  #26   ;5FC
  #44   ;5FD
  #A1   ;5FE
  #00   ;5FF
  #47   ;600
  #D0   ;601
  #01   ;602
  #06   ;603
  #01   ;604
  #8C   ;605
  #65   ;606
  #38   ;607
  #C0   ;608
  #10   ;609
  #44   ;60A
  #40   ;60B
  #08   ;60C
  #0F   ;60D
  #36   ;60E
  #90   ;60F
  #04   ;610
  #82   ;611
  #00   ;612
  #00   ;613
  #05   ;614
  #6E   ;615
  #EB   ;616
  #F0   ;617
  #C9   ;618
  #CE   ;619
  #18   ;61A
  #AF   ;61B
  #67   ;61C
  #68   ;61D
  #00   ;61E
  #0C   ;61F
  #00   ;620
  #00   ;621
  #14   ;622
  #1C   ;623
  #80   ;624
  #A6   ;625
  #B9   ;626
  #13   ;627
  #94   ;628
  #00   ;629
  #D8   ;62A
  #28   ;62B
  #AD   ;62C
  #0F   ;62D
  #80   ;62E
  #12   ;62F
  #A0   ;630
  #22   ;631
  #C0   ;632
  #81   ;633
  #00   ;634
  #8D   ;635
  #F7   ;636
  #ED   ;637
  #1B   ;638
  #50   ;639
  #F0   ;63A
  #3D   ;63B
  #F1   ;63C
  #D2   ;63D
  #04   ;63E
  #87   ;63F
  #03   ;640
  #1A   ;641
  #08   ;642
  #39   ;643
  #09   ;644
  #EF   ;645
  #5B   ;646
  #CD   ;647
  #F3   ;648
  #96   ;649
  #85   ;64A
  #C6   ;64B
  #84   ;64C
  #2C   ;64D
  #A4   ;64E
  #08   ;64F
  #01   ;650
  #22   ;651
  #08   ;652
  #B0   ;653
  #01   ;654
  #CB   ;655
  #C6   ;656
  #21   ;657
  #30   ;658
  #44   ;659
  #ED   ;65A
  #EE   ;65B
  #64   ;65C
  #10   ;65D
  #13   ;65E
  #E9   ;65F
  #3D   ;660
  #28   ;661
  #14   ;662
  #12   ;663
  #41   ;664
  #39   ;665
  #47   ;666
  #C5   ;667
  #E8   ;668
  #C2   ;669
  #16   ;66A
  #22   ;66B
  #34   ;66C
  #14   ;66D
  #1D   ;66E
  #F7   ;66F
  #C1   ;670
  #83   ;671
  #00   ;672
  #40   ;673
  #80   ;674
  #BF   ;675
  #DB   ;676
  #3A   ;677
  #30   ;678
  #09   ;679
  #7E   ;67A
  #44   ;67B
  #16   ;67C
  #91   ;67D
  #0A   ;67E
  #D0   ;67F
  #00   ;680
  #15   ;681
  #01   ;682
  #00   ;683
  #12   ;684
  #7F   ;685
  #B7   ;686
  #C3   ;687
  #9F   ;688
  #FB   ;689
  #3F   ;68A
  #BB   ;68B
  #E7   ;68C
  #FF   ;68D
  #EE   ;68E
  #77   ;68F
  #6F   ;690
  #5F   ;691
  #42   ;692
  #2D   ;693
  #DF   ;694
  #2A   ;695
  #ED   ;696
  #77   ;697
  #F7   ;698
  #B7   ;699
  #F2   ;69A
  #FF   ;69B
  #BE   ;69C
  #FE   ;69D
  #FE   ;69E
  #FD   ;69F
  #FF   ;6A0
  #EE   ;6A1
  #DE   ;6A2
  #C6   ;6A3
  #90   ;6A4
  #89   ;6A5
  #6D   ;6A6
  #ED   ;6A7
  #5B   ;6A8
  #FB   ;6A9
  #79   ;6AA
  #7E   ;6AB
  #F6   ;6AC
  #7F   ;6AD
  #E7   ;6AE
  #EF   ;6AF
  #4F   ;6B0
  #FF   ;6B1
  #19   ;6B2
  #C4   ;6B3
  #BB   ;6B4
  #35   ;6B5
  #C1   ;6B6
  #1B   ;6B7
  #F9   ;6B8
  #9D   ;6B9
  #CE   ;6BA
  #ED   ;6BB
  #F9   ;6BC
  #FD   ;6BD
  #FD   ;6BE
  #A1   ;6BF
  #ED   ;6C0
  #C1   ;6C1
  #42   ;6C2
  #43   ;6C3
  #A0   ;6C4
  #BE   ;6C5
  #E5   ;6C6
  #70   ;6C7
  #5B   ;6C8
  #F3   ;6C9
  #FF   ;6CA
  #F7   ;6CB
  #FD   ;6CC
  #AF   ;6CD
  #EF   ;6CE
  #F0   ;6CF
  #FF   ;6D0
  #F4   ;6D1
  #25   ;6D2
  #58   ;6D3
  #78   ;6D4
  #0C   ;6D5
  #D1   ;6D6
  #C0   ;6D7
  #77   ;6D8
  #CF   ;6D9
  #F6   ;6DA
  #9D   ;6DB
  #79   ;6DC
  #E9   ;6DD
  #73   ;6DE
  #7A   ;6DF
  #7F   ;6E0
  #ED   ;6E1
  #32   ;6E2
  #39   ;6E3
  #69   ;6E4
  #49   ;6E5
  #BF   ;6E6
  #27   ;6E7
  #7F   ;6E8
  #D9   ;6E9
  #D7   ;6EA
  #7E   ;6EB
  #7D   ;6EC
  #5B   ;6ED
  #72   ;6EE
  #B9   ;6EF
  #8D   ;6F0
  #86   ;6F1
  #86   ;6F2
  #5C   ;6F3
  #96   ;6F4
  #63   ;6F5
  #09   ;6F6
  #0B   ;6F7
  #9C   ;6F8
  #EE   ;6F9
  #EB   ;6FA
  #3F   ;6FB
  #40   ;6FC
  #F9   ;6FD
  #96   ;6FE
  #15   ;6FF
  #22   ;700
  #87   ;701
  #A3   ;702
  #66   ;703
  #03   ;704
  #BF   ;705
  #95   ;706
  #B2   ;707
  #F4   ;708
  #E5   ;709
  #FC   ;70A
  #DB   ;70B
  #FB   ;70C
  #FE   ;70D
  #FB   ;70E
  #F6   ;70F
  #D2   ;710
  #DF   ;711
  #A7   ;712
  #40   ;713
  #C7   ;714
  #AF   ;715
  #7A   ;716
  #7C   ;717
  #EF   ;718
  #FD   ;719
  #3F   ;71A
  #FB   ;71B
  #CB   ;71C
  #1B   ;71D
  #B3   ;71E
  #65   ;71F
  #F8   ;720
  #D4   ;721
  #BB   ;722
  #EC   ;723
  #83   ;724
  #9D   ;725
  #C7   ;726
  #F6   ;727
  #BF   ;728
  #CF   ;729
  #F7   ;72A
  #FF   ;72B
  #FF   ;72C
  #D7   ;72D
  #5F   ;72E
  #FF   ;72F
  #98   ;730
  #E4   ;731
  #30   ;732
  #B2   ;733
  #21   ;734
  #4C   ;735
  #56   ;736
  #F5   ;737
  #4C   ;738
  #BF   ;739
  #93   ;73A
  #FD   ;73B
  #ED   ;73C
  #A7   ;73D
  #DE   ;73E
  #5E   ;73F
  #59   ;740
  #6D   ;741
  #09   ;742
  #40   ;743
  #1B   ;744
  #42   ;745
  #DE   ;746
  #8E   ;747
  #DA   ;748
  #BD   ;749
  #F2   ;74A
  #FF   ;74B
  #7F   ;74C
  #4F   ;74D
  #FB   ;74E
  #7F   ;74F
  #7F   ;750
  #B6   ;751
  #FE   ;752
  #8E   ;753
  #CD   ;754
  #59   ;755
  #F7   ;756
  #69   ;757
  #A8   ;758
  #96   ;759
  #DE   ;75A
  #FF   ;75B
  #7F   ;75C
  #FD   ;75D
  #FD   ;75E
  #7A   ;75F
  #5D   ;760
  #7F   ;761
  #38   ;762
  #C1   ;763
  #6F   ;764
  #CD   ;765
  #1F   ;766
  #3C   ;767
  #FF   ;768
  #6E   ;769
  #B7   ;76A
  #2F   ;76B
  #FE   ;76C
  #EF   ;76D
  #DE   ;76E
  #80   ;76F
  #B7   ;770
  #B7   ;771
  #B2   ;772
  #12   ;773
  #17   ;774
  #F0   ;775
  #87   ;776
  #E6   ;777
  #E0   ;778
  #FB   ;779
  #EF   ;77A
  #F3   ;77B
  #E5   ;77C
  #F7   ;77D
  #68   ;77E
  #1F   ;77F
  #DE   ;780
  #2C   ;781
  #87   ;782
  #04   ;783
  #2C   ;784
]
---------------------------------------------

data_09FD00 [
  #01   ;00
  #02   ;01
  #00   ;02
  #03   ;03
  #04   ;04
  #00   ;05
  #05   ;06
  #06   ;07
  #00   ;08
]
---------------------------------------------

data_09FD09 [
  #88   ;00
  #01   ;01
  #02   ;02
  #00   ;03
  #03   ;04
  #04   ;05
  #00   ;06
  #07   ;07
  #08   ;08
  #00   ;09
  #89   ;0A
  #0D   ;0B
  #0E   ;0C
  #00   ;0D
  #0F   ;0E
  #10   ;0F
  #00   ;10
  #11   ;11
  #12   ;12
  #00   ;13
  #88   ;14
  #13   ;15
  #14   ;16
  #15   ;17
  #16   ;18
  #17   ;19
  #18   ;1A
  #1B   ;1B
  #1C   ;1C
  #00   ;1D
  #88   ;1E
  #09   ;1F
  #02   ;20
  #00   ;21
  #0A   ;22
  #0C   ;23
  #00   ;24
  #05   ;25
  #06   ;26
  #00   ;27
  #88   ;28
  #09   ;29
  #02   ;2A
  #00   ;2B
  #0B   ;2C
  #0C   ;2D
  #00   ;2E
  #05   ;2F
  #06   ;30
  #00   ;31
  #88   ;32
  #13   ;33
  #14   ;34
  #15   ;35
  #16   ;36
  #17   ;37
  #18   ;38
  #19   ;39
  #1A   ;3A
  #00   ;3B
  #87   ;3C
  #00   ;3D
  #01   ;3E
  #02   ;3F
  #27   ;40
  #28   ;41
  #29   ;42
  #2A   ;43
  #2B   ;44
  #2C   ;45
  #08   ;46
  #2D   ;47
  #2E   ;48
  #15   ;49
  #2F   ;4A
  #30   ;4B
  #18   ;4C
  #31   ;4D
  #32   ;4E
  #00   ;4F
  #88   ;50
  #1E   ;51
  #02   ;52
  #00   ;53
  #1F   ;54
  #04   ;55
  #00   ;56
  #1B   ;57
  #08   ;58
  #00   ;59
  #88   ;5A
  #01   ;5B
  #02   ;5C
  #00   ;5D
  #1D   ;5E
  #04   ;5F
  #00   ;60
  #1B   ;61
  #08   ;62
  #00   ;63
  #88   ;64
  #01   ;65
  #02   ;66
  #00   ;67
  #25   ;68
  #26   ;69
  #00   ;6A
  #07   ;6B
  #08   ;6C
  #00   ;6D
  #88   ;6E
  #01   ;6F
  #22   ;70
  #00   ;71
  #23   ;72
  #24   ;73
  #00   ;74
  #07   ;75
  #08   ;76
  #00   ;77
  #88   ;78
  #01   ;79
  #02   ;7A
  #00   ;7B
  #03   ;7C
  #20   ;7D
  #21   ;7E
  #07   ;7F
  #08   ;80
  #00   ;81
  #88   ;82
  #00   ;83
  #33   ;84
  #34   ;85
  #35   ;86
  #36   ;87
  #37   ;88
  #38   ;89
  #39   ;8A
  #3A   ;8B
  #08   ;8C
  #00   ;8D
  #00   ;8E
  #00   ;8F
  #3B   ;90
  #3C   ;91
  #3D   ;92
  #3E   ;93
  #3F   ;94
  #40   ;95
  #88   ;96
]
---------------------------------------------

data_09FDA0 [
  #$0100   ;00
  #$0503   ;01
  #$0101   ;02
  #$0505   ;03
  #$0502   ;04
  #$0404   ;05
  #$0505   ;06
  #$0605   ;07
  #$0807   ;08
  #$0C0A   ;09
  #$0808   ;0A
  #$0C0C   ;0B
  #$0709   ;0C
  #$0B0B   ;0D
  #$0C0C   ;0E
  #$0D0C   ;0F
  #$0F0E   ;10
  #$0E12   ;11
  #$1010   ;12
  #$0E0F   ;13
  #$1112   ;14
  #$0E0E   ;15
  #$110E   ;16
  #$1311   ;17
  #$1514   ;18
  #$1514   ;19
  #$1514   ;1A
  #$1514   ;1B
  #$1514   ;1C
  #$1514   ;1D
  #$1514   ;1E
  #$1514   ;1F
  #$1716   ;20
  #$1716   ;21
  #$1716   ;22
  #$1716   ;23
  #$1716   ;24
  #$1716   ;25
  #$1716   ;26
  #$1716   ;27
  #$1918   ;28
  #$1918   ;29
  #$1918   ;2A
  #$1918   ;2B
  #$1918   ;2C
  #$1918   ;2D
  #$1918   ;2E
  #$1918   ;2F
  #$1B1A   ;30
  #$1B1A   ;31
  #$1B1A   ;32
  #$1B1A   ;33
  #$1B1A   ;34
  #$1B1A   ;35
  #$1B1A   ;36
  #$1B1A   ;37
  #$1C1C   ;38
  #$1C1C   ;39
  #$1C1C   ;3A
  #$1C1C   ;3B
  #$1C1C   ;3C
  #$1C1C   ;3D
  #$1C1C   ;3E
  #$1D1C   ;3F
  #$2423   ;40
  #$2B00   ;41
  #$2D2C   ;42
  #$2F2E   ;43
  #$0830   ;44
  #$2423   ;45
  #$2500   ;46
  #$2726   ;47
  #$2928   ;48
  #$072A   ;49
  #$4241   ;4A
  #$4400   ;4B
  #$7C45   ;4C
  #$4847   ;4D
  #$887C   ;4E
  #$7C7C   ;4F
  #$4A00   ;50
  #$4C4B   ;51
  #$4E4D   ;52
  #$084F   ;53
  #$3B3A   ;54
  #$3D00   ;55
  #$7C3E   ;56
  #$403F   ;57
  #$887C   ;58
  #$3231   ;59
  #$3300   ;5A
  #$3534   ;5B
  #$3736   ;5C
  #$0838   ;5D
  #$7C7C   ;5E
  #$5000   ;5F
  #$5251   ;60
  #$5453   ;61
  #$0855   ;62
  #$577C   ;63
  #$5E00   ;64
  #$605F   ;65
  #$6261   ;66
  #$0863   ;67
  #$577C   ;68
  #$5800   ;69
  #$5A59   ;6A
  #$5C5B   ;6B
  #$075D   ;6C
  #$747C   ;6D
  #$7600   ;6E
  #$7877   ;6F
  #$7A79   ;70
  #$087C   ;71
  #$7C7C   ;72
  #$7D00   ;73
  #$7F7E   ;74
  #$8180   ;75
  #$0882   ;76
  #$6D6C   ;77
  #$6F00   ;78
  #$7170   ;79
  #$7200   ;7A
  #$0873   ;7B
  #$657C   ;7C
  #$6600   ;7D
  #$6867   ;7E
  #$6A69   ;7F
  #$086B   ;80
  #$7C7C   ;81
  #$8300   ;82
  #$8584   ;83
  #$8786   ;84
  #$0888   ;85
  #$0201   ;86
  #$0300   ;87
  #$0004   ;88
  #$0605   ;89
  #$8800   ;8A
  #$0807   ;8B
  #$0900   ;8C
  #$000A   ;8D
  #$0C0B   ;8E
  #$8800   ;8F
  #$0E0D   ;90
  #$0F00   ;91
  #$0010   ;92
  #$0605   ;93
  #$8800   ;94
  #$1211   ;95
  #$1300   ;96
  #$0014   ;97
  #$1615   ;98
  #$8800   ;99
  #$1817   ;9A
  #$1900   ;9B
  #$001A   ;9C
  #$1C1B   ;9D
  #$8800   ;9E
  #$0000   ;9F
  #$1E1D   ;A0
  #$201F   ;A1
  #$2221   ;A2
  #$8800   ;A3
  #$908F   ;A4
  #$9100   ;A5
  #$0092   ;A6
  #$9493   ;A7
  #$8800   ;A8
  #$A8A7   ;A9
  #$A900   ;AA
  #$00AA   ;AB
  #$ACAB   ;AC
  #$8800   ;AD
  #$9695   ;AE
  #$9700   ;AF
  #$0098   ;B0
  #$9A99   ;B1
  #$8800   ;B2
  #$AEAD   ;B3
  #$AF00   ;B4
  #$00B0   ;B5
  #$B2B1   ;B6
  #$8800   ;B7
  #$8A89   ;B8
  #$8B00   ;B9
  #$008C   ;BA
  #$8E8D   ;BB
  #$8800   ;BC
  #$A2A1   ;BD
  #$A300   ;BE
  #$00A4   ;BF
  #$A6A5   ;C0
  #$8800   ;C1
  #$9C9B   ;C2
  #$9D00   ;C3
  #$009E   ;C4
  #$A09F   ;C5
  #$8800   ;C6
  #$B4B3   ;C7
  #$B500   ;C8
  #$00B6   ;C9
  #$B8B7   ;CA
  #$8800   ;CB
  #$3900   ;CC
  #$003C   ;CD
  #$4946   ;CE
  #$0000   ;CF
  #$8800   ;D0
  #$5600   ;D1
  #$0056   ;D2
  #$6464   ;D3
  #$0000   ;D4
  #$8800   ;D5
  #$9081   ;D6
  #$0408   ;D7
  #$B59B   ;D8
  #$B082   ;D9
  #$889D   ;DA
  #$8112   ;DB
  #$1221   ;DC
  #$4ACA   ;DD
  #$4082   ;DE
  #$4020   ;DF
  #$64D5   ;E0
  #$00B8   ;E1
  #$20D5   ;E2
  #$2542   ;E3
  #$4038   ;E4
  #$89D4   ;E5
  #$4006   ;E6
  #$4200   ;E7
  #$9F3F   ;E8
  #$0130   ;E9
  #$0203   ;EA
  #$0391   ;EB
  #$0271   ;EC
  #$1181   ;ED
  #$0200   ;EE
  #$0590   ;EF
  #$4118   ;F0
  #$3A0D   ;F1
  #$3200   ;F2
  #$3BA6   ;F3
  #$0584   ;F4
  #$0182   ;F5
  #$0109   ;F6
  #$5000   ;F7
  #$BE4C   ;F8
  #$EF36   ;F9
  #$3581   ;FA
  #$C904   ;FB
  #$B0C2   ;FC
  #$2A21   ;FD
  #$4010   ;FE
  #$2010   ;FF
  #$CC0F   ;100
  #$3192   ;101
  #$00C1   ;102
  #$A961   ;103
  #$1481   ;104
  #$0948   ;105
  #$0188   ;106
  #$A000   ;107
  #$E70B   ;108
  #$D0B8   ;109
  #$2135   ;10A
  #$A1A4   ;10B
  #$2030   ;10C
  #$2580   ;10D
  #$04D0   ;10E
  #$0804   ;10F
  #$42DA   ;110
  #$5216   ;111
  #$45E3   ;112
  #$7D20   ;113
  #$2855   ;114
  #$4282   ;115
  #$0040   ;116
  #$0200   ;117
  #$3CC8   ;118
  #$C8A9   ;119
  #$4310   ;11A
  #$A7A9   ;11B
  #$169D   ;11C
  #$02A0   ;11D
  #$0881   ;11E
  #$0000   ;11F
  #$C9D8   ;120
  #$0548   ;121
  #$C194   ;122
  #$2D90   ;123
  #$3268   ;124
  #$9B62   ;125
  #$4922   ;126
  #$0000   ;127
  #$85FB   ;128
  #$0121   ;129
  #$0448   ;12A
  #$743B   ;12B
  #$8488   ;12C
  #$028C   ;12D
  #$0002   ;12E
  #$0002   ;12F
]