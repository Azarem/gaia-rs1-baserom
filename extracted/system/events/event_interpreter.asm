; Module (Phase 9, scripts/import/code-modules.mjs): EventExecute_Dispatch and the EventOp_* handlers.
---------------------------------------------

?BANK 00

?INCLUDE 'engine_core'
?INCLUDE 'event_scripts'

!party_record0_name_lo          0000
!script_call_stub               16B2
!WRMPYA                         4202
!WRMPYB                         4203
!RDMPYL                         4216
!RDMPYH                         4217

---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_005D7C {
    STZ $1D
    ASL 
    ROL $1D
    STA $1C
    LDX $1C
    LDA $@event_scripts.event_script_table, X
    STA $6F
    LDA $@event_scripts.event_script_table+1, X
    STA $70
    LDA #$1D
    STA $71
    LDA #$1D
    STA $1648
    STA $6B
    LDX #$165A
    STX $1658

  EventInterpreter_Step:
    LDA $6F
    STA $7F5800
    LDA $70
    STA $7F5801
    LDA [$6F]
    AND #$1F
    CMP #$1F
    BNE loc_005DB7
    RTS 

  loc_005DB7:
    ASL 
    STA $1C
    STZ $1D
    LDX $1C
    JMP ($&binary_005DCF, X)
}

EventExecute_Dispatch {
    LDA [$6F]
    AND #$1F
    ASL 
    STA $1C
    STZ $1D
    LDX $1C
    JMP ($&binary_006018, X)
}
---------------------------------------------

binary_005DCF [
  &EventInterpreter_CopyOpcode   ;00
  &EventOp_01_SetExecuteFlag   ;01
  &EventOp_02_JumpScript   ;02
  &EventOp_03_CallScript   ;03
  &EventOp_04_SetOperandBank   ;04
  &EventOp_05_CallScriptLocal   ;05
  &EventOp_06_ReturnScript   ;06
  &EventInterpreter_IncrementOpcode   ;07
  &EventInterpreter_IncrementOpcode   ;08
  &EventOp_09_JumpScriptTable   ;09
  &EventOp_0A_CopyBlock   ;0A
  &EventOp_0B_MirrorLowToHigh   ;0B
  &EventOp_0C_MirrorHighToLow   ;0C
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.11 Runtime memory: the record-1 stat block (formerly the battle counter)"; rs1-baserom RUNBOOK.md "Work-RAM calls: one stub and two misreads"; rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class"; rs1-baserom RUNBOOK.md "5.34 Bank $1D event/battle data and the dialogue pool".

EventOp_0B_MirrorLowToHigh {
    JSR $&code_0064CE
    LDA [$6F]
    STA $69
    JSR $&code_0064CE
    LDA #$13
    STA $6A
    REP #$20
    LDA ($69)
    TAX 
    SEP #$20
    LDA #$80
    STA $22

  loc_005E02:
    LDA $7F0000, X
    STA $7F0080, X
    INX 
    DEC $22
    BNE loc_005E02
    JMP $&EventInterpreter_Step
}

EventOp_0C_MirrorHighToLow {
    JSR $&code_0064CE
    LDA [$6F]
    STA $69
    JSR $&code_0064CE
    LDA #$13
    STA $6A
    REP #$20
    LDA ($69)
    TAX 
    SEP #$20
    LDA #$80
    STA $22

  loc_005E2B:
    LDA $7F0080, X
    STA $7F0000, X
    INX 
    DEC $22
    BNE loc_005E2B
    JMP $&EventInterpreter_Step
}

EventInterpreter_IncrementOpcode {
    LDA [$6F]
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    INC 
    STA $22
    LDA [$6F]
    AND #$1F
    STA $23
    JSR $&code_0064CE
    LDA [$6F]
    STA $69
    LDA #$13
    STA $6A
    JSR $&code_0064CE
    LDA $1648
    STA $6B
    LDA $23
    CMP #$08
    BEQ loc_005E8C
    LDA [$69]
    INC 
    STA [$69]
    BNE loc_005EB7
    DEC $22
    BEQ loc_005EB7
    LDX $69
    INX 
    STX $69
    LDA [$69]
    INC 
    STA [$69]
    BNE loc_005EB7
    DEC $22
    BEQ loc_005EB7
    LDX $69
    INX 
    STX $69
    LDA [$69]
    INC 
    STA [$69]
    BRA loc_005EB7

  loc_005E8C:
    LDA [$69]
    DEC 
    STA [$69]
    CMP #$FF
    BNE loc_005EB7
    DEC $22
    BEQ loc_005EB7
    LDX $69
    INX 
    STX $69
    LDA [$69]
    DEC 
    STA [$69]
    CMP #$FF
    BNE loc_005EB7
    DEC $22
    BEQ loc_005EB7
    LDX $69
    INX 
    STX $69
    LDA [$69]
    DEC 
    STA [$69]
    BRA loc_005EB7

  loc_005EB7:
    JMP $&EventInterpreter_Step
}

EventOp_0A_CopyBlock {
    LDA #$00
    STA $164D
    LDA [$6F]
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    STA $22
    CMP #$03
    BCC loc_005EE6
    JSR $&code_0064CE
    LDA [$6F]
    STA $69
    JSR $&code_0064CE
    LDA #$13
    STA $6A
    REP #$20
    LDA [$69]
    STA $1649
    SEP #$20
    BRA loc_005EF5

  loc_005EE6:
    JSR $&code_0064CE
    REP #$20
    LDA [$6F]
    STA $1649
    SEP #$20
    JSR $&code_0064D5

  loc_005EF5:
    LDA #$7F
    STA $164B
    LDA $22
    STA $164C
    JMP $&EventExecute_Dispatch
}

EventInterpreter_CopyOpcode {
    LDA #$00
    STA $164D
    LDA [$6F]
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    STA $22
    JSR $&code_0064CE
    LDA [$6F]
    STA $69
    JSR $&code_0064CE
    LDA #$13
    STA $6A
    LDA $22
    CMP #$03
    BCC loc_005F3A
    CMP #$05
    BCS loc_005F33
    REP #$20
    LDA [$69]
    STA $69
    SEP #$20
    BRA loc_005F3A

  loc_005F33:
    LDA [$6F]
    STA $6A
    JSR $&code_0064CE

  loc_005F3A:
    STZ $164B
    LDX $69
    STX $1649
    LDA $22
    STA $164C
    JMP $&EventExecute_Dispatch
}

EventOp_01_SetExecuteFlag {
    LDA #$01
    STA $164D
    JMP $&EventExecute_Entry_00
}

EventOp_09_JumpScriptTable {
    JSR $&code_0064CE
    LDA [$6F]
    STA $22
    JSR $&code_0064CE
    LDA #$13
    STA $23
    LDA #$1D
    STA $24
    REP #$20
    LDA [$22]
    STA $22
    SEP #$20
    BRA loc_005F7C
}

EventOp_05_CallScriptLocal {
    JSR $&code_0064CE
    REP #$20
    LDA [$6F]
    STA $22
    SEP #$20
    JSR $&code_0064D5

  loc_005F7C:
    LDA $1658
    STA $69
    LDA $1659
    STA $6A
    STZ $6B
    LDA $6F
    STA [$69]
    LDX $69
    INX 
    STX $69
    LDA $70
    STA [$69]
    LDX $69
    INX 
    STX $69
    LDA $69
    STA $1658
    LDA $6A
    STA $1659
    LDX $22
    STX $6F
    JMP $&EventInterpreter_Step
}

EventOp_06_ReturnScript {
    STZ $6B
    LDX $1658
    DEX 
    STX $69
    LDA [$69]
    STA $70
    DEX 
    STX $69
    LDA [$69]
    STA $6F
    LDX $69
    STX $1658
    JMP $&EventInterpreter_Step
}

EventOp_02_JumpScript {
    JSR $&code_0064CE
    REP #$20
    LDA [$6F]
    STA $6F
    SEP #$20
    JMP $&EventInterpreter_Step
}

EventOp_03_CallScript {
    JSR $&code_0064CE
    REP #$20
    LDA [$6F]
    STA $16B3
    SEP #$20
    JSR $&code_0064D5
    LDA [$6F]
    STA $16B5
    JSR $&code_0064CE
    LDA #$22
    STA $script_call_stub
    LDA #$60
    STA $16B6
    PHP 
    PHB 
    PHD 
    PHA 
    PHX 
    PHY 
    JSR $script_call_stub
    PLY 
    PLX 
    PLA 
    PLD 
    PLB 
    PLP 
    JMP $&Bank00_Thunk_E007
}

Bank00_Thunk_E007 {
    JMP $&EventInterpreter_Step
}

EventOp_04_SetOperandBank {
    JSR $&code_0064CE
    LDA [$6F]
    STA $1648
    JSR $&code_0064CE
    JMP $&EventInterpreter_Step
}
---------------------------------------------

binary_006018 [
  &EventExecute_Entry_00   ;00
  &EventExecute_Entry_01   ;01
  &EventExecute_Entry_02   ;02
  &EventExecute_Entry_03   ;03
  &EventExecute_Entry_04   ;04
  &EventExecute_Entry_05   ;05
  &EventExecute_Entry_06   ;06
  &EventExecute_Entry_07   ;07
  &EventExecute_Entry_08   ;08
  &EventExecute_Entry_09   ;09
  &EventExecute_Entry_10   ;0A
  &EventExecute_Entry_11   ;0B
  &EventExecute_Default   ;0C
  &EventExecute_Default   ;0D
  &EventExecute_Default   ;0E
  &EventExecute_Default   ;0F
  &EventExecute_Default   ;10
  &EventExecute_Entry_17   ;11
  &EventExecute_Default   ;12
  &EventExecute_Default   ;13
  &EventExecute_Default   ;14
  &EventExecute_Entry_00   ;15
  &EventExecute_Entry_00   ;16
  &EventExecute_Entry_00   ;17
  &EventExecute_Entry_00   ;18
  &EventExecute_Entry_00   ;19
  &EventExecute_Entry_00   ;1A
  &EventExecute_Entry_00   ;1B
  &EventExecute_Entry_00   ;1C
  &EventExecute_Entry_00   ;1D
  &EventExecute_Entry_00   ;1E
  &EventExecute_Entry_31   ;1F
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.11 Runtime memory: the record-1 stat block (formerly the battle counter)"; rs1-baserom RUNBOOK.md "5.14 Party battle HP: what writes damage"; rs1-baserom RUNBOOK.md "5.22.1 The $02:821E opcode table and the $1E object class"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

EventExecute_Entry_31 {
    JSR $&code_0064CE
    LDA $164D
    BEQ EventInterpreter_CopyHandler
    CMP #$1E
    BEQ loc_0060B5
    LDX #$1655
    STX $6C
    LDX #$164E
    STX $69
    LDA #$00
    STA $6B
    STA $6E
    JSR $&code_0064DE
    BEQ loc_006088
    BCC loc_0060A4
    LDA $164D
    CMP #$0E
    BEQ loc_0060A1
    CMP #$10
    BEQ loc_0060A1
    BRA loc_0060AF

  loc_006088:
    LDA $164D
    CMP #$0C
    BEQ loc_0060A1
    CMP #$13
    BEQ loc_0060A1
    CMP #$14
    BEQ loc_0060A1
    CMP #$0F
    BEQ loc_0060A1
    CMP #$10
    BEQ loc_0060A1
    BRA loc_0060AF

  loc_0060A1:
    JMP $&EventInterpreter_Step

  loc_0060A4:
    LDA $164D
    CMP #$0D
    BEQ loc_0060A1
    CMP #$0F
    BEQ loc_0060A1

  loc_0060AF:
    JSR $&code_006106
    JMP $&EventInterpreter_Step

  loc_0060B5:
    LDA #$7F
    STA $6B
    BRA loc_0060C0

  EventInterpreter_CopyHandler:
    LDA $164B
    STA $6B

  loc_0060C0:
    LDX $1649
    STX $69
    LDA $164C
    CMP #$03
    BCC loc_0060D8
    CMP #$05
    BCS loc_0060D5
    SEC 
    SBC #$03
    BRA loc_0060D8

  loc_0060D5:
    SEC 
    SBC #$05

  loc_0060D8:
    INC 
    STA $22
    LDX #$164E
    LDA $party_record0_name_lo, X
    INX 
    STA [$69]
    LDY $69
    INY 
    STY $69
    DEC $22
    BEQ loc_006101
    LDA $party_record0_name_lo, X
    INX 
    STA [$69]
    LDY $69
    INY 
    STY $69
    DEC $22
    BEQ loc_006101
    LDA $party_record0_name_lo, X
    STA [$69]

  loc_006101:
    STZ $6B
    JMP $&EventInterpreter_Step
}

code_006106 {
    LDA [$6F]
    STA $22
    AND #$1F
    CMP #$1F
    BEQ code_00613E
    ASL 
    STA $1C
    STZ $1D
    LDX $1C
    JMP ($&binary_006142, X)
}

code_00611A {
    LDA [$6F]
    STA $22
    AND #$1F
    CMP #$1F
    BEQ code_00613E

  code_006124:
    LDA $22
    AND #$1F
    CMP #$13
    BEQ loc_006168
    CMP #$14
    BEQ loc_00616B
    LDA $22
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    CMP #$07
    BEQ loc_006168
    BRA loc_00616B

  code_00613E:
    JSR $&code_0064CE
    RTS 
}
---------------------------------------------

binary_006142 [
  &code_00615C   ;00
  &code_006124   ;01
  &code_006174   ;02
  &code_006174   ;03
  &code_006177   ;04
  &code_006174   ;05
  &code_00613E   ;06
  &code_006177   ;07
  &code_006177   ;08
  &code_006177   ;09
  &code_00615C   ;0A
  &code_006177   ;0B
  &code_006177   ;0C
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.23 The $7E:109D-$10A8 region and area bitfields"; rs1-baserom RUNBOOK.md "5.10 Overworld labels and map capture (non-gating)"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded".

code_00615C {
    LDA [$6F]
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    CMP #$05
    BCC loc_00616B

  loc_006168:
    JSR $&code_0064CE

  loc_00616B:
    JSR $&code_0064CE
    JSR $&code_0064CE
    JMP $&code_00611A
}

code_006174 {
    JSR $&code_0064CE
}

code_006177 {
    JSR $&code_0064CE
    JMP $&code_00613E
}

EventExecute_Entry_00 {
    JSR $&EventOperand_Decode
    LDX $1651
    STX $164E
    LDA $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_01 {
    JSR $&EventOperand_Decode
    LDX #$1650
    LDA $party_record0_name_lo, X
    STA $1654
    JSR $&code_0061F4
    LDX #$1653
    LDA $1654
    EOR $party_record0_name_lo, X
    STA $1654
    JSR $&code_0061F4
    LDA $164E
    STA $69
    LDA $164F
    STA $6A
    LDA $1651
    STA $6C
    LDA $1652
    STA $6D
    JSR $&code_0064FC
    LDA $1654
    AND #$80
    BEQ loc_0061E7
    LDA $6C
    EOR #$FF
    STA $6C
    LDA $6D
    EOR #$FF
    STA $6D
    LDA $69
    EOR #$FF
    STA $69
    INC $6C
    BNE loc_0061E7
    INC $6D
    BNE loc_0061E7
    INC $69

  loc_0061E7:
    LDX $6C
    STX $164E
    LDA $69
    STA $1650
    JMP $&EventExecute_Dispatch
}

code_0061F4 {
    LDA $party_record0_name_lo, X
    BIT #$80
    BNE loc_0061FC
    RTS 

  loc_0061FC:
    EOR #$FF
    STA $party_record0_name_lo, X
    DEX 
    LDA $party_record0_name_lo, X
    EOR #$FF
    STA $party_record0_name_lo, X
    DEX 
    LDA $party_record0_name_lo, X
    EOR #$FF
    INC 
    STA $party_record0_name_lo, X
    BEQ loc_006217
    RTS 

  loc_006217:
    INX 
    INC $party_record0_name_lo, X
    BEQ loc_00621E
    RTS 

  loc_00621E:
    INX 
    INC $party_record0_name_lo, X
    RTS 
}

EventExecute_Entry_02 {
    JSR $&EventOperand_Decode
    LDX #$1650
    LDA $party_record0_name_lo, X
    STA $1654
    JSR $&code_0061F4
    LDX #$1653
    LDA $1654
    EOR $party_record0_name_lo, X
    STA $1654
    JSR $&code_0061F4
    LDX $164E
    STX $69
    LDX $1651
    STX $6C
    JSR $&code_006572
    STZ $6C
    LDA $1654
    AND #$80
    BEQ loc_006267
    LDA #$FF
    STA $6C
    REP #$20
    LDA $69
    EOR #$FFFF
    INC 
    STA $69
    SEP #$20

  loc_006267:
    LDX $69
    STX $164E
    LDA $6C
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_03 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $164E
    CLC 
    ADC $1651
    STA $164E
    SEP #$20
    LDA $1650
    ADC $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_04 {
    JSR $&EventOperand_Decode
    JSR $&code_00659D
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_17 {
    JSR $&EventOperand_Decode
    JSR $&code_00659D
    BCS loc_0062AB
    STZ $164E
    STZ $164F
    STZ $1650

  loc_0062AB:
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_05 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $164E
    AND $1651
    STA $164E
    SEP #$20
    LDA $1650
    AND $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_06 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $164E
    ORA $1651
    STA $164E
    SEP #$20
    LDA $1650
    ORA $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_07 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $164E
    AND $1651
    EOR #$FFFF
    STA $164E
    SEP #$20
    LDA $1650
    AND $1653
    EOR #$FF
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_08 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $164E
    EOR $1651
    STA $164E
    SEP #$20
    LDA $1650
    EOR $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_09 {
    JSR $&EventOperand_Decode
    REP #$20
    LDA $1651
    EOR #$FFFF
    STA $164E
    SEP #$20
    LDA $1653
    EOR #$FF
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_10 {
    JSR $&EventOperand_Decode
    LDA $1651

  loc_006344:
    CMP #$00
    BEQ loc_006354
    DEC 
    LSR $1650
    ROR $164F
    ROR $164E
    BRA loc_006344

  loc_006354:
    JMP $&EventExecute_Dispatch
}

EventExecute_Entry_11 {
    JSR $&EventOperand_Decode
    LDA $1651

  loc_00635D:
    CMP #$00
    BEQ loc_006354
    DEC 
    ASL $164E
    ROL $164F
    ROL $1650
    BRA loc_00635D
}

EventExecute_Default {
    LDA $164D
    BEQ loc_006385
    LDA [$6F]
    AND #$1F
    STA $164D
    LDX $164E
    STX $1655
    LDA $1650
    STA $1657

  loc_006385:
    LDA [$6F]
    AND #$1F
    CMP #$13
    BEQ loc_0063BB
    CMP #$14
    BEQ loc_0063D8
    CMP #$12
    BEQ loc_006398
    JMP $&code_006418

  loc_006398:
    JSR $&code_0064CE
    LDA [$6F]
    STA $22
    JSR $&code_0064CE
    LDA #$13
    STA $23
    LDA ($22)
    STA $08
    STZ $07
    JSR $&engine_core.code_00001B
    STA $164E
    STZ $164F
    STZ $1650
    JMP $&EventExecute_Dispatch

  loc_0063BB:
    LDA [$6F]
    JSR $&code_0064CE
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    STA $22
    REP #$20
    LDA [$6F]
    STA $69
    SEP #$20
    JSR $&code_0064D5
    JSR $&code_006459
    BRA loc_00641B

  loc_0063D8:
    LDA [$6F]
    JSR $&code_0064CE
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    STA $22
    LDA [$6F]
    STA $69
    JSR $&code_0064CE
    LDA #$13
    STA $6A
    LDA $1648
    STA $6B
    LDA $22
    CMP #$03
    BCC loc_006409
    DEC $22
    DEC $22
    DEC $22
    REP #$20
    LDA [$69]
    STA $69
    SEP #$20

  loc_006409:
    LDA $6B
    PHA 
    LDA #$7F
    STA $6B
    JSR $&code_006459
    PLA 
    STA $6B
    BRA loc_00641B
}

code_006418 {
    JSR $&EventOperand_Decode

  loc_00641B:
    LDX $1651
    STX $164E
    LDA $1653
    STA $1650
    JMP $&EventExecute_Dispatch
}

EventOperand_Decode {
    LDA [$6F]
    JSR $&code_0064CE
    ROL 
    ROL 
    ROL 
    ROL 
    AND #$07
    STA $22
    CMP #$05
    BNE loc_00643E
    JMP $&code_0064B8

  loc_00643E:
    CMP #$06
    BNE loc_006445
    JMP $&code_0064A9

  loc_006445:
    CMP #$07
    BEQ loc_006499
    LDA [$6F]
    JSR $&code_0064CE
    STA $69
    LDA #$13
    STA $6A
    LDA $1648
    STA $6B
}

code_006459 {
    LDA $22
    CMP #$03
    BCC loc_00646D
    DEC $22
    DEC $22
    DEC $22
    REP #$20
    LDA [$69]
    STA $69
    SEP #$20

  loc_00646D:
    INC $22
    STZ $1653
    STZ $1652
    LDA [$69]
    STA $1651
    REP #$20
    INC $69
    SEP #$20
    DEC $22
    BEQ loc_006498
    LDA [$69]
    STA $1652
    REP #$20
    INC $69
    SEP #$20
    DEC $22
    BEQ loc_006498
    LDA [$69]
    STA $1653

  loc_006498:
    RTS 

  loc_006499:
    REP #$20
    LDA [$6F]
    STA $1651
    SEP #$20
    JSR $&code_0064D5
    STZ $1653
    RTS 
}

code_0064A9 {
    LDA [$6F]
    JSR $&code_0064CE
    STA $1651
    STZ $1652
    STZ $1653
    RTS 
}

code_0064B8 {
    LDA [$6F]
    JSR $&code_0064CE
    STA $08
    STZ $07
    JSR $&engine_core.code_00001B
    STA $1651
    STZ $1652
    STZ $1653
    RTS 
}

code_0064CE {
    REP #$20
    INC $6F
    SEP #$20
    RTS 
}

code_0064D5 {
    REP #$20
    INC $6F
    INC $6F
    SEP #$20
    RTS 
}

code_0064DE {
    LDY #$0002
    LDA [$6C], Y
    CMP [$69], Y
    BCC loc_0064FB
    BEQ loc_0064EB
    BRA loc_0064FB

  loc_0064EB:
    DEY 
    LDA [$6C], Y
    CMP [$69], Y
    BCC loc_0064FB
    BEQ loc_0064F6
    BRA loc_0064FB

  loc_0064F6:
    DEY 
    LDA [$6C], Y
    CMP [$69], Y

  loc_0064FB:
    RTS 
}

code_0064FC {
    STZ $74
    STZ $75
    STZ $78
    STZ $79
    LDA $69
    STA $WRMPYA
    LDA $6C
    STA $WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDX $RDMPYL
    STX $74
    LDA $6A
    STA $WRMPYA
    LDA $6C
    STA $WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $RDMPYL
    CLC 
    ADC $75
    STA $75
    LDA $RDMPYH
    ADC $78
    STA $78
    LDA $69
    STA $WRMPYA
    LDA $6D
    STA $WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $RDMPYL
    CLC 
    ADC $75
    STA $75
    LDA $RDMPYH
    ADC $78
    STA $78
    LDA $6A
    STA $WRMPYA
    LDA $6D
    STA $WRMPYB
    NOP 
    NOP 
    NOP 
    NOP 
    LDA $RDMPYL
    CLC 
    ADC $78
    STA $78
    LDX $74
    STX $6C
    LDA $78
    STA $69
    STZ $6A
    RTS 
}

code_006572 {
    REP #$20
    STZ $22
    STZ $76
    LDA #$0010
    STA $1C

  loc_00657D:
    ASL $22
    ASL $69
    ROL $76
    LDA $76
    CMP $6C
    BCC loc_006592
    LDA $76
    SEC 
    SBC $6C
    STA $76
    INC $22

  loc_006592:
    DEC $1C
    BNE loc_00657D
    LDA $22
    STA $69
    SEP #$20
    RTS 
}

code_00659D {
    LDA $1650
    CMP $1653
    BCC loc_0065BB
    BEQ loc_0065A9
    BRA loc_0065BB

  loc_0065A9:
    LDA $164F
    CMP $1652
    BCC loc_0065BB
    BEQ loc_0065B5
    BRA loc_0065BB

  loc_0065B5:
    LDA $164E
    CMP $1651

  loc_0065BB:
    PHP 
    REP #$20
    LDA $164E
    SEC 
    SBC $1651
    STA $164E
    SEP #$20
    LDA $1650
    SBC $1653
    STA $1650
    PLP 
    RTS 
}