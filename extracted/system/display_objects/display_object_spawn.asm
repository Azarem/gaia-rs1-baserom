; Module (Phase 9, scripts/import/code-modules.mjs): display-object thunks, spawn and stack opcodes.
---------------------------------------------

?BANK 02

?INCLUDE 'bank02_tail'
?INCLUDE 'display_object_actor_ops'
?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_ops'
?INCLUDE 'display_object_sprites'
?INCLUDE 'display_objects'
?INCLUDE 'engine_core'

!party_record0_name_lo          0000
!party_record0_name_hi          0004
!party_record0_header_08_09     0008
!party_record0_character_id     000A
!party_record0_status_flags     000C
!party_record0_state_gate       0014
!party_record0_strength         0016
!party_record0_dexterity        0018
!party_record0_compassion       001C
!party_record0_charisma         001D
!S_display_object_array_ptr     8180

---------------------------------------------

; 4-byte thunk, `JSR $88C4` (rs1-baserom RUNBOOK.md, Script CALL targets)

Bank02_Thunk_8030 {
    JSR $&code_0108C4
    RTL 
}

---------------------------------------------
; 4-byte thunk, `JSR $891B` (rs1-baserom RUNBOOK.md, Script CALL targets)

Bank02_Thunk_8034 {
    JSR $&code_01091B
    RTL 
}
---------------------------------------------

binary_010038 {
    JSR $&code_0108C4
    RTL 
}

code_01003C {
    JSR $&code_01091B
    RTL 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.5 The $40 sub-table".

Bank02_Thunk_8040 {
    JSR $&display_object_actor_ops.code_012B07
    RTL 
}

Bank02_Thunk_8044 {
    JSR $&display_object_engine.code_0142B3
    RTL 
}

Bank02_Thunk_8048 {
    JSR $&display_object_actor_ops.code_012C5E
    RTL 
}
---------------------------------------------

binary_01004C {
    JSR $&display_object_engine.code_013D02
    RTL 
}

code_010050 {
    JSR $&display_object_engine.code_013D63
    RTL 
}

code_010054 {
    JSR $&display_object_engine.code_013E6D
    RTL 
}

code_010058 {
    JSR $&display_object_engine.code_013D63
    RTL 
}

code_01005C {
    JSR $&display_object_engine.code_013D63
    RTL 
}
---------------------------------------------

code_010060 {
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
    TXY 
    LDX #$8080
    LDA #$00
    JSR $&display_object_engine.code_014789
    PLX 
    JSR $&code_010186
    PLB 
    PLP 
    PLD 
    RTS 
}

code_010085 {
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
    LDX #$8080
    LDA #$FF
    STA $02
    LDA $01
    STA $03

  loc_0100A9:
    LDA $0000, X
    BNE loc_0100B4
    DEC $03
    BEQ loc_0100C6
    BRA loc_0100B8

  loc_0100B4:
    LDA $01
    STA $03

  loc_0100B8:
    INX 
    DEC $02
    BNE loc_0100A9
    LDA #$FF
    STA $80
    LDX #$0000
    BRA loc_01010A

  loc_0100C6:
    LDA #$FF
    SEC 
    SBC $02
    CMP $8080
    BEQ loc_0100D5
    BCC loc_0100D5
    STA $8080

  loc_0100D5:
    LDA $01
    REP #$20
    AND #$00FF
    PHA 
    TXA 
    INC 
    SEC 
    SBC $01, S
    TAX 
    STA $01, S
    SEP #$20
    LDA $01
    STA $02

  loc_0100EB:
    LDA $02
    STA $0000, X
    INX 
    DEC $02
    BNE loc_0100EB
    REP #$20
    PLA 
    SEC 
    SBC #$8080
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC #$8080
    TAX 
    SEP #$20

  loc_01010A:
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

code_010119 {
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
    STX $02
    TXA 
    SEC 
    SBC #$8080
    AND #$007F
    BNE loc_010174
    LDA $02
    SEC 
    SBC #$8080
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    SEP #$20
    STA $01
    REP #$20
    AND #$00FF
    TAX 
    SEP #$20
    LDA $&engine_core.binary_000033+4D, X
    STA $04
    BEQ loc_010174
    LDA $&engine_core.binary_000033+4D, X
    STA $05
    PHX 

  loc_010159:
    STZ $&engine_core.binary_000033+4D, X
    INX 
    DEC $05
    BNE loc_010159
    PLX 
    LDA $04

  loc_010164:
    DEX 
    LDA $&engine_core.binary_000033+4D, X
    SEC 
    SBC $04
    BEQ loc_010174
    BCC loc_010174
    STA $&engine_core.binary_000033+4D, X
    BRA loc_010164

  loc_010174:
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

Bank02_Thunk_8182 {
    JSR $&code_010186
    RTL 
}

code_010186 {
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
    ADC #$007F
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    JSR $&code_010085
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_Thunk_81AE {
    JSR $&code_0101B2
    RTL 
}

code_0101B2 {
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
    JSR $&code_010119
    PLB 
    PLP 
    PLD 
    RTS 
}

code_0101CC {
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
    LDX #$1000
    JSR $&code_010186
    STX $S_display_object_array_ptr
    LDY #$1000
    LDA #$00
    JSR $&display_object_engine.code_014789
    STZ $8184
    LDA #$E0
    STA $8186
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

binary_0101FC {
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
    LDX $S_display_object_array_ptr
    JSR $&code_0101B2
    STZ $S_display_object_array_ptr
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

code_list_01021E [
  &display_object_ops.Bank02_DisplayObject_PaletteA   ;00
  &display_object_ops.Bank02_DisplayObject_PaletteB   ;01
  &display_object_ops.Bank02_DisplayObject_AnimationTick   ;02
  &display_object_ops.Bank02_DisplayObject_MultiplyCounter   ;03
  &display_object_ops.Bank02_DisplayObject_MoveUp   ;04
  &display_object_ops.Bank02_DisplayObject_MoveDown   ;05
  &display_object_ops.Bank02_DisplayObject_MoveRight   ;06
  &display_object_ops.Bank02_DisplayObject_MoveLeft   ;07
  &display_object_ops.Bank02_DisplayObject_SetFrame   ;08
  &display_object_ops.Bank02_DisplayObject_Wait   ;09
  &display_object_ops.Bank02_DisplayObject_DrawSprite   ;0A
  &display_object_ops.Bank02_DisplayObject_QueueAnimation   ;0B
  &display_object_ops.Bank02_DisplayObject_BlitSprite   ;0C
  &display_object_ops.Bank02_DisplayObject_DetachChildren   ;0D
  &display_object_ops.Bank02_DisplayObject_LinkSprite   ;0E
  &display_object_ops.Bank02_DisplayObject_Nop1   ;0F
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorClearAndLoad   ;10
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorLoadA   ;11
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorLoadB   ;12
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorCopy   ;13
  &display_object_actor_ops.Bank02_DisplayObject_BlitA   ;14
  &display_object_actor_ops.Bank02_DisplayObject_BlitB   ;15
  &display_object_actor_ops.Bank02_DisplayObject_BlitC   ;16
  &display_object_actor_ops.Bank02_DisplayObject_BlitD   ;17
  &display_object_actor_ops.Bank02_DisplayObject_BlitACentered   ;18
  &display_object_actor_ops.Bank02_DisplayObject_BlitBCentered   ;19
  &display_object_actor_ops.Bank02_DisplayObject_BlitAMirrored   ;1A
  &display_object_actor_ops.Bank02_DisplayObject_BlitBMirrored   ;1B
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorHide   ;1C
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorRelease   ;1D
  &display_object_actor_ops.Bank02_DisplayObject_DescriptorRefresh   ;1E
  &display_object_actor_ops.Bank02_DisplayObject_VramTilemapUpload   ;1F
  &display_object_ops.Bank02_DisplayObject_ActorPaletteA   ;20
  &display_object_ops.Bank02_DisplayObject_Nop1   ;21
  &display_object_ops.Bank02_DisplayObject_Bank04Command   ;22
  &display_object_ops.Bank02_DisplayObject_ActorPaletteClear   ;23
  &display_object_actor_ops.Bank02_DisplayObject_ActorAnimA   ;24
  &display_object_actor_ops.Bank02_DisplayObject_ActorAnimB   ;25
  &display_object_ops.Bank02_DisplayObject_ActorAnimC   ;26
  &display_object_ops.Bank02_DisplayObject_ActorPaletteLoop   ;27
  &display_object_ops.Bank02_DisplayObject_Nop1   ;28
  &display_object_ops.Bank02_DisplayObject_Nop2   ;29
  &display_object_ops.Bank02_DisplayObject_ActorDraw   ;2A
  &display_object_ops.Bank02_DisplayObject_ActorHide   ;2B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;2C
  &display_object_ops.Bank02_DisplayObject_Nop2   ;2D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;2E
  &display_object_ops.Bank02_DisplayObject_Nop2   ;2F
  &display_object_ops.Bank02_DisplayObject_Nop1   ;30
  &display_object_ops.Bank02_DisplayObject_Nop1   ;31
  &display_object_ops.Bank02_DisplayObject_Nop1   ;32
  &display_object_ops.Bank02_DisplayObject_Nop1   ;33
  &display_object_ops.Bank02_DisplayObject_Nop1   ;34
  &display_object_ops.Bank02_DisplayObject_Nop1   ;35
  &display_object_ops.Bank02_DisplayObject_Nop1   ;36
  &display_object_ops.Bank02_DisplayObject_Nop1   ;37
  &display_object_ops.Bank02_DisplayObject_Nop1   ;38
  &display_object_ops.Bank02_DisplayObject_Nop1   ;39
  &display_object_ops.Bank02_DisplayObject_Nop1   ;3A
  &display_object_ops.Bank02_DisplayObject_SpawnChild   ;3B
  &display_object_ops.Bank02_DisplayObject_ShowAllNodes   ;3C
  &display_object_ops.Bank02_DisplayObject_ScrollCompare   ;3D
  &display_object_ops.Bank02_DisplayObject_HideUnlessSoleNode   ;3E
  &display_object_ops.Bank02_DisplayObject_FlushSpawnRequests   ;3F
  &display_object_ops.Bank02_DisplayObject_SpawnChildAliasFE   ;40
  &display_object_ops.Bank02_DisplayObject_SpawnCenteredChild   ;41
  &display_object_ops.Bank02_DisplayObject_SpawnFixedOffsetChild   ;42
  &display_object_ops.Bank02_DisplayObject_SpawnRectangleChildren   ;43
  &display_object_ops.Bank02_DisplayObject_ClassGate   ;44
  &display_object_ops.Bank02_DisplayObject_Nop1   ;45
  &display_object_ops.Bank02_DisplayObject_Nop1   ;46
  &display_object_ops.Bank02_DisplayObject_Nop1   ;47
  &display_object_ops.Bank02_DisplayObject_Nop1   ;48
  &display_object_ops.Bank02_DisplayObject_Nop1   ;49
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4A
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4C
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4E
  &display_object_ops.Bank02_DisplayObject_Nop1   ;4F
  &display_object_ops.Bank02_DisplayObject_CallSubScript9C7D   ;50
  &display_object_ops.Bank02_DisplayObject_Nop1   ;51
  &display_object_ops.Bank02_DisplayObject_Nop1   ;52
  &display_object_ops.Bank02_DisplayObject_Nop1   ;53
  &display_object_ops.Bank02_DisplayObject_Nop1   ;54
  &display_object_ops.Bank02_DisplayObject_Nop1   ;55
  &display_object_ops.Bank02_DisplayObject_Nop1   ;56
  &display_object_ops.Bank02_DisplayObject_Nop1   ;57
  &display_object_ops.Bank02_DisplayObject_Nop1   ;58
  &display_object_ops.Bank02_DisplayObject_Nop1   ;59
  &display_object_ops.Bank02_DisplayObject_Nop1   ;5A
  &display_object_ops.Bank02_DisplayObject_Nop1   ;5B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;5C
  &display_object_ops.Bank02_DisplayObject_Nop1   ;5D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;5E
  &display_object_ops.Bank02_DisplayObject_CallSubScript9CB3   ;5F
  &display_object_ops.Bank02_DisplayObject_Nop1   ;60
  &display_object_ops.Bank02_DisplayObject_Nop1   ;61
  &display_object_ops.Bank02_DisplayObject_Nop1   ;62
  &display_object_ops.Bank02_DisplayObject_Nop1   ;63
  &display_object_ops.Bank02_DisplayObject_Nop1   ;64
  &display_object_ops.Bank02_DisplayObject_Nop1   ;65
  &display_object_ops.Bank02_DisplayObject_Nop1   ;66
  &display_object_ops.Bank02_DisplayObject_Nop1   ;67
  &display_object_ops.Bank02_DisplayObject_Nop1   ;68
  &display_object_ops.Bank02_DisplayObject_Nop1   ;69
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6A
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6C
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6E
  &display_object_ops.Bank02_DisplayObject_Nop1   ;6F
  &display_object_ops.Bank02_DisplayObject_ScaledBusyCounter   ;70
  &display_object_ops.Bank02_DisplayObject_Class2CallC579_11   ;71
  &display_object_ops.Bank02_DisplayObject_Class2CallC579_12   ;72
  &display_object_ops.Bank02_DisplayObject_Class2CallC579_00   ;73
  &display_object_ops.Bank02_DisplayObject_TwoPhasePaletteOp   ;74
  &display_object_ops.Bank02_DisplayObject_TwoPhasePaletteOpB   ;75
  &display_object_ops.Bank02_DisplayObject_SetFixedColor   ;76
  &display_object_ops.Bank02_DisplayObject_AdjustBrightness   ;77
  &display_object_ops.Bank02_DisplayObject_ResetFixedColor   ;78
  &display_object_ops.Bank02_DisplayObject_Nop2   ;79
  &display_object_actor_ops.Bank02_DisplayObject_TimedEffectA6   ;7A
  &display_object_actor_ops.Bank02_DisplayObject_TimedEffectA7   ;7B
  &display_object_ops.Bank02_DisplayObject_TimedSpawnLoop   ;7C
  &display_object_ops.Bank02_DisplayObject_Busy1   ;7D
  &display_object_ops.Bank02_DisplayObject_BusyArg   ;7E
  &display_object_ops.Bank02_DisplayObject_Busy2   ;7F
  &display_object_ops.Bank02_DisplayObject_DisplayDataCall   ;80
  &display_object_ops.Bank02_DisplayObject_Class2CallC55B   ;81
  &display_object_ops.Bank02_DisplayObject_Class2CallC560   ;82
  &display_object_ops.Bank02_DisplayObject_ToggleClass2Flag   ;83
  &display_object_ops.Bank02_DisplayObject_Nop1   ;84
  &display_object_ops.Bank02_DisplayObject_Nop1   ;85
  &display_object_ops.Bank02_DisplayObject_Nop1   ;86
  &display_object_ops.Bank02_DisplayObject_Nop1   ;87
  &display_object_ops.Bank02_DisplayObject_Nop1   ;88
  &display_object_ops.Bank02_DisplayObject_Nop1   ;89
  &display_object_ops.Bank02_DisplayObject_Nop1   ;8A
  &display_object_ops.Bank02_DisplayObject_Nop1   ;8B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;8C
  &display_object_ops.Bank02_DisplayObject_Nop1   ;8D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;8E
  &display_object_ops.Bank02_DisplayObject_TimedToggleA4   ;8F
  &display_object_ops.Bank02_DisplayObject_OpenSpriteWindow   ;90
  &display_object_ops.Bank02_DisplayObject_CloseSpriteWindow   ;91
  &display_object_ops.Bank02_DisplayObject_WindowLayoutParams   ;92
  &display_object_ops.Bank02_DisplayObject_Nop1   ;93
  &display_object_ops.Bank02_DisplayObject_Nop1   ;94
  &display_object_ops.Bank02_DisplayObject_Nop1   ;95
  &display_object_ops.Bank02_DisplayObject_Nop1   ;96
  &display_object_ops.Bank02_DisplayObject_Nop1   ;97
  &display_object_ops.Bank02_DisplayObject_Nop1   ;98
  &display_object_ops.Bank02_DisplayObject_Nop1   ;99
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9A
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9B
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9C
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9D
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9E
  &display_object_ops.Bank02_DisplayObject_Nop1   ;9F
  &display_object_actor_ops.Bank02_DisplayObject_ActorCallF510   ;A0
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A1
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A2
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A3
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A4
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A5
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A6
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A7
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A8
  &display_object_ops.Bank02_DisplayObject_Nop1   ;A9
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AA
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AB
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AD
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AE
  &display_object_ops.Bank02_DisplayObject_Nop1   ;AF
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B0
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B1
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B2
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B3
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B4
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B5
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B6
  &display_object_ops.Bank02_DisplayObject_Nop1   ;B7
  &display_object_ops.Bank02_DisplayObject_ActorCallD7AF   ;B8
  &display_object_ops.Bank02_DisplayObject_TimedActorCallD832   ;B9
  &display_object_ops.Bank02_DisplayObject_ActorCallD8F2   ;BA
  &display_object_ops.Bank02_DisplayObject_ActorCallDC04   ;BB
  &display_object_ops.Bank02_DisplayObject_Nop1   ;BC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;BD
  &display_object_ops.Bank02_DisplayObject_Nop1   ;BE
  &display_object_ops.Bank02_DisplayObject_Nop1   ;BF
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C0
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C1
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C2
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C3
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollYAdd   ;C4
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollXSub   ;C5
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollYSub   ;C6
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollXAdd   ;C7
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C8
  &display_object_ops.Bank02_DisplayObject_Nop1   ;C9
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CA
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CB
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CD
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CE
  &display_object_ops.Bank02_DisplayObject_Nop1   ;CF
  &display_object_ops.Bank02_DisplayObject_Spawn6Children   ;D0
  &display_object_ops.Bank02_DisplayObject_Spawn32Children   ;D1
  &display_object_ops.Bank02_DisplayObject_Spawn6Or1Child   ;D2
  &display_object_ops.Bank02_DisplayObject_Spawn16Children   ;D3
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollYAddGated   ;D4
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollXSubGated   ;D5
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollYSubGated   ;D6
  &display_object_actor_ops.Bank02_DisplayObject_BG1ScrollXAddGated   ;D7
  &display_object_actor_ops.Bank02_DisplayObject_Bank09TwoWordCall   ;D8
  &display_object_actor_ops.Bank02_DisplayObject_FadeOut   ;D9
  &display_object_actor_ops.Bank02_DisplayObject_FadeIn   ;DA
  &display_object_actor_ops.Bank02_DisplayObject_TileRowUpload_819A   ;DB
  &display_object_actor_ops.Bank02_DisplayObject_TileRowUpload_819C   ;DC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;DD
  &display_object_actor_ops.Bank02_DisplayObject_TimedAlternateGatedYScroll   ;DE
  &display_object_actor_ops.Bank02_DisplayObject_TimedAlternateYScroll   ;DF
  &display_object_ops.Bank02_DisplayObject_Class4TimedActorSequence   ;E0
  &display_object_ops.Bank02_DisplayObject_Nop1   ;E1
  &display_object_ops.Bank02_DisplayObject_CommitBuffer   ;E2
  &display_object_ops.Bank02_DisplayObject_CommitBufferHelper   ;E3
  &display_object_ops.Bank02_DisplayObject_BufferCallE44E   ;E4
  &display_object_ops.Bank02_DisplayObject_BufferCallE4B1   ;E5
  &display_object_ops.Bank02_DisplayObject_BufferCallE46F   ;E6
  &display_object_ops.Bank02_DisplayObject_BufferCallE490   ;E7
  &display_object_ops.Bank02_DisplayObject_BufferCallE4D2   ;E8
  &display_object_ops.Bank02_DisplayObject_BufferCallE506   ;E9
  &display_object_ops.Bank02_DisplayObject_BufferCallE53A   ;EA
  &display_object_ops.Bank02_DisplayObject_BufferCallE56E   ;EB
  &display_object_ops.Bank02_DisplayObject_Nop1   ;EC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;ED
  &display_object_ops.Bank02_DisplayObject_FinalizeBuffer   ;EE
  &display_object_ops.Bank02_DisplayObject_TimedPlusMinus4Adjustment   ;EF
  &display_object_ops.Bank02_DisplayObject_CallSelector   ;F0
  &display_object_ops.Bank02_DisplayObject_ReturnFromSelector   ;F1
  &display_object_ops.Bank02_DisplayObject_PushNodePosition   ;F2
  &display_object_ops.Bank02_DisplayObject_PopNodePosition   ;F3
  &display_object_ops.Bank02_DisplayObject_RepeatStart   ;F4
  &display_object_ops.Bank02_DisplayObject_RepeatEnd   ;F5
  &display_object_ops.Bank02_DisplayObject_PushReturnAndContinue   ;F6
  &display_object_ops.Bank02_DisplayObject_LoopToFrame1C   ;F7
  &display_object_ops.Bank02_DisplayObject_WaitForChildren   ;F8
  &display_object_ops.Bank02_DisplayObject_TailJump   ;F9
  &display_object_ops.Bank02_DisplayObject_CallSubScript   ;FA
  &display_object_ops.Bank02_DisplayObject_PopCallFrame   ;FB
  &display_object_ops.Bank02_DisplayObject_WaitOnAB02   ;FC
  &display_object_ops.Bank02_DisplayObject_Nop1   ;FD
  &display_object_ops.Bank02_DisplayObject_SpawnChildAliasFE   ;FE
  &display_object_ops.Bank02_DisplayObject_EndFreeNode   ;FF
]
---------------------------------------------

; Discussed in docs/reference/rs1-bank02-display-object-opcodes.md "Detailed range map: $895C-$AA30"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $40-$FF"; rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class"; docs/reference/rs1-bank02-display-object-opcodes.md "Opcode table: $00-$3F".

code_01041E {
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
    LDX $&engine_core.Bank00_Init_813E+42
    LDA #$40
    XBA 
    LDA #$40
    XBA 
    JSR $&display_object_engine.code_0144C4
    CPX #$0000
    BEQ loc_010440
    LDA #$01
    STA $party_record0_name_lo, X

  loc_010440:
    PLP 
    PLD 
    RTS 
}

code_010443 {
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
    STX $01
    LDA $party_record0_status_flags, X
    STA $05
    REP #$20
    LDA $party_record0_character_id, X
    STA $03
    BEQ loc_010481
    LDY #$0000
    LDA [$03], Y
    AND #$00FF
    ASL 
    TAX 
    JSR ($&code_list_01021E, X)
    TXA 
    LDX $01
    STA $party_record0_character_id, X
    CMP #$0000
    BNE loc_010481
    JSR $&code_0104E2
    LDA #$0000

  loc_010481:
    PHA 
    XBA 
    ORA $01, S
    PLX 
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

code_010492 {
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
    LDA #$40
    STA $01
    STZ $04
    LDX $&engine_core.Bank00_Init_813E+42

  loc_0104AB:
    STX $02
    LDA $party_record0_name_lo, X
    BEQ loc_0104C9
    LDA $0003, X
    BNE loc_0104C5
    LDA $0001, X
    AND #$08
    BNE loc_0104C5
    JSR $&code_010443
    CMP #$00
    BEQ loc_0104C7

  loc_0104C5:
    INC $04

  loc_0104C7:
    LDX $02

  loc_0104C9:
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_0104AB
    LDA $04
    STA $04, S
    PLA 
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0104E2 {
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

  loc_0104F8:
    LDY $0014, X
    BEQ loc_010505
    TYX 
    JSR $&code_0104E2
    LDX $01
    BRA loc_0104F8

  loc_010505:
    LDY $0018, X
    BEQ loc_010510
    LDA $0016, X
    STA $0016, Y

  loc_010510:
    LDY $0016, X
    BEQ loc_010529
    TXA 
    CMP $0018, Y
    BEQ loc_010523
    LDA $0018, X
    STA $0014, Y
    BRA loc_010529

  loc_010523:
    LDA $0018, X
    STA $0018, Y

  loc_010529:
    SEP #$20

  loc_01052B:
    LDA $0002, X
    BEQ loc_010539
    JSR $&code_010443
    LDX $01
    CMP #$00
    BNE loc_01052B

  loc_010539:
    LDY $0012, X
    TYX 
    JSR $&display_object_sprites.code_016973
    LDX $01
    LDY #$0040
    LDA #$00
    JSR $&display_object_engine.code_014789
    PLB 
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_010552 {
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
    XBA 
    STA $08
    XBA 
    REP #$20
    STX $04
    STY $02
    JSR $&code_01041E
    TXA 
    BEQ loc_0105DC
    STX $06
    SEP #$20
    LDA $01
    STA $party_record0_status_flags, X
    REP #$20
    LDA $02
    STA $party_record0_character_id, X
    JSR $&display_object_sprites.code_016957
    TXA 
    LDX $06
    STA $0012, X
    LDY $04
    BEQ loc_0105CC
    LDA $party_record0_state_gate, Y
    STA $party_record0_dexterity, X
    BEQ loc_0105A0
    TAY 
    TXA 
    STA $party_record0_strength, Y
    LDY $04

  loc_0105A0:
    TYA 
    STA $party_record0_strength, X
    TXA 
    STA $party_record0_state_gate, Y
    PHX 
    TXA 
    TYX 
    TAY 
    LDA #$0012
    JSR $&display_object_engine.code_0147EC
    PLX 
    SEP #$20
    LDA $01
    STA $party_record0_status_flags, X
    STZ $0002, X
    STZ $0003, X
    STZ $0001, X
    REP #$20
    LDA $02
    STA $party_record0_character_id, X
    BRA loc_0105DC

  loc_0105CC:
    LDA $08
    JSR $&code_010650
    LDA $0010, X
    BNE loc_0105DC
    JSR $&code_0104E2
    LDX #$0000

  loc_0105DC:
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

code_0105E8 {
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
    STX $01
    STY $03
    TYX 
    JSR $&bank02_tail.Bank02_FarCall_F492
    PHY 
    PHX 
    TXA 
    LDX $01
    AND #$00FF
    ASL 
    ASL 
    ASL 
    STA $party_record0_name_hi, X
    PLA 
    XBA 
    AND #$00FF
    ASL 
    ASL 
    ASL 
    STA $0006, X
    SEP #$20
    PLA 
    ASL 
    ASL 
    ASL 
    STA $party_record0_header_08_09, X
    PLA 
    ASL 
    ASL 
    ASL 
    STA $0009, X
    STZ $000D, X
    REP #$20
    AND #$00FF
    LSR 
    CLC 
    ADC $0006, X
    STA $0006, X
    LDA $party_record0_header_08_09, X
    AND #$00FF
    LSR 
    CLC 
    ADC $party_record0_name_hi, X
    STA $party_record0_name_hi, X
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

code_010650 {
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
    STA $05
    STX $01
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    STX $03
    TXY 
    LDX $01
    JSR $&code_0105E8
    LDX $03
    JSR $&display_object_engine.code_013B78
    TXA 
    BNE loc_010687
    LDA $05
    AND #$00FF
    BNE loc_010681
    LDA $&engine_core.Bank00_Init_813E+44
    BNE loc_010687

  loc_010681:
    LDX $03
    JSR $&display_object_engine.Bank02_FarCall_E939
    TXA 

  loc_010687:
    LDX $01
    STA $0010, X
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

code_010698 {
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
    LDY $party_record0_strength, X
    BNE loc_0106B5
    LDY $0012, X
    INX 
    INY 
    LDA #$000F
    JSR $&display_object_engine.code_0147EC
    BRA loc_0106C4

  loc_0106B5:
    LDA $0012, X
    TAX 
    LDA $0012, Y
    TXY 
    TAX 
    LDA #$0010
    JSR $&display_object_engine.code_0147EC

  loc_0106C4:
    PLX 
    LDY $0010, X
    LDA $party_record0_name_lo, Y
    CMP #$0004
    BNE loc_0106DC
    LDY $0012, X
    LDA $0001, Y
    ORA #$0010
    STA $0001, Y

  loc_0106DC:
    PLP 
    PLD 
    RTS 
}

code_0106DF {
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
    XBA 
    STA $01
    XBA 
    TXY 
    LDX #$0000
    JSR $&code_010552
    CPX #$0000
    BEQ loc_010709
    STX $02
    JSR $&code_010698
    LDX $02

  loc_010709:
    PLB 
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_010712 {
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
    XBA 
    STA $01
    XBA 
    REP #$20
    AND #$00FF
    CLC 
    ADC #$0100
    ASL 
    TAX 
    LDA $@display_objects.display_object_pointers, X
    TAX 
    SEP #$20
    LDA $01
    XBA 
    LDA #$1E
    JSR $&code_0106DF
    PLB 
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01074A {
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
    XBA 
    STA $01
    XBA 
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    LDA $@display_objects.display_object_pointers, X
    TAX 
    SEP #$20
    LDA $01
    XBA 
    LDA #$1E
    JSR $&code_0106DF
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_010776 {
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
    LDA #$20
    STA $01
    LDX #$0000

  loc_010789:
    LDA $&engine_core.Bank00_EntryJumps, X
    BEQ loc_01079A
    PHX 
    XBA 
    LDA #$20
    SEC 
    SBC $01
    XBA 
    JSR $&code_01074A
    PLX 

  loc_01079A:
    CLC 
    REP #$20
    TXA 
    ADC #$0001
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010789
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0107AE {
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
    XBA 
    JSR $&bank02_tail.Bank02_FarCall_F4C7
    JSR $&display_object_engine.Bank02_FarCall_E939
    CPX #$0000
    BEQ loc_0107EB
    LDA $01
    CMP #$FD
    BCC loc_0107EB
    BEQ loc_0107E2
    CMP #$FE
    BEQ loc_0107DB
    LDA #$01
    JSR $&display_object_engine.Bank02_FarCall_EB19
    BRA loc_0107EB

  loc_0107DB:
    LDA #$01
    JSR $&display_object_engine.Bank02_FarCall_EAF1
    BRA loc_0107EB

  loc_0107E2:
    LDA #$04
    SEC 
    SBC $party_record0_dexterity, X
    JSR $&display_object_engine.Bank02_FarCall_EB19

  loc_0107EB:
    JSR $&display_object_engine.code_013227
    STA $01, S
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0107F4 {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    TCD 
    PLA 
    PHX 
    SEP #$20
    LDA #$20
    STA $01
    LDX #$0000

  loc_010806:
    LDA $&engine_core.Bank00_EntryJumps, X
    BEQ loc_010817
    PHX 
    XBA 
    LDA #$20
    SEC 
    SBC $01
    XBA 
    JSR $&code_0107AE
    PLX 

  loc_010817:
    CLC 
    REP #$20
    TXA 
    ADC #$0001
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010806
    JSR $&code_0108A0
    LDX #$8000
    LDY #$0020
    LDA #$00
    JSR $&display_object_engine.code_014789
    STA $02, S
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_01083A {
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
    STA $02
    STZ $03
    LDA #$40
    STA $01
    LDX $&engine_core.Bank00_Init_813E+42

  loc_010851:
    LDA $0003, X
    BEQ loc_010858
    INC $03

  loc_010858:
    LDA $0001, X
    AND #$08
    BEQ loc_010861
    INC $03

  loc_010861:
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_010851
    LDA $03
    CMP $02
    BNE loc_010898
    JSR $&display_object_sprites.code_017197
    LDA #$40
    STA $01
    LDX $&engine_core.Bank00_Init_813E+42

  loc_01087F:
    LDA $0003, X
    BEQ loc_010887
    DEC $0003, X

  loc_010887:
    CLC 
    REP #$20
    TXA 
    ADC #$0040
    TAX 
    SEP #$20
    DEC $01
    BNE loc_01087F
    JSR $&display_object_engine.code_013D02

  loc_010898:
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

code_0108A0 {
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

  loc_0108B3:
    JSR $&code_01083A
    JSR $&code_010492
    CMP #$00
    BNE loc_0108B3
    JSR $&display_object_engine.code_013D02
    PLB 
    PLP 
    PLD 
    RTS 
}

code_0108C4 {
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
    LDA #$02
    TSB $8020
    LDA #$00
    STA $0016CD
    JSR $&display_object_engine.code_013C1C
    JSR $&display_object_engine.code_016895
    JSR $&code_010776
    JSR $&code_0108A0
    JSR $&display_object_engine.code_013D02
    JSR $&code_0107F4
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_engine.Bank02_FarCall_DC71
    JSR $&display_object_engine.Bank02_FarCall_DF00
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_sprites.code_01691C
    JSR $&display_object_engine.code_013C51
    LDA #$01
    STA $0016CD
    LDA #$02
    TRB $8020
    PLB 
    PLP 
    PLD 
    RTS 
}

code_01091B {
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
    LDA #$02
    STA $0016CD
    JSR $&display_object_engine.code_013C1C
    JSR $&display_object_engine.code_016895
    JSR $&code_010776
    JSR $&code_0108A0
    JSR $&display_object_engine.code_013D02
    JSR $&code_0107F4
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_engine.code_013D02
    JSR $&display_object_sprites.code_01691C
    JSR $&display_object_engine.code_013C51
    LDA #$01
    STA $0016CD
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushByte {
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
    PHA 
    LDA $party_record0_charisma, X
    INC 
    STA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    SEP #$20
    PLA 
    STA $party_record0_charisma, Y
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopByte {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDA $party_record0_charisma, X
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    SEP #$20
    LDA $party_record0_charisma, Y
    DEC $party_record0_charisma, X
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PushWord {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    PHA 
    SEP #$20
    LDA $party_record0_charisma, X
    INC 
    INC 
    STA $party_record0_charisma, X
    REP #$20
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    PLA 
    STA $party_record0_compassion, Y
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_PopWord {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDA $party_record0_charisma, X
    AND #$00FF
    PHX 
    CLC 
    ADC $01, S
    TAY 
    PLA 
    LDA $party_record0_compassion, Y
    TAY 
    SEP #$20
    LDA $party_record0_charisma, X
    DEC 
    DEC 
    STA $party_record0_charisma, X
    REP #$20
    TYA 
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SetNodeXYFromAux {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $0010, X
    LDA $party_record0_header_08_09, Y
    AND #$00FF
    LSR 
    CLC 
    ADC $party_record0_name_hi, Y
    STA $party_record0_name_hi, X
    LDA $0009, Y
    AND #$00FF
    LSR 
    CLC 
    ADC $0006, Y
    STA $0006, X
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_CopyNodeXYFromDescriptor {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $0012, X
    LDA $party_record0_name_hi, Y
    STA $party_record0_name_hi, X
    LDA $0006, Y
    STA $0006, X
    PLP 
    PLD 
    RTS 
}

Bank02_DisplayObject_SetAuxXYFromNode {
    PHD 
    PHP 
    REP #$20
    PHA 
    TSC 
    INC 
    INC 
    TCD 
    PLA 
    LDY $0010, X
    LDA $party_record0_header_08_09, X
    AND #$00FF
    LSR 
    SEC 
    SBC $party_record0_name_hi, X
    EOR #$FFFF
    INC 
    STA $party_record0_name_hi, Y
    LDA $0009, X
    AND #$00FF
    LSR 
    SEC 
    SBC $0006, X
    EOR #$FFFF
    STA $0006, Y
    PLP 
    PLD 
    RTS 
}