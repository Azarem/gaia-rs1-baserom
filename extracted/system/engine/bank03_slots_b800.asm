; Module (Phase 9, scripts/import/code-modules.mjs): bank $03 slot table at $B800 and its routines.
---------------------------------------------

?BANK 03

?INCLUDE 'engine_core'
?INCLUDE 'module_00_C708'

!VMAIN                          2115
!VMADDL                         2116
!VMDATAL                        2118
!CGADD                          2121
!CGDATA                         2122
!party_battle_status_flags      7F600C

---------------------------------------------

Bank03_Slot_B800 {
    JMP $&code_01B824
}
---------------------------------------------

binary_01B803 {
    JMP $&code_01B806
}

code_01B806 {
    PHP 
    PHB 
    PHD 
    PHA 
    PHX 
    PHY 
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSR $&code_01B83D
    LDA #$01
    STA $16CD
    PLY 
    PLX 
    PLA 
    PLD 
    PLB 
    PLP 
    RTL 
}

code_01B824 {
    PHP 
    PHB 
    PHD 
    PHA 
    PHX 
    PHY 
    LDA #$4800
    PLB 
    LDX #$1200
    PHX 
    PLD 
    JSR $&code_01B867
    PLY 
    PLX 
    PLA 
    PLD 
    PLB 
    PLP 
    RTL 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.19 The party-record state gate and the battle-status HUD".

code_01B83D {
    STZ $16CE
    LDA #$F0
    STA $7F5351
    LDA #$00
    STA $7F5350
    STA $7F5352
    STA $7F5353
    LDX #$5350
    LDY #$5354
    REP #$20
    LDA #$00BB
    PHB 
    MVN #$7F, #$7F
    PLB 
    SEP #$20
    RTS 
}

code_01B867 {
    JSR $&code_01B83D
    LDA $119D
    STA $1C
    LDX #$0000
    LDY #$0000

  loc_01B875:
    PHX 
    PHY 
    REP #$20
    LDA #$0010
    STA $1F
    LDA $party_battle_status_flags, X
    BEQ loc_01B890

  loc_01B884:
    ASL 
    BCS loc_01B88D
    DEC $1F
    BNE loc_01B884
    BRA loc_01B890

  loc_01B88D:
    JSR $&code_01B8A3

  loc_01B890:
    PLA 
    CLC 
    ADC #$0010
    TAY 
    PLA 
    CLC 
    ADC #$0100
    TAX 
    SEP #$20
    DEC $1C
    BNE loc_01B875
    RTS 
}

code_01B8A3 {
    LDA $7F606C, X
    AND #$1F1F
    SEC 
    SBC #$0100
    ASL 
    ASL 
    ASL 
    STA $22
    LDA #$0010
    SEC 
    SBC $1F
    ASL 
    TAX 
    LDA $@binary_01B920, X
    BIT #$00FF
    BEQ loc_01B8D2
    STA $25
    XBA 
    AND #$00FF
    TAX 
    SEP #$20
    JSR $&code_01B8D3
    REP #$20

  loc_01B8D2:
    RTS 
}

code_01B8D3 {
    LDA #$7F
    STA $2A
    PHY 
    PHY 
    LDY #$5350
    STY $28
    PLY 
    JSR $&code_01B8EE
    LDY #$53B0
    STY $28
    PLY 
    PHY 
    JSR $&code_01B8EE
    PLY 
    RTS 
}

code_01B8EE {
    LDA #$04
    STA $2B

  loc_01B8F2:
    LDA $@binary_01B920+20, X
    CLC 
    ADC $22
    STA [$28], Y
    INY 
    INX 
    LDA $@binary_01B920+20, X
    CLC 
    ADC $23
    STA [$28], Y
    INY 
    INX 
    LDA $@binary_01B920+20, X
    CLC 
    ADC $25
    STA [$28], Y
    INY 
    INX 
    LDA $@binary_01B920+20, X
    STA [$28], Y
    INY 
    INX 
    DEC $2B
    BNE loc_01B8F2
    RTS 
}
---------------------------------------------

binary_01B920 [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
  #00   ;04
  #00   ;05
  #80   ;06
  #00   ;07
  #00   ;08
  #00   ;09
  #94   ;0A
  #20   ;0B
  #8C   ;0C
  #20   ;0D
  #98   ;0E
  #00   ;0F
  #84   ;10
  #00   ;11
  #90   ;12
  #20   ;13
  #A4   ;14
  #20   ;15
  #9C   ;16
  #20   ;17
  #00   ;18
  #00   ;19
  #88   ;1A
  #00   ;1B
  #A0   ;1C
  #20   ;1D
  #00   ;1E
  #00   ;1F
  #00   ;20
  #00   ;21
  #00   ;22
  #3E   ;23
  #08   ;24
  #00   ;25
  #01   ;26
  #3E   ;27
  #00   ;28
  #08   ;29
  #02   ;2A
  #3E   ;2B
  #08   ;2C
  #08   ;2D
  #03   ;2E
  #3E   ;2F
  #00   ;30
  #00   ;31
  #01   ;32
  #7E   ;33
  #08   ;34
  #00   ;35
  #00   ;36
  #7E   ;37
  #00   ;38
  #08   ;39
  #03   ;3A
  #7E   ;3B
  #08   ;3C
  #08   ;3D
  #02   ;3E
  #7E   ;3F
  #FE   ;40
  #00   ;41
  #00   ;42
  #3E   ;43
  #06   ;44
  #00   ;45
  #01   ;46
  #3E   ;47
  #FE   ;48
  #08   ;49
  #02   ;4A
  #3E   ;4B
  #06   ;4C
  #08   ;4D
  #03   ;4E
  #3E   ;4F
  #02   ;50
  #00   ;51
  #00   ;52
  #3E   ;53
  #0A   ;54
  #00   ;55
  #01   ;56
  #3E   ;57
  #02   ;58
  #08   ;59
  #02   ;5A
  #3E   ;5B
  #0A   ;5C
  #08   ;5D
  #03   ;5E
  #3E   ;5F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

code_01B980 {
    LDX #$6000
    JSL $@module_00_C708.code_004AC5
    JSR $&code_01B83D
    LDA #$01
    STA $16CD
    LDA #$80
    STA $VMAIN
    LDX #$6000
    STX $VMADDL
    LDX #$0000
    LDY #$00A0
    REP #$20

  loc_01B9A2:
    LDA $@bank15_tiles_efc0+100, X
    STA $VMDATAL
    INX 
    INX 
    DEY 
    BNE loc_01B9A2
    SEP #$20
    RTL 
}

code_01B9B1 {
    REP #$10
    SEP #$20
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    STZ $16CD
    JSR $&code_01BC41
    REP #$20
    LDA #$0000
    STA $28
    LDA #$0010
    STA $1C
    LDX #$0000
    LDY #$6000
    STY $55
    LDY #$006E
    LDA #$007F
    STA $57

  loc_01B9E0:
    PHY 
    PHX 
    LDA $7F6F00, X
    BEQ loc_01BA03
    BPL loc_01B9F1
    LDA #$003E
    STA $2B
    BRA loc_01B9F6

  loc_01B9F1:
    LDA #$003C
    STA $2B

  loc_01B9F6:
    LDA $7F6F00, X
    AND #$7FFF
    TAX 
    LDA [$55], Y
    JSR $&code_01BACB

  loc_01BA03:
    PLX 
    INX 
    INX 
    PLA 
    CLC 
    ADC #$0100
    TAY 
    DEC $1C
    BNE loc_01B9E0
    LDA #$0010
    STA $1C
    LDX #$0020

  loc_01BA18:
    PHY 
    PHX 
    LDA $7F6F00, X
    BEQ loc_01BA3B
    BPL loc_01BA29
    LDA #$003E
    STA $2B
    BRA loc_01BA2E

  loc_01BA29:
    LDA #$003C
    STA $2B

  loc_01BA2E:
    LDA $7F6F00, X
    AND #$7FFF
    TAX 
    LDA [$55], Y
    JSR $&code_01BACB

  loc_01BA3B:
    PLX 
    INX 
    INX 
    PLA 
    CLC 
    ADC #$0100
    TAY 
    DEC $1C
    BNE loc_01BA18
    SEP #$20
    JSR $&code_01BA6B
    REP #$20
    LDX #$0000
    LDA #$0000

  loc_01BA55:
    STA $7F6F00, X
    INX 
    INX 
    CPX #$0040
    BCC loc_01BA55
    SEP #$20
    LDA #$01
    STA $16CD
    JSR $&code_01BC5C
    RTL 
}

code_01BA6B {
    LDX $28
    CPX #$0000
    BEQ loc_01BABA
    LDA #$3C
    LDX #$0000

  loc_01BA77:
    JSL $@engine_core.code_000003
    PHA 
    AND #$03
    BNE loc_01BA9D
    LDA $@binary_01BABB, X
    STA $2E
    LDY #$0000
    LDA #$F0

  loc_01BA8B:
    LDA $1A01, Y
    CLC 
    ADC $2E
    STA $1A01, Y
    INY 
    INY 
    INY 
    INY 
    CPY $28
    BCC loc_01BA8B
    INX 

  loc_01BA9D:
    PLA 
    DEC 
    BNE loc_01BA77
    LDX #$0000
    LDA #$F0

  loc_01BAA6:
    STZ $1A00, X
    INX 
    STA $1A00, X
    INX 
    STZ $1A00, X
    INX 
    STZ $1A00, X
    INX 
    CPX $28
    BCC loc_01BAA6

  loc_01BABA:
    RTS 
}
---------------------------------------------

binary_01BABB [
  #FC   ;00
  #FC   ;01
  #06   ;02
  #02   ;03
  #FE   ;04
  #FE   ;05
  #03   ;06
  #01   ;07
  #FF   ;08
  #01   ;09
  #FF   ;0A
  #01   ;0B
  #00   ;0C
  #00   ;0D
  #00   ;0E
  #00   ;0F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Banks 2, 3 and 18".

code_01BACB {
    PHA 
    TXA 
    JSL $@engine_core.code_00180F
    PLA 
    AND #$1F1F
    ASL 
    ASL 
    ASL 
    STA $1F
    SEP #$20
    SEC 
    SBC #$28
    STA $1F
    LDA $20
    SEC 
    SBC #$08
    STA $20
    STZ $25
    LDX #$0000
    LDA #$05

  loc_01BAEF:
    PHA 
    LDA $12CE, X
    BNE loc_01BAF9
    LDA $25
    BEQ loc_01BB01

  loc_01BAF9:
    STA $25
    LDA $12CE, X
    JSR $&code_01BB17

  loc_01BB01:
    LDA $1F
    CLC 
    ADC #$08
    STA $1F
    PLA 
    CMP #$02
    BNE loc_01BB0F
    STA $25

  loc_01BB0F:
    INX 
    INX 
    DEC 
    BNE loc_01BAEF
    REP #$20
    RTS 
}

code_01BB17 {
    PHA 
    LDA $20
    CMP #$D9
    BCC loc_01BB22
    LDA #$D8
    STA $20

  loc_01BB22:
    LDY $28
    LDA $1F
    STA $1A00, Y
    LDA $20
    STA $1A01, Y
    PLA 
    STA $1A02, Y
    LDA $2B
    STA $1A03, Y
    INY 
    INY 
    INY 
    INY 
    STY $28
    RTS 
}

code_01BB3E {
    REP #$10
    SEP #$20
    LDA #$00
    PHA 
    PLB 
    LDX #$1200
    PHX 
    PLD 
    STZ $16CD
    JSR $&code_01BC41
    LDA #$3C
    STA $2B
    REP #$20
    LDA #$0000
    STA $28
    LDA #$0010
    STA $1C
    LDX #$0000
    LDY #$6000
    STY $55
    LDY #$006E
    LDA #$007F
    STA $57

  loc_01BB71:
    PHY 
    PHX 
    LDA $7F6F40, X
    AND #$00FF
    BEQ loc_01BB81
    LDA [$55], Y
    JSR $&code_01BBDC

  loc_01BB81:
    PLA 
    CLC 
    ADC #$0006
    TAX 
    PLA 
    CLC 
    ADC #$0100
    TAY 
    DEC $1C
    BNE loc_01BB71
    LDA #$0010
    STA $1C

  loc_01BB96:
    PHY 
    PHX 
    LDA $7F6F40, X
    AND #$00FF
    BEQ loc_01BBA6
    LDA [$55], Y
    JSR $&code_01BBDC

  loc_01BBA6:
    PLA 
    CLC 
    ADC #$0006
    TAX 
    PLA 
    CLC 
    ADC #$0100
    TAY 
    DEC $1C
    BNE loc_01BB96
    SEP #$20
    JSR $&code_01BA6B
    REP #$20
    LDX #$0000
    LDA #$0000

  loc_01BBC3:
    STA $7F6F40, X
    INX 
    INX 
    CPX #$00C0
    BCC loc_01BBC3
    SEP #$20
    JSR $&code_01B867
    JSR $&code_01BC5C
    LDA #$01
    STA $16CD
    RTL 
}

code_01BBDC {
    AND #$1F1F
    ASL 
    ASL 
    ASL 
    STA $1F
    AND #$00FF
    SEP #$20
    SEC 
    SBC #$20
    STA $1F
    LDA $20
    SEC 
    SBC #$08
    STA $20
    LDA #$06

  loc_01BBF7:
    PHA 
    PHX 
    LDA $7F6F40, X
    BEQ loc_01BC3C
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    SEP #$20
    LDA $@engine_core.binary_000E7F+182, X
    BEQ loc_01BC23
    CLC 
    ADC #$73
    STA $22
    LDA $20
    PHA 
    SEC 
    SBC #$08
    STA $20
    LDA $22
    JSR $&code_01BB17
    PLA 
    STA $20

  loc_01BC23:
    LDA $@engine_core.binary_000E7F+181, X
    AND #$7F
    JSR $&code_01BB17
    PLX 
    INX 
    LDA $1F
    CLC 
    ADC #$08
    STA $1F
    PLA 
    DEC 
    BNE loc_01BBF7
    REP #$20
    RTS 

  loc_01BC3C:
    PLX 
    PLA 
    REP #$20
    RTS 
}

code_01BC41 {
    JSL $@engine_core.code_000003
    LDA #$E0
    STA $CGADD
    LDX #$0000
    LDY #$0040

  loc_01BC50:
    LDA $@title_palette_bc77, X
    STA $CGDATA
    INX 
    DEY 
    BNE loc_01BC50
    RTS 
}

code_01BC5C {
    JSL $@engine_core.code_000003
    LDA #$F0
    STA $CGADD
    LDX #$0000
    LDY #$0020

  loc_01BC6B:
    LDA $@bank15_palette_b160, X
    STA $CGDATA
    INX 
    DEY 
    BNE loc_01BC6B
    RTS 
}