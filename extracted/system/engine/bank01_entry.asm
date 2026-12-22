; Module (Phase 9, scripts/import/code-modules.mjs): bank $01 entry thunks and the code reached from them.
---------------------------------------------

?BANK 01

?INCLUDE 'audio_service'
?INCLUDE 'command_pool_reader'
?INCLUDE 'engine_core'
?INCLUDE 'field_map'
?INCLUDE 'field_map_tables'
?INCLUDE 'map_lookup_table'
?INCLUDE 'map_record_index'
?INCLUDE 'module_01_D2DC'
?INCLUDE 'module_01_D836'

!global_map_id                  1009
!global_coord_x                 100B
!global_coord_y                 100C
!global_unknown_100d            100D
!region_unlock_word             109D
!field_facing_speed             11A0
!INIDISP                        2100
!CGADD                          2121
!CGDATA                         2122
!TM                             212C
!TS                             212D
!CGADSUB                        2131

---------------------------------------------

; Bank $01 code span, $8000-$FA4C (file 0x008000-0x00FA4C). 214 indexed routines (213 confirmed, 4 stubs) cover 28,024 of 31,308 bytes (89.5%), the densest code in the ROM. Entered through the four-slot table at $8000; holds the per-frame service and the map-record loop at $C0FF/$C12A.
; rs1-baserom region `bank01_code` (code, partial): 0x08000..0x0FA4C.

Bank01_Entry_8000 {
    BRA code_008016
}

Bank01_Thunk_8002 {
    BRL code_0080AF
}

---------------------------------------------
; `BRL` thunk, `$BEAC` (rs1-baserom RUNBOOK.md, Script CALL targets)

Bank01_Thunk_8005 {
    BRL field_map.code_00BEAC
}

Bank01_Thunk_8008 {
    BRL code_008181
}
---------------------------------------------

binary_00800B {
    PHD 
    LDX #$1800
    PHX 
    PLD 
    JSR $&field_map.code_00C137
    PLD 
    RTL 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_008016 {
    LDX #$1800
    PHX 
    PLD 
    LDA #$80
    STA $80
    LDX $global_map_id
    STX $15F0
    LDA #$80
    STA $F6
    JSR $&field_map.code_00BAD6
    BRL code_0080AF

  code_00802F:
    REP #$20
    STZ $0E
    STZ $00
    STZ $02
    STZ $04
    STZ $05
    STZ $1A
    LDA #$0001
    STA $07
    LDA #$FFFF
    STA $15E4
    STA $15E6
    STA $0C
    SEP #$20
    STA $D8
    STA $DA
    LDA $field_facing_speed
    AND #$0C
    BNE loc_00805F
    LDA #$04
    TSB $field_facing_speed

  loc_00805F:
    RTS 
}

code_008060 {
    REP #$20
    STZ $00
    STZ $02
    STZ $04
    STZ $05
    STZ $1A
    LDA $global_coord_x
    AND $0D
    STA $90
    LDA $global_coord_y
    AND $0D
    STA $92
    SEP #$20
    STZ $FD
    BRL field_map.code_00B509
}
---------------------------------------------

binary_008081 [
  &code_0080CA   ;00
  &binary_008101   ;01
  &code_008121   ;02
]
---------------------------------------------

code_list_008087 [
  &field_map.binary_00B55B   ;00
  &field_map.code_00B588   ;01
  &field_map.code_00B5A8   ;02
  &field_map.code_00B5CB   ;03
  &field_map.binary_00B55B   ;04
  &field_map.code_00B588   ;05
  &field_map.code_00B5A8   ;06
  &field_map.code_00B5CB   ;07
  &field_map.binary_00B55B   ;08
  &field_map.code_00B588   ;09
  &field_map.code_00B5A8   ;0A
  &field_map.code_00B5CB   ;0B
]
---------------------------------------------

code_list_00809F [
  &code_00866F   ;00
  &binary_008680   ;01
  &code_008691   ;02
  &code_0086A2   ;03
  &code_0086B3   ;04
  &code_0086B3   ;05
  &code_0086B3   ;06
  &code_0086B3   ;07
]
---------------------------------------------

code_0080AF {
    LDX #$1800
    PHX 
    PLD 
    LDX $0E
    STX $08
    LDA #$80
    TSB $04
    JSR $&module_01_D2DC.code_00D2DC
    LDA #$10
    TSB $80
    BIT #$01
    BEQ code_0080CA
    JSR $&code_00860B
}

code_0080CA {
    JSL $@engine_core.code_000003
    JSR $&field_map.code_00B536
    LDX $08
    JSR ($&code_list_008087, X)
    JSR $&code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&field_map.code_00A8FC
    BCS loc_0080EF
    LDA $04
    BIT #$80
    BEQ loc_0080EF
    LDX $08
    JSR ($&code_list_00809F, X)
    JSR $&code_008267

  loc_0080EF:
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    LDA #$10
    TSB $80
    LDX $0A
    JMP ($&binary_008081, X)
}
---------------------------------------------

binary_008101 {
    JSL $@engine_core.code_000003
    JSR $&field_map.code_00B536
    LDX $08
    JSR ($&code_list_008087, X)
    JSR $&code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&field_map.binary_00B4A3
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    LDX $0A
    JMP ($&binary_008081, X)
}

code_008121 {
    JSL $@engine_core.code_000003
    JSR $&field_map.code_00B536
    LDX $08
    JSR ($&code_list_008087, X)
    JSR $&code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&field_map.code_00A8FC
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    LDA $F7
    BEQ loc_008144
    DEC $F7
    BRA code_008121

  loc_008144:
    LDX $F0
    STX $15F0
}
---------------------------------------------

code_008149 {
    JSL $@Bank01_Thunk_8005
    LDA $F6
    BNE code_008149
    LDA #$80
    TSB $04
    LDX #$0000
    STX $0A
    JMP ($&binary_008081, X)
}

code_00815D {
    LDA $11AD
    BIT #$80
    BEQ loc_008172
    LDA $1C
    BIT #$04
    BNE loc_008170
    LDA #$02
    STA $DD
    BRA loc_008172

  loc_008170:
    STZ $DD

  loc_008172:
    INC $1B
    LDA $1C
    CMP #$10
    BCC loc_00817D
    STZ $1C
    RTS 

  loc_00817D:
    INC $1C
    RTS 
}
---------------------------------------------

binary_008180 {
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "Finishing banks 0 and 1"; rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_008181 {
    PHB 
    PHD 
    PHY 
    PHX 
    PHA 
    PHK 
    PLB 
    LDX #$1800
    PHX 
    PLD 
    LDA $80
    BIT #$20
    BEQ loc_0081AE
    LDA $80
    BIT #$10
    BEQ loc_0081AE
    JSR $&field_map.code_00B605
    JSR $&code_00815D
    JSR $&module_01_D836.code_00EF27
    LDA $80
    BIT #$04
    BNE loc_0081AE
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC

  loc_0081AE:
    PLA 
    PLX 
    PLY 
    PLD 
    PLB 
    RTL 
}

code_0081B4 {
    LDX $119E
    PHX 
    JSR $&code_0081F7
    LDA #$34
    TSB $80
    JSR $&code_0081CE
    LDA #$34
    TRB $80
    JSR $&code_0081DE
    PLX 
    STX $119E
    RTS 
}

code_0081CE {
    PHB 
    PHD 
    LDX #$040C
    LDY $0E
    LDA $0E
    JSL $@engine_core.code_00180C
    PLD 
    PLB 
    RTS 
}

code_0081DE {
    LDA #$01
    STA $1700
    LDA #$83
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    RTS 
}

code_0081F7 {
    LDA #$01
    STA $1700
    LDA #$86
    STA $1701
    LDA #$0F
    STA $1702
    LDA #$4F
    STA $1703
    JSL $@audio_service.Bank04_Thunk_8004
    RTS 
}

code_008210 {
    JSR $&code_0081DE
    LDA #$10
    TRB $80
    JSR $&field_map.code_00B716
    LDA #$00
    STA $CGADSUB
    LDA #$1F
    STA $TM
    LDA #$00
    STA $TS
    PHB 
    PHD 
    LDX #$0400
    LDY $0E
    LDA $0E
    JSL $@engine_core.code_00180C
    PLD 
    PLB 
    BRL field_map.code_00C164

  code_00823B:
    LDX $119E
    PHX 
    JSR $&code_0081DE
    LDA #$10
    TRB $80
    JSR $&field_map.code_00B716
    LDA #$00
    STA $CGADSUB
    LDA #$1F
    STA $TM
    LDA #$00
    STA $TS
    PHB 
    PHD 
    JSL $@engine_core.code_00182A
    PLD 
    PLB 
    PLX 
    STX $119E
    BRL field_map.code_00C164
}

code_008267 {
    LDA $10FC
    BEQ loc_008281
    DEC 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $field_facing_speed
    AND #$BF
    STA $1165, X
    LDA $1A
    STA $1400, X

  loc_008281:
    RTS 
}
---------------------------------------------

binary_008282 {
    LDX #$08FE
    STX $F0
    JSR $&field_map.code_00B6DD
    LDA #$01
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    RTS 
}
---------------------------------------------

code_008298 {
    LDA $DE
    BIT #$10
    BEQ loc_0082B2
    LDX $FE
    STX $F0
    LDA #$01
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    JSR $&field_map.code_00C1AD

  loc_0082B2:
    RTS 
}
---------------------------------------------

binary_0082B3 {
    LDX #$08FE
    STX $global_unknown_100d
    STX $1011
    STX $1015
    STX $1019
    LDA #$40
    STA $1010
    STA $1014
    STA $1018
    STA $101C
    LDA #$38
    STA $100F
    INC 
    STA $1013
    INC 
    STA $1017
    INC 
    STA $101B
    RTS 
}
---------------------------------------------

code_0082E2 {
    LDX #$1800
    PHX 
    PLD 
    LDX $0E
    STX $83
    STX $85
    STX $87
    LDA $7EA300
    BNE loc_0082F8
    BRL loc_00835A

  loc_0082F8:
    INC $85
    LDX #$0000
    STX $08
    LDA #$80
    TSB $04
    LDA #$18
    TSB $80

  loc_008307:
    LDA $04
    BIT #$20
    BEQ loc_00831F
    LDY #$0007

  loc_008310:
    PHY 
    JSL $@engine_core.code_000003
    JSR $&module_01_D836.code_00EF27
    JSR $&field_map.code_00A8FC
    PLY 
    DEY 
    BNE loc_008310

  loc_00831F:
    JSL $@engine_core.code_000003
    JSR $&field_map.code_00B536
    LDX $08
    JSR ($&code_list_008087, X)
    JSR $&code_00815D
    JSR $&module_01_D836.code_00EF27
    JSR $&field_map.code_00A8FC
    BCS loc_008341
    LDA $04
    BIT #$80
    BEQ loc_008341
    JSR $&code_00838A
    BCS loc_00835A

  loc_008341:
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    JSR $&command_pool_reader.code_00C384
    STZ $F6
    LDA $1C
    BNE loc_008307
    INC $87
    LDA $87
    CMP $7EA300
    BCC loc_008307

  loc_00835A:
    JSL $@engine_core.code_000003
    JSR $&field_map.code_00B536
    LDX $08
    JSR ($&code_list_008087, X)
    JSR $&code_00815D
    JSR $&field_map.code_00A8FC
    BCS loc_008376
    LDA $04
    BIT #$80
    BEQ loc_008341
    BRA loc_00837E

  loc_008376:
    JSR $&module_01_D836.code_00D836
    JSR $&module_01_D2DC.code_00D2DC
    BRA loc_00835A

  loc_00837E:
    STZ $F6
    LDX #$0000
    STX $0A
    LDA #$08
    TRB $80
    RTS 
}

code_00838A {
    LDX $85
    LDA $7EA300, X
    BEQ loc_0083A4
    STA $83
    REP #$20
    AND #$00F0
    LSR 
    LSR 
    LSR 
    TAX 
    SEP #$20
    JSR ($&binary_0083A6, X)
    CLC 
    RTS 

  loc_0083A4:
    SEC 
    RTS 
}
---------------------------------------------

binary_0083A6 [
  &code_008428   ;00
  &code_00849B   ;01
  &code_0084C7   ;02
  &code_0084F3   ;03
  &code_00851F   ;04
  &code_00854B   ;05
  &code_00856D   ;06
  &code_00858F   ;07
  &code_0085B1   ;08
  &code_00844A   ;09
  &code_0083C6   ;0A
  &code_0083C6   ;0B
  &code_0083C6   ;0C
  &code_0083C6   ;0D
  &code_008484   ;0E
  &code_0083C9   ;0F
]
---------------------------------------------

code_0083C6 {
    INC $85
    RTS 
}

code_0083C9 {
    LDA $83
    CMP #$F0
    BNE loc_0083D6
    JSR $&field_map.code_00B6EE
    INC $85
    BRA loc_008427

  loc_0083D6:
    CMP #$F1
    BNE loc_0083E1
    JSR $&field_map.code_00B6DD
    INC $85
    BRA loc_008427

  loc_0083E1:
    CMP #$F2
    BNE loc_0083ED
    INC $85
    INC $85
    INC $85
    BRA loc_008427

  loc_0083ED:
    CMP #$F3
    BNE loc_0083F9
    INC $85
    INC $85
    INC $85
    BRA loc_008427

  loc_0083F9:
    CMP #$F8
    BNE loc_008404
    INC $85
    JSR $&field_map.binary_00BA0A
    BRA loc_008427

  loc_008404:
    CMP #$F9
    BNE loc_00840F
    INC $85
    JSR $&field_map.code_00BA22
    BRA loc_008427

  loc_00840F:
    CMP #$FA
    BNE loc_008417
    INC $85
    BRA loc_008427

  loc_008417:
    CMP #$FB
    BNE loc_00841F
    INC $85
    BRA loc_008427

  loc_00841F:
    CMP $0D
    BNE loc_008427
    INC $85
    BRA loc_008427

  loc_008427:
    RTS 
}

code_008428 {
    LDA $83
    CMP #$02
    BNE loc_008433
    JSR $&code_0085D3
    BRA loc_008449

  loc_008433:
    CMP #$04
    BNE loc_00843E
    JSR $&command_pool_reader.code_00D2D0
    INC $85
    BRA loc_008449

  loc_00843E:
    CMP #$05
    BNE loc_008449
    JSR $&command_pool_reader.code_00D2D6
    INC $85
    BRA loc_008449

  loc_008449:
    RTS 
}

code_00844A {
    LDA $83
    CMP #$90
    BEQ loc_00847B
    AND #$0F
    STA $10FC
    STA $10FB
    INC $85
    REP #$20
    AND #$000F
    DEC 
    ASL 
    PHA 
    TAX 
    LDA $global_coord_x
    STA $1127, X
    PLA 
    ASL 
    TAX 
    LDA $global_map_id
    STA $global_unknown_100d, X
    LDA $global_coord_x
    STA $100F, X
    SEP #$20
    RTS 

  loc_00847B:
    STZ $10FC
    STZ $10FB
    INC $85
    RTS 
}

code_008484 {
    LDA $83
    AND #$0F
    BEQ loc_008498
    LDA $1C
    BNE loc_008497
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X

  loc_008497:
    RTS 

  loc_008498:
    INC $85
    RTS 
}

code_00849B {
    LDA $83
    AND #$0F
    BEQ loc_0084BA
    JSR $&code_00875D
    JSR $&code_008970
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008AD0
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_0084BA:
    LDA $field_facing_speed
    AND #$CF
    ORA #$00
    STA $field_facing_speed
    INC $85
    RTS 
}

code_0084C7 {
    LDA $83
    AND #$0F
    BEQ loc_0084E6
    JSR $&code_00875D
    JSR $&code_008929
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008A45
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_0084E6:
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed
    INC $85
    RTS 
}

code_0084F3 {
    LDA $83
    AND #$0F
    BEQ loc_008512
    JSR $&code_00875D
    JSR $&code_0089B7
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008BE4
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_008512:
    LDA $field_facing_speed
    AND #$CF
    ORA #$30
    STA $field_facing_speed
    INC $85
    RTS 
}

code_00851F {
    LDA $83
    AND #$0F
    BEQ loc_00853E
    JSR $&code_00875D
    JSR $&code_0089FE
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008B59
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_00853E:
    LDA $field_facing_speed
    AND #$CF
    ORA #$20
    STA $field_facing_speed
    INC $85
    RTS 
}

code_00854B {
    LDA $83
    AND #$0F
    BEQ loc_00856A
    JSR $&code_008756
    JSR $&code_008970
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008AD0
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_00856A:
    INC $85
    RTS 
}

code_00856D {
    LDA $83
    AND #$0F
    BEQ loc_00858C
    JSR $&code_008756
    JSR $&code_008929
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008A45
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_00858C:
    INC $85
    RTS 
}

code_00858F {
    LDA $83
    AND #$0F
    BEQ loc_0085AE
    JSR $&code_008756
    JSR $&code_0089B7
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008BE4
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_0085AE:
    INC $85
    RTS 
}

code_0085B1 {
    LDA $83
    AND #$0F
    BEQ loc_0085D0
    JSR $&code_008756
    JSR $&code_0089FE
    JSR $&code_008C6F
    JSR $&code_008764
    JSR $&code_008B59
    LDA $83
    DEC 
    LDX $85
    STA $7EA300, X
    RTS 

  loc_0085D0:
    INC $85
    RTS 
}

code_0085D3 {
    LDX $85
    INX 
    LDA $7EA300, X
    STA $global_coord_x
    INX 
    LDA $7EA300, X
    STA $global_coord_y
    INX 
    STX $85
    JSR $&field_map.code_00B509
    JSR $&field_map.code_00B716
    LDA #$80
    STA $INIDISP
    JSR $&code_009318
    JSR $&field_map.code_00B605
    JSR $&field_map.code_00B45B
    LDA #$00
    STA $INIDISP
    BRL field_map.code_00B6FF
}
---------------------------------------------

binary_008604 [
  #FE   ;00
  #11   ;01
  #38   ;02
  #28   ;03
  #48   ;04
  #18   ;05
  #00   ;06
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.35 General JP code-index .asm export".

code_00860B {
    LDX #$0FC1
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    LDX #$0FC2
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    LDX #$0FC3
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    LDX #$0FC1
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    LDX #$0FC0
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    LDX #$0FC1
    STX $15F0
    JSL $@field_map.code_00BEAC
    JSR $&code_00865A
    RTS 
}

code_00865A {
    PHB 
    REP #$20
    LDX #$&binary_008604
    LDY #$A300
    LDA #$00EF
    MVN #$7E, #$^binary_008604
    SEP #$20
    PLB 
    BRL code_0082E2
}

code_00866F {
    JSR $&code_0086C4
    BCS loc_00867F
    JSR $&code_008722
    BCS loc_00867F
    JSR $&code_008764
    BRL code_008798

  loc_00867F:
    RTS 
}
---------------------------------------------

binary_008680 {
    JSR $&code_0086C4
    BCS loc_008690
    JSR $&code_008722
    BCS loc_008690
    JSR $&code_008764
    BRL binary_0087ED

  loc_008690:
    RTS 
}

code_008691 {
    JSR $&code_0086C4
    BCS loc_0086A1
    JSR $&code_008722
    BCS loc_0086A1
    JSR $&code_008764
    BRL loc_008842

  loc_0086A1:
    RTS 
}

code_0086A2 {
    JSR $&code_0086C4
    BCS loc_0086B2
    JSR $&code_008722
    BCS loc_0086B2
    JSR $&code_008764
    BRL loc_008897

  loc_0086B2:
    RTS 
}

code_0086B3 {
    JSR $&code_0086C4
    BCS loc_00867F
    JSR $&code_008722
    BCS loc_00867F
    JSR $&binary_00877D
    BRL loc_0088EC

  loc_0086C3:
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word".

code_0086C4 {
    LDA $1200
    BIT #$80
    BEQ loc_0086EF
    LDA $2E
    BIT #$80
    BNE loc_0086EC
    JSR $&code_009902
    BCS loc_0086E5
    LDA $10FC
    BEQ loc_0086DE
    JSR $&code_008C9B

  loc_0086DE:
    LDA $1200
    STA $2E
    BRA loc_0086EC

  loc_0086E5:
    LDA $1200
    STA $2E
    SEC 
    RTS 

  loc_0086EC:
    LDA $1200

  loc_0086EF:
    BIT #$40
    BEQ loc_008706
    LDA $2E
    BIT #$40
    BNE loc_008703
    JSR $&code_008298
    LDA $1200
    STA $2E
    SEC 
    RTS 

  loc_008703:
    LDA $1200

  loc_008706:
    BIT #$10
    BEQ loc_00870F
    JSR $&code_008756
    BRA loc_008712

  loc_00870F:
    JSR $&code_00875D

  loc_008712:
    BIT #$20
    BEQ loc_00871B
    JSR $&code_008756
    BRA loc_00871B

  loc_00871B:
    LDA $1200
    STA $2E
    CLC 
    RTS 
}

code_008722 {
    LDA $1201
    PHA 
    BIT #$40
    BEQ loc_008730
    JSR $&code_008210
    PLA 
    SEC 
    RTS 

  loc_008730:
    PLA 
    BIT #$20
    BEQ loc_008740
    PHA 
    LDA $2F
    BIT #$20
    BNE loc_00873F
    JSR $&code_00823B

  loc_00873F:
    PLA 

  loc_008740:
    BIT #$10
    BEQ loc_008752
    LDA $2F
    BIT #$10
    BNE loc_00874F
    PHA 
    JSR $&code_0081B4
    PLA 

  loc_00874F:
    LDA $1201

  loc_008752:
    STA $2F
    CLC 
    RTS 
}

code_008756 {
    PHA 
    LDA #$01
    TSB $04
    PLA 
    RTS 
}

code_00875D {
    PHA 
    LDA #$01
    TRB $04
    PLA 
    RTS 
}

code_008764 {
    LDA $10FC
    BEQ loc_00876E
    LDA #$02
    STA $07
    RTS 

  loc_00876E:
    LDA $field_facing_speed
    AND #$0C
    LSR 
    LSR 
    CMP #$03
    BNE loc_00877A
    INC 

  loc_00877A:
    STA $07
    RTS 
}
---------------------------------------------

binary_00877D {
    LDA $1F
    AND #$0C
    BIT #$08
    BNE loc_008793
    BIT #$04
    BNE loc_00878E
    LDA #$01
    STA $07
    RTS 

  loc_00878E:
    LDA #$02
    STA $07
    RTS 

  loc_008793:
    LDA #$04
    STA $07
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.35 General JP code-index .asm export".

code_008798 {
    LDA $1201
    BIT #$04
    BEQ loc_0087AD
    JSR $&code_008970
    BCS loc_0087AA
    JSR $&code_008C6F
    BRL code_008AD0

  loc_0087AA:
    LDA $1201

  loc_0087AD:
    BIT #$02
    BEQ loc_0087C3
    LDA $F6
    BNE loc_0087EC
    JSR $&code_0089B7
    BCS loc_0087C0
    JSR $&code_008C6F
    BRL code_008BE4

  loc_0087C0:
    LDA $1201

  loc_0087C3:
    BIT #$01
    BEQ loc_0087D9
    LDA $F6
    BNE loc_0087EC
    JSR $&code_0089FE
    BCS loc_0087D6
    JSR $&code_008C6F
    BRL code_008B59

  loc_0087D6:
    LDA $1201

  loc_0087D9:
    BIT #$08
    BEQ loc_0087EC
    LDA $F6
    BNE loc_0087EC
    JSR $&code_008929
    BCS loc_0087EC
    JSR $&code_008C6F
    BRL code_008A45

  loc_0087EC:
    RTS 
}
---------------------------------------------

binary_0087ED {
    LDA $1201
    BIT #$08
    BEQ loc_008802
    JSR $&code_008929
    BCS loc_0087FF
    JSR $&code_008C6F
    BRL code_008A45

  loc_0087FF:
    LDA $1201

  loc_008802:
    BIT #$02
    BEQ loc_008818
    LDA $F6
    BNE loc_008841
    JSR $&code_0089B7
    BCS loc_008815
    JSR $&code_008C6F
    BRL code_008BE4

  loc_008815:
    LDA $1201

  loc_008818:
    BIT #$01
    BEQ loc_00882E
    LDA $F6
    BNE loc_008841
    JSR $&code_0089FE
    BCS loc_00882B
    JSR $&code_008C6F
    BRL code_008B59

  loc_00882B:
    LDA $1201

  loc_00882E:
    BIT #$04
    BEQ loc_008841
    LDA $F6
    BNE loc_008841
    JSR $&code_008970
    BCS loc_008841
    JSR $&code_008C6F
    BRL code_008AD0

  loc_008841:
    RTS 

  loc_008842:
    LDA $1201
    BIT #$08
    BEQ loc_008857
    JSR $&code_008929
    BCS loc_008854
    JSR $&code_008C6F
    BRL code_008A45

  loc_008854:
    LDA $1201

  loc_008857:
    BIT #$04
    BEQ loc_00886D
    LDA $F6
    BNE loc_008896
    JSR $&code_008970
    BCS loc_00886A
    JSR $&code_008C6F
    BRL code_008AD0

  loc_00886A:
    LDA $1201

  loc_00886D:
    BIT #$01
    BEQ loc_008883
    LDA $F6
    BNE loc_008896
    JSR $&code_0089FE
    BCS loc_008880
    JSR $&code_008C6F
    BRL code_008B59

  loc_008880:
    LDA $1201

  loc_008883:
    BIT #$02
    BEQ loc_008896
    LDA $F6
    BNE loc_008896
    JSR $&code_0089B7
    BCS loc_008896
    JSR $&code_008C6F
    BRL code_008BE4

  loc_008896:
    RTS 

  loc_008897:
    LDA $1201
    BIT #$08
    BEQ loc_0088AC
    JSR $&code_008929
    BCS loc_0088A9
    JSR $&code_008C6F
    BRL code_008A45

  loc_0088A9:
    LDA $1201

  loc_0088AC:
    BIT #$04
    BEQ loc_0088C2
    LDA $F6
    BNE loc_0088EB
    JSR $&code_008970
    BCS loc_0088BF
    JSR $&code_008C6F
    BRL code_008AD0

  loc_0088BF:
    LDA $1201

  loc_0088C2:
    BIT #$02
    BEQ loc_0088D8
    LDA $F6
    BNE loc_0088EB
    JSR $&code_0089B7
    BCS loc_0088D5
    JSR $&code_008C6F
    BRL code_008BE4

  loc_0088D5:
    LDA $1201

  loc_0088D8:
    BIT #$01
    BEQ loc_0088EB
    LDA $F6
    BNE loc_0088EB
    JSR $&code_0089FE
    BCS loc_0088EB
    JSR $&code_008C6F
    BRL code_008B59

  loc_0088EB:
    RTS 

  loc_0088EC:
    LDA $1F
    BIT #$03
    BIT #$02
    BNE loc_00890E
    BIT #$01
    BNE loc_008903
    JSR $&code_008970
    BCS loc_008928
    JSR $&code_008C6F
    BRL code_008AD0

  loc_008903:
    JSR $&code_008929
    BCS loc_008928
    JSR $&code_008C6F
    BRL code_008A45

  loc_00890E:
    BIT #$01
    BNE loc_00891D
    JSR $&code_0089B7
    BCS loc_008928
    JSR $&code_008C6F
    BRL code_008BE4

  loc_00891D:
    JSR $&code_0089FE
    BCS loc_008928
    JSR $&code_008C6F
    BRL code_008B59

  loc_008928:
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.24.9 The command pool, decoded"; rs1-baserom RUNBOOK.md "5.26 Global-block audit and the field-map word"; rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks"; rs1-baserom RUNBOOK.md "5.35 General JP code-index .asm export".

code_008929 {
    LDA $04
    BIT #$01
    BNE loc_008949
    BIT #$02
    BEQ loc_00893F
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed
    BRA loc_008949

  loc_00893F:
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed

  loc_008949:
    REP #$20
    LDA $global_coord_y
    AND $0D
    CMP #$007F
    BCS loc_00896C
    STA $92
    DEC 
    STA $AC
    LDA $global_coord_x
    AND $0D
    STA $90
    STA $AA
    JSR $&code_008CE3
    BCS loc_00896C
    SEP #$20
    CLC 
    RTS 

  loc_00896C:
    SEP #$20
    SEC 
    RTS 
}

code_008970 {
    LDA $04
    BIT #$01
    BNE loc_008990
    BIT #$02
    BEQ loc_008986
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed
    BRA loc_008990

  loc_008986:
    LDA $field_facing_speed
    AND #$CF
    ORA #$00
    STA $field_facing_speed

  loc_008990:
    REP #$20
    LDA $global_coord_y
    AND $0D
    CMP #$0001
    BCC loc_0089B3
    STA $92
    INC 
    STA $AC
    LDA $global_coord_x
    AND $0D
    STA $90
    STA $AA
    JSR $&code_008CE3
    BCS loc_0089B3
    SEP #$20
    CLC 
    RTS 

  loc_0089B3:
    SEP #$20
    SEC 
    RTS 
}

code_0089B7 {
    LDA $04
    BIT #$01
    BNE loc_0089D7
    BIT #$02
    BEQ loc_0089CD
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed
    BRA loc_0089D7

  loc_0089CD:
    LDA $field_facing_speed
    AND #$CF
    ORA #$30
    STA $field_facing_speed

  loc_0089D7:
    REP #$20
    LDA $global_coord_x
    AND $0D
    CMP #$007F
    BCS loc_0089FA
    STA $90
    DEC 
    STA $AA
    LDA $global_coord_y
    AND $0D
    STA $92
    STA $AC
    JSR $&code_008CE3
    BCS loc_0089FA
    SEP #$20
    CLC 
    RTS 

  loc_0089FA:
    SEP #$20
    SEC 
    RTS 
}

code_0089FE {
    LDA $04
    BIT #$01
    BNE loc_008A1E
    BIT #$02
    BEQ loc_008A14
    LDA $field_facing_speed
    AND #$CF
    ORA #$10
    STA $field_facing_speed
    BRA loc_008A1E

  loc_008A14:
    LDA $field_facing_speed
    AND #$CF
    ORA #$20
    STA $field_facing_speed

  loc_008A1E:
    REP #$20
    LDA $global_coord_x
    AND $0D
    CMP #$0001
    BCC loc_008A41
    STA $90
    INC 
    STA $AA
    LDA $global_coord_y
    AND $0D
    STA $92
    STA $AC
    JSR $&code_008CE3
    BCS loc_008A41
    SEP #$20
    CLC 
    RTS 

  loc_008A41:
    SEP #$20
    SEC 
    RTS 
}

code_008A45 {
    LDA #$10
    STA $05
    SEC 
    SBC $07
    STA $06
    LDA $1F
    BNE loc_008A56
    LDA #$00
    BRA loc_008A58

  loc_008A56:
    LDA #$08

  loc_008A58:
    STA $08
    DEC $global_coord_y
    LDA $10FC
    BEQ loc_008A97
    DEC 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$01
    STA $143E, X
    PLA 
    ASL 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    DEC $1128, X
    LDA $14BA, X
    CLC 
    ADC #$10
    STA $14BA, X
    PLA 
    ASL 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    DEC $1010, X

  loc_008A97:
    LDA $global_coord_y
    REP #$20
    AND $0D
    SEC 
    SBC #$0008
    TAY 
    LDA $global_coord_x
    AND $0D
    SEC 
    SBC #$0008
    STA $AE
    LDA #$6000
    STA $81
    JSR $&field_map.code_00A9B8
    LDA #$2000
    STA $81
    JSR $&field_map.code_00A9C4
    JSR $&field_map.code_00B369
    STA $44
    JSR $&field_map.code_00B35B
    STA $46
    SEP #$20
    JSR $&field_map.FUN_00ae35
    BRL field_map.code_00AE6B
}

code_008AD0 {
    LDA #$10
    STA $05
    SEC 
    SBC $07
    STA $06
    LDA $1F
    BNE loc_008AE1
    LDA #$02
    BRA loc_008AE3

  loc_008AE1:
    LDA #$0A

  loc_008AE3:
    STA $08
    INC $global_coord_y
    LDA $10FC
    BEQ loc_008B20
    DEC 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    STA $143E, X
    PLA 
    ASL 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    INC $1128, X
    LDA $14BB, X
    CLC 
    ADC #$10
    STA $14BB, X
    PLA 
    ASL 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    INC $1010, X

  loc_008B20:
    LDA $global_coord_y
    REP #$20
    AND $0D
    CLC 
    ADC #$0008
    TAY 
    LDA $global_coord_x
    AND $0D
    SEC 
    SBC #$0008
    STA $AE
    LDA #$6000
    STA $81
    JSR $&field_map.code_00A9B8
    LDA #$2000
    STA $81
    JSR $&field_map.code_00A9C4
    JSR $&field_map.code_00B369
    STA $44
    JSR $&field_map.code_00B35B
    STA $46
    SEP #$20
    JSR $&field_map.FUN_00ae35
    BRL field_map.code_00AE6B
}

code_008B59 {
    LDA #$10
    STA $05
    SEC 
    SBC $07
    STA $06
    LDA $1F
    BNE loc_008B6A
    LDA #$06
    BRA loc_008B6C

  loc_008B6A:
    LDA #$0E

  loc_008B6C:
    STA $08
    INC $global_coord_x
    LDA $10FC
    BEQ loc_008BAB
    DEC 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$03
    STA $143E, X
    PLA 
    ASL 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    INC $1127, X
    LDA $14F9, X
    CLC 
    ADC #$10
    STA $14F9, X
    PLA 
    ASL 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    INC $100F, X

  loc_008BAB:
    LDA $global_coord_x
    REP #$20
    AND $0D
    CLC 
    ADC #$0008
    STA $AE
    LDA $global_coord_y
    AND $0D
    SEC 
    SBC #$0008
    TAY 
    LDA #$6000
    STA $81
    JSR $&field_map.code_00A9D1
    LDA #$2000
    STA $81
    JSR $&field_map.code_00A9DE
    JSR $&field_map.code_00B381
    STA $44
    JSR $&field_map.code_00B377
    STA $46
    SEP #$20
    JSR $&field_map.code_00AEA1
    BRL field_map.loc_00AED7
}

code_008BE4 {
    LDA #$10
    STA $05
    SEC 
    SBC $07
    STA $06
    LDA $1F
    BNE loc_008BF5
    LDA #$04
    BRA loc_008BF7

  loc_008BF5:
    LDA #$0C

  loc_008BF7:
    STA $08
    DEC $global_coord_x
    LDA $10FC
    BEQ loc_008C36
    DEC 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $143E, X
    AND #$FC
    ORA #$02
    STA $143E, X
    PLA 
    ASL 
    PHA 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    DEC $1127, X
    LDA $14F8, X
    CLC 
    ADC #$10
    STA $14F8, X
    PLA 
    ASL 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    DEC $100F, X

  loc_008C36:
    LDA $global_coord_x
    REP #$20
    AND $0D
    SEC 
    SBC #$0008
    STA $AE
    LDA $global_coord_y
    AND $0D
    SEC 
    SBC #$0008
    TAY 
    LDA #$6000
    STA $81
    JSR $&field_map.code_00A9D1
    LDA #$2000
    STA $81
    JSR $&field_map.code_00A9DE
    JSR $&field_map.code_00B381
    STA $44
    JSR $&field_map.code_00B377
    STA $46
    SEP #$20
    JSR $&field_map.code_00AEA1
    BRL field_map.loc_00AED7
}

code_008C6F {
    LDA $22
    BMI loc_008C89
    LDA $23
    BMI loc_008C89
    LDA $04
    BIT #$40
    BEQ loc_008C88
    AND #$BF
    STA $04
    STZ $14
    LDX #$0002
    STX $0A

  loc_008C88:
    RTS 

  loc_008C89:
    LDA $04
    BIT #$40
    BNE loc_008C88
    ORA #$40
    STA $04
    STZ $14
    LDX #$0002
    STX $0A
    RTS 
}

code_008C9B {
    LDA #$10
    TSB $04
    LDA $10FC
    CMP #$03
    BCC loc_008CAA
    LDA #$08
    TSB $04

  loc_008CAA:
    LDA $field_facing_speed
    BIT #$20
    BNE loc_008CC3
    BIT #$10
    BNE loc_008CBC
    JSR $&code_008970
    BCS loc_008CDE
    BRA loc_008CD5

  loc_008CBC:
    JSR $&code_008929
    BCS loc_008CDE
    BRA loc_008CD5

  loc_008CC3:
    BIT #$10
    BNE loc_008CCE
    JSR $&code_0089FE
    BCS loc_008CDE
    BRA loc_008CD5

  loc_008CCE:
    JSR $&code_0089B7
    BCS loc_008CDE
    BRA loc_008CD5

  loc_008CD5:
    LDX #$0F90
    STX $15F0
    JSR $&field_map.code_00C056

  loc_008CDE:
    LDA #$18
    TRB $04
    RTS 
}

code_008CE3 {
    PHB 
    LDA #$7E00
    PHA 
    PLB 
    PLB 
    LDA $90
    STA $AE
    LDY $92
    LDX #$2000
    STX $81
    SEP #$20
    LDA #$02
    TRB $04
    JSR $&code_00A20E
    STA $20
    REP #$20
    AND #$007F
    BEQ loc_008D14
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BA
    BRA loc_008D16

  loc_008D14:
    STZ $BA

  loc_008D16:
    LDX #$6000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $21
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BC
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    STA $23
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $C0
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $22
    REP #$20
    AND #$007F
    BEQ loc_008D6F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BE
    BRA loc_008D71

  loc_008D6F:
    STZ $BE

  loc_008D71:
    LDA $field_facing_speed
    BIT #$0080
    BNE loc_008DB3
    LDA $BE
    ORA $C0
    BIT #$8000
    BNE loc_008D84
    BRA loc_008DE8

  loc_008D84:
    BIT #$4000
    BNE loc_008DB1
    LDA $BA
    ORA $BC
    BIT #$C000
    BEQ loc_008D95
    BRL loc_008E20

  loc_008D95:
    LDA $BA
    JSR $&code_008E7E
    BCC loc_008D9F
    BRL loc_008E20

  loc_008D9F:
    LDA $BC
    JSR $&code_008E7E
    BCS loc_008E20
    SEP #$20
    LDA #$80
    TSB $field_facing_speed
    REP #$20
    BRA loc_008DE8

  loc_008DB1:
    BRA loc_008E20

  loc_008DB3:
    LDA $BE
    ORA $C0
    BIT #$4000
    BNE loc_008DBE
    BRA loc_008DE8

  loc_008DBE:
    BIT #$8000
    BNE loc_008E20
    LDA $BA
    ORA $BC
    BIT #$C000
    BNE loc_008E20
    LDA $BA
    JSR $&code_008E7E
    BCS loc_008E20
    LDA $BC
    JSR $&code_008E7E
    BCS loc_008E20
    SEP #$20
    LDA #$80
    EOR $field_facing_speed
    STA $field_facing_speed
    REP #$20
    BRA loc_008DE8

  loc_008DE8:
    LDA $BA
    STA $24
    LDA $BC
    STA $26
    LDA $BE
    STA $28
    LDA $C0
    STA $2A
    JSR $&code_008E63
    BCS loc_008E4E
    JSR $&code_00943C
    BCS loc_008E4E

  loc_008E02:
    JSR $&code_0095FE
    BCS loc_008E4E
    JSR $&code_008E8C
    JSR $&code_008FDC
    JSR $&code_0092A7
    JSR $&code_0092E8
    LDX $2A
    STX $26
    SEP #$20
    STZ $1B
    REP #$20
    PLB 
    CLC 
    RTS 

  loc_008E20:
    LDA $BA
    STA $24
    LDA $BC
    STA $26
    LDA $BE
    STA $28
    LDA $C0
    STA $2A
    LDA $04
    BIT #$0008
    BEQ loc_008E4E
    LDA $28
    ORA $2A
    AND #$C000
    CMP #$C000
    BEQ loc_008E4E
    LDA $field_facing_speed
    EOR #$0080
    STA $field_facing_speed
    BRA loc_008E51

  loc_008E4E:
    PLB 
    SEC 
    RTS 

  loc_008E51:
    JSR $&code_00943C
    BCS loc_008E58
    BRA loc_008E02

  loc_008E58:
    LDA $field_facing_speed
    EOR #$0080
    STA $field_facing_speed
    BRA loc_008E4E
}

code_008E63 {
    LDA $10FB
    AND $0D
    BEQ loc_008E75
    LDA $2A
    ORA $28
    BIT #$2000
    BEQ loc_008E75

  loc_008E73:
    SEC 
    RTS 

  loc_008E75:
    LDA $04
    BIT #$0008
    BNE loc_008E73
    CLC 
    RTS 
}

code_008E7E {
    BIT #$0600
    BNE loc_008E8A
    BIT #$0020
    BEQ loc_008E8A
    SEC 
    RTS 

  loc_008E8A:
    CLC 
    RTS 
}

code_008E8C {
    LDA $28
    BIT #$0400
    BEQ loc_008ED0
    BIT #$0200
    BEQ loc_008EC8
    BIT #$0100
    BNE loc_008ED0
    BIT #$0040
    BNE loc_008ED3
    BIT #$0020
    BEQ loc_008EAA
    BRL loc_008F3E

  loc_008EAA:
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B0AF
    BRL loc_008FAF

  loc_008EC8:
    SEP #$20
    LDA #$02
    TSB $04
    REP #$20

  loc_008ED0:
    BRL loc_008FAF

  loc_008ED3:
    LDA $24
    JSR $&code_00913A
    BCC loc_008EDD
    BRL loc_008FAF

  loc_008EDD:
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    DEC $AE
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B0D7
    LDA $28
    BIT #$0080
    BNE loc_008F11
    BRL loc_008FAF

  loc_008F11:
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    DEY 
    SEP #$20
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    DEC $AE
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B114
    BRA loc_008FAF

  loc_008F3E:
    LDA $24
    JSR $&code_009122
    BCS loc_008FAF
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    PHA 
    JSR $&code_00A0C7
    INC $AE
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    PLA 
    STA $94
    REP #$20
    DEC $AE
    JSR $&field_map.code_00B0D7
    LDA $28
    BIT #$0080
    BEQ loc_008FAF
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    DEY 
    SEP #$20
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    PHA 
    JSR $&code_00A0C7
    INC $AE
    JSR $&code_00A20E
    INC 
    INC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    PLA 
    STA $94
    REP #$20
    DEC $AE
    JSR $&field_map.code_00B114
    BRA loc_008FAF

  loc_008FAF:
    LDA $2A
    BIT #$0400
    BEQ loc_008FDB
    BIT #$0200
    BEQ loc_008FDB
    BIT #$0100
    BNE loc_008FDB
    LDA #$6000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    BRL field_map.code_00B151

  loc_008FDB:
    RTS 
}

code_008FDC {
    LDA $24
    BIT #$0400
    BEQ loc_009018
    BIT #$0200
    BEQ loc_009018
    BIT #$0100
    BNE loc_008FF0
    BRL loc_009018

  loc_008FF0:
    BIT #$0040
    BNE loc_00901B
    BIT #$0020
    BEQ loc_008FFD
    BRL loc_009086

  loc_008FFD:
    LDA #$2000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    SEP #$20
    JSR $&code_00A20E
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B1EF

  loc_009018:
    BRL loc_0090F5

  loc_00901B:
    LDA $28
    JSR $&code_00916A
    BCC loc_009025
    BRL loc_0090F5

  loc_009025:
    LDA #$2000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    SEP #$20
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    DEC $AE
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B217
    LDA $28
    BIT #$0080
    BNE loc_009059
    BRL loc_0090F5

  loc_009059:
    LDA #$2000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    DEY 
    SEP #$20
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    DEC $AE
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B252
    BRA loc_0090F5

  loc_009086:
    LDA $28
    JSR $&code_009152
    BCS loc_0090F5
    LDA #$2000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    SEP #$20
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    PHA 
    JSR $&code_00A0C7
    INC $AE
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    PLA 
    STA $94
    REP #$20
    DEC $AE
    JSR $&field_map.code_00B217
    LDA $28
    BIT #$0080
    BEQ loc_0090F5
    LDA #$2000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    DEY 
    SEP #$20
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    PHA 
    JSR $&code_00A0C7
    INC $AE
    JSR $&code_00A20E
    DEC 
    DEC 
    STA $94
    STA $95
    JSR $&code_00A0C7
    PLA 
    STA $94
    REP #$20
    DEC $AE
    JSR $&field_map.code_00B252

  loc_0090F5:
    LDA $26
    BIT #$0400
    BEQ loc_009121
    BIT #$0200
    BEQ loc_009121
    BIT #$0100
    BEQ loc_009121
    LDA #$6000
    STA $81
    LDA $90
    STA $AE
    LDY $92
    SEP #$20
    JSR $&code_00A20E
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    BRL field_map.code_00B303

  loc_009121:
    RTS 
}

code_009122 {
    BIT #$0400
    BEQ loc_009138
    BIT #$0200
    BEQ loc_009138
    BIT #$0100
    BNE loc_009138
    BIT #$0040
    BEQ loc_009138
    SEC 
    RTS 

  loc_009138:
    CLC 
    RTS 
}

code_00913A {
    BIT #$0400
    BEQ loc_009150
    BIT #$0200
    BEQ loc_009150
    BIT #$0100
    BNE loc_009150
    BIT #$0020
    BEQ loc_009150
    SEC 
    RTS 

  loc_009150:
    CLC 
    RTS 
}

code_009152 {
    BIT #$0400
    BEQ loc_009168
    BIT #$0200
    BEQ loc_009168
    BIT #$0100
    BEQ loc_009168
    BIT #$0040
    BEQ loc_009168
    SEC 
    RTS 

  loc_009168:
    CLC 
    RTS 
}

code_00916A {
    BIT #$0400
    BEQ loc_009180
    BIT #$0200
    BEQ loc_009180
    BIT #$0100
    BEQ loc_009180
    BIT #$0020
    BEQ loc_009180
    SEC 
    RTS 

  loc_009180:
    CLC 
    RTS 
}

code_009182 {
    SEP #$20
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDX #$6000
    STX $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    STA $23
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $2A
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $22
    REP #$20
    AND #$007F
    BEQ loc_0091CB
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $28
    BRA loc_0091CD

  loc_0091CB:
    STZ $28

  loc_0091CD:
    LDA $11A0
    BIT #$0080
    BNE loc_0091DE
    LDA $2A
    BIT #$8000
    BNE loc_009238
    BRA loc_0091E5

  loc_0091DE:
    LDA $2A
    BIT #$4000
    BNE loc_009238

  loc_0091E5:
    LDA $28
    BIT #$8000
    BEQ loc_009238
    BIT #$4000
    BEQ loc_009238
    BIT #$0400
    BEQ loc_009238
    BIT #$0200
    BEQ loc_009238
    BIT #$0100
    BNE loc_00921D
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B0AF
    BRA loc_009238

  loc_00921D:
    LDA #$2000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B0AF

  loc_009238:
    LDA $2A
    BIT #$8000
    BEQ loc_00928B
    BIT #$4000
    BEQ loc_00928B
    BIT #$0400
    BEQ loc_00928B
    BIT #$0200
    BEQ loc_00928B
    BIT #$0100
    BNE loc_009270
    LDA #$6000
    STA $81
    LDA $AA
    STA $AE
    LDA $AC
    SEP #$20
    JSR $&code_00A20E
    INC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B151
    BRA loc_00928B

  loc_009270:
    LDA #$6000
    STA $81
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    DEC 
    STA $94
    JSR $&code_00A0C7
    REP #$20
    JSR $&field_map.code_00B151

  loc_00928B:
    PLB 
    RTS 
}

code_00928D {
    LDA $BE
    BIT #$0400
    BEQ loc_0092A5
    BIT #$0200
    BEQ loc_0092A5
    LDA $BA
    AND #$0600
    CMP #$0600
    BEQ loc_0092A5
    SEC 
    RTS 

  loc_0092A5:
    CLC 
    RTS 
}

code_0092A7 {
    LDA $2A
    BIT #$0400
    BNE loc_0092C4
    BIT #$0200
    BEQ loc_0092C4
    AND #$01E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    SEP #$20
    ORA #$80
    STA $1F
    REP #$20
    RTS 

  loc_0092C4:
    LDA $28
    BIT #$0400
    BNE loc_0092E1
    BIT #$0200
    BEQ loc_0092E1
    AND #$01E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    SEP #$20
    ORA #$80
    STA $1F
    REP #$20
    RTS 

  loc_0092E1:
    SEP #$20
    STZ $1F
    REP #$20
    RTS 
}

code_0092E8 {
    LDA #$0018
    TRB $1A
    LDA $2A
    ORA $28
    AND #$1800
    XBA 
    TSB $1A
    LDA $2A
    JSR $&code_008E7E
    BCS loc_00930D
    LDA $28
    JSR $&code_008E7E
    BCS loc_00930D
    SEP #$20
    LDA $1A
    AND #$7F
    BRA loc_009313

  loc_00930D:
    SEP #$20
    LDA $1A
    ORA #$80

  loc_009313:
    STA $1A
    REP #$20
    RTS 
}

code_009318 {
    PHB 
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $100B
    AND $0D
    STA $90
    STA $AE
    LDA $100C
    AND $0D
    TAY 
    STA $92
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $20
    STA $22
    REP #$20
    AND #$007F
    BEQ loc_009354
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $24
    STA $28
    BRA loc_009356

  loc_009354:
    STZ $24

  loc_009356:
    LDX #$6000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $21
    STA $23
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $26
    STA $2A
    JSR $&code_0092E8
    SEP #$20
    LDA $20
    BMI loc_00938F
    LDA $21
    BMI loc_00938F
    LDA $04
    BIT #$40
    BEQ loc_00938D
    AND #$BF
    STA $04

  loc_00938D:
    PLB 
    RTS 

  loc_00938F:
    LDA $04
    BIT #$40
    BNE loc_00938D
    ORA #$40
    STA $04
    PLB 
    RTS 
}

code_00939B {
    PHB 
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $90
    STA $AE
    LDY $92
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $20
    STA $22
    REP #$20
    AND #$007F
    BEQ loc_0093CA
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $24
    BRA loc_0093CC

  loc_0093CA:
    STZ $24

  loc_0093CC:
    LDX #$6000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $21
    STA $23
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $26
    BIT #$8000
    BEQ loc_009402
    BIT #$4000
    BNE loc_009410
    SEP #$20
    LDA #$80
    LDX $CE
    ORA $1165, X
    STA $1165, X
    BRA loc_00941C

  loc_009402:
    SEP #$20
    LDA #$7F
    LDX $CE
    AND $1165, X
    STA $1165, X
    BRA loc_00941C

  loc_009410:
    SEP #$20
    LDA #$80
    LDX $CE
    ORA $1165, X
    STA $1165, X

  loc_00941C:
    REP #$20
    LDA $24
    ORA $26
    AND #$1800
    XBA 
    SEP #$20
    PHA 
    LDX $CE
    LDA $1400, X
    AND #$E7
    STA $1400, X
    PLA 
    ORA $1400, X
    STA $1400, X
    PLB 
    RTS 
}

code_00943C {
    LDA $F6
    BIT #$0001
    BNE loc_0094A6
    JSR $&code_0094CC
    BCS loc_00944B
    BRL loc_0094CA

  loc_00944B:
    TXA 
    LSR 
    TAX 
    LDA $1165, X
    BIT #$0040
    BNE loc_0094CA
    EOR $field_facing_speed
    BIT #$0080
    BEQ loc_009475
    LDA $26
    ORA $24
    AND #$C000
    BNE loc_0094CA
    LDA $26
    JSR $&code_008E7E
    BCS loc_0094CA
    LDA $24
    JSR $&code_008E7E
    BCS loc_0094CA

  loc_009475:
    TXA 
    SEP #$20
    STA $15F9
    REP #$20
    LDA $145D, X
    BIT #$0080
    BNE loc_0094A8
    TXA 
    ASL 
    TAX 
    LDA $147C, X
    STA $F0
    SEP #$20
    LDA #$C1
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20

  loc_0094A6:
    SEC 
    RTS 

  loc_0094A8:
    CLC 
    TXA 
    ASL 
    TAX 
    LDA $147C, X
    STA $F0
    SEP #$20
    LDA #$C1
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20

  loc_0094CA:
    CLC 
    RTS 
}

code_0094CC {
    LDA $7C
    AND $0D
    BEQ loc_0094EA
    DEC 
    ASL 
    TAX 
    LDA $AC
    AND $0D
    XBA 
    ORA $AA

  loc_0094DC:
    CMP $1127, X
    BEQ loc_0094EC
    CPX #$0000
    BEQ loc_0094EA
    DEX 
    DEX 
    BRA loc_0094DC

  loc_0094EA:
    CLC 
    RTS 

  loc_0094EC:
    SEC 
    RTS 
}

code_0094EE {
    LDA $7C
    AND $0D
    BEQ loc_009527
    DEC 
    ASL 
    TAX 
    LDA $AC
    AND $0D
    XBA 
    ORA $AA
    STA $94

  loc_009500:
    LDA $1127, X
    CMP $94
    BEQ loc_009529
    XBA 
    SEP #$20
    INC 
    REP #$20
    XBA 
    CMP $94
    BEQ loc_009529
    XBA 
    SEP #$20
    DEC 
    DEC 
    REP #$20
    XBA 
    CMP $94
    BEQ loc_009529

  loc_00951E:
    CPX #$0000
    BEQ loc_009527
    DEX 
    DEX 
    BRA loc_009500

  loc_009527:
    CLC 
    RTS 

  loc_009529:
    TXA 
    LSR 
    CMP $CE
    BEQ loc_00951E
    SEC 
    RTS 
}

code_009531 {
    LDA $AC
    XBA 
    ORA $AA
    CMP $global_coord_x
    BNE loc_00955F
    LDX $CE
    LDA $1165, X
    EOR $field_facing_speed
    BIT #$0080
    BEQ loc_009596
    LDA $26
    ORA $24
    AND #$C000
    BNE loc_00955F
    LDA $26
    JSR $&code_008E7E
    BCS loc_00955F
    LDA $24
    JSR $&code_008E7E
    BCC loc_009596

  loc_00955F:
    CLC 
    RTS 
}

code_009561 {
    BIT #$0040
    BNE loc_009569
    BRL loc_009594

  loc_009569:
    SEP #$20
    LDA $CE
    STA $15F9
    REP #$20
    LDA $CE
    ASL 
    TAX 
    LDA $147C, X
    STA $F0
    SEP #$20
    LDA #$81
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20

  loc_009594:
    SEC 
    RTS 

  loc_009596:
    SEP #$20
    LDA $CE
    STA $15F9
    REP #$20
    LDX $CE
    LDA $145D, X
    BIT #$0080
    BEQ code_009561
    LDA $CE
    ASL 
    TAX 
    LDA $147C, X
    STA $F0
    SEP #$20
    LDA #$81
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20
    CLC 
    RTS 
}

code_0095CD {
    LDA $04
    BIT #$0004
    BNE loc_0095EA
    LDX $CE
    LDA $143E, X
    BIT #$0080
    BEQ loc_0095E5
    LDA #$0004
    TSB $04
    BRA loc_0095EA

  loc_0095E5:
    JSR $&code_0094CC
    BRA loc_0095ED

  loc_0095EA:
    JSR $&code_0094EE

  loc_0095ED:
    BCC loc_0095FC
    TXA 
    LSR 
    TAX 
    LDA $1165, X
    BIT #$0040
    BNE loc_0095FC
    SEC 
    RTS 

  loc_0095FC:
    CLC 
    RTS 
}

code_0095FE {
    LDA $F6
    BIT #$0001
    BNE loc_009631
    JSR $&code_009645
    BCC loc_009631
    LDA $04
    BIT #$0010
    BNE loc_009633
    INX 
    INX 
    LDA $153A, X
    STA $F0
    SEP #$20
    LDA #$41
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20

  loc_009631:
    CLC 
    RTS 

  loc_009633:
    SEC 
    RTS 
}

code_009635 {
    LDA $F6
    BIT #$0001
    BNE loc_009643
    JSR $&code_009645
    BCS loc_009643
    CLC 
    RTS 

  loc_009643:
    SEC 
    RTS 
}

code_009645 {
    LDX $8B
    BEQ loc_00965D
    LDA $AC
    XBA 
    ORA $AA
    LDX $0E

  loc_009650:
    CMP $153A, X
    BEQ loc_00965F
    INX 
    INX 
    INX 
    INX 
    CPX $8B
    BNE loc_009650

  loc_00965D:
    CLC 
    RTS 

  loc_00965F:
    SEC 
    RTS 
}

code_009661 {
    PHX 
    PHB 
    LDA #$7E
    PHA 
    PLB 
    REP #$20
    LDA $90
    STA $AE
    LDY $92
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $20
    REP #$20
    AND #$007F
    BEQ loc_00968F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BA
    BRA loc_009691

  loc_00968F:
    STZ $BA

  loc_009691:
    LDX #$6000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $21
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BC
    LDA $AA
    STA $AE
    LDY $AC
    SEP #$20
    JSR $&code_00A20E
    STA $23
    REP #$20
    AND #$007F
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $C0
    LDX #$2000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    STA $22
    REP #$20
    AND #$007F
    BEQ loc_0096EA
    ASL 
    CLC 
    ADC $E4
    TAX 
    LDA $@field_map_tables.field_tile_atlas_descriptors+2000, X
    STA $BE
    BRA loc_0096EC

  loc_0096EA:
    STZ $BE

  loc_0096EC:
    SEP #$20
    LDX $CE
    LDA $1165, X
    BIT #$80
    BNE loc_00972D
    REP #$20
    LDA $BE
    ORA $C0
    BIT #$8000
    BNE loc_009704
    BRA loc_00976C

  loc_009704:
    BIT #$4000
    BNE loc_009763
    LDA $BA
    ORA $BC
    BIT #$C000
    BNE loc_009763
    LDA $BA
    JSR $&code_008E7E
    BCS loc_009763
    LDA $BC
    JSR $&code_008E7E
    BCS loc_009763
    LDA #$0080
    LDX $CE
    ORA $1165, X
    STA $1165, X
    BRA loc_00976C

  loc_00972D:
    REP #$20
    LDA $BE
    ORA $C0
    BIT #$4000
    BNE loc_00973A
    BRA loc_00976C

  loc_00973A:
    BIT #$8000
    BNE loc_009763
    LDA $BA
    ORA $BC
    BIT #$C000
    BNE loc_009763
    LDA $BA
    JSR $&code_008E7E
    BCS loc_009763
    LDA $BC
    JSR $&code_008E7E
    BCS loc_009763
    LDA #$0080
    LDX $CE
    EOR $1165, X
    STA $1165, X
    BRA loc_00976C

  loc_009763:
    JSR $&code_0097EE
    SEP #$20
    PLB 
    PLX 
    SEC 
    RTS 

  loc_00976C:
    JSR $&code_009531
    BCS loc_009763
    JSR $&code_0095CD
    BCS loc_009763
    JSR $&code_009635
    BCS loc_009763
    JSR $&code_00928D
    BCS loc_009763
    JSR $&code_00980D
    BCS loc_009763
    JSR $&code_00978C
    PLB 
    PLX 
    CLC 
    RTS 
}

code_00978C {
    LDA $BA
    ORA $BC
    ORA $BE
    ORA $C0
    AND #$1800
    XBA 
    SEP #$20
    PHA 
    LDX $CE
    LDA $1400, X
    AND #$E7
    STA $1400, X
    PLA 
    ORA $1400, X
    STA $1400, X
    REP #$20
    LDA $BA
    JSR $&code_008E7E
    BCS loc_0097E1
    LDA $BC
    JSR $&code_008E7E
    BCS loc_0097E1
    LDA $BE
    JSR $&code_008E7E
    BCS loc_0097E1
    LDA $C0
    JSR $&code_008E7E
    BCS loc_0097E1
    SEP #$20
    LDX $CE
    LDA $1400, X
    BIT #$40
    BNE loc_0097DB
    AND #$7F
    STA $1400, X
    RTS 

  loc_0097DB:
    AND #$BF
    STA $1400, X
    RTS 

  loc_0097E1:
    SEP #$20
    LDX $CE
    LDA $1400, X
    ORA #$C0
    STA $1400, X
    RTS 
}

code_0097EE {
    LDA $BA
    ORA $BC
    AND #$1800
    XBA 
    SEP #$20
    PHA 
    LDX $CE
    LDA $1400, X
    AND #$E7
    STA $1400, X
    PLA 
    ORA $1400, X
    STA $1400, X
    REP #$20
    RTS 
}

code_00980D {
    LDA $BE
    ORA $C0
    BIT #$2000
    BEQ loc_009822
    LDX $CE
    LDA $143E, X
    BIT #$0040
    BEQ loc_009822
    SEC 
    RTS 

  loc_009822:
    CLC 
    RTS 
}

code_009824 {
    LDA $F6
    BIT #$0001
    BNE loc_00987D
    JSR $&code_00987F
    BCC loc_00987C
    LDA $11A0
    BIT #$0080
    BNE loc_009841
    LDA $2A
    BIT #$8000
    BNE loc_00987C
    BRA loc_009848

  loc_009841:
    LDA $2A
    BIT #$4000
    BNE loc_00987C

  loc_009848:
    LDA $@map_record_index.bank18_pointer_table, X
    AND $0D
    ASL 
    TAX 
    LDA $@map_lookup_table.bank18_lookup_table, X
    STA $F0
    SEP #$20
    LDA $11A0
    AND #$30
    LSR 
    LSR 
    LSR 
    LSR 
    STA $15FA
    LDA #$41
    STA $F6
    LDA #$10
    STA $F7
    LDX #$0004
    STX $0A
    LDA $26
    STA $15FD
    JSR $&field_map.code_00C1AD
    REP #$20
    SEC 

  loc_00987C:
    RTS 

  loc_00987D:
    SEC 
    RTS 
}

code_00987F {
    LDX $E8
    LDA $@map_record_index.bank18_pointer_table, X
    INX 
    AND $0D
    BEQ loc_0098A0
    STA $96
    LDA $AC
    XBA 
    ORA $AA

  loc_009891:
    CMP $@map_record_index.bank18_pointer_table, X
    BEQ loc_0098A2
    DEC $96
    BEQ loc_0098A0
    INX 
    INX 
    INX 
    BRA loc_009891

  loc_0098A0:
    CLC 
    RTS 

  loc_0098A2:
    INX 
    INX 
    SEC 
    RTS 
}

code_0098A6 {
    LDA #$0003
    ASL 
    TAX 
    LDA $AC
    AND $0D
    XBA 
    ORA $AA

  loc_0098B2:
    CMP $1127, X
    BEQ loc_0098C0
    CPX #$0000
    BEQ loc_009900
    DEX 
    DEX 
    BRA loc_0098B2

  loc_0098C0:
    TXA 
    LSR 
    TAX 
    LDA $1165, X
    BIT #$0040
    BNE loc_009900
    TXA 
    INC 
    AND #$000F
    ORA #$0F90
    STA $15F0
    SEP #$20
    JSR $&field_map.code_00C056
    JSR $&code_009318
    REP #$20
    LDA $24
    ORA $26
    AND #$C000
    BEQ loc_0098FE
    BIT #$8000
    BEQ loc_0098F7
    SEP #$20
    LDA #$80
    TSB $11A0
    BRA loc_0098FE

  loc_0098F7:
    SEP #$20
    LDA #$80
    TRB $11A0

  loc_0098FE:
    SEC 
    RTS 

  loc_009900:
    CLC 
    RTS 
}

code_009902 {
    LDA $global_coord_x
    REP #$20
    AND $0D
    STA $90
    STA $AA
    LDA $global_coord_y
    AND $0D
    STA $92
    STA $AC
    LDA $field_facing_speed
    BIT #$0020
    BEQ loc_00992B
    BIT #$0010
    BEQ loc_009927
    DEC $AA
    BRA loc_009936

  loc_009927:
    INC $AA
    BRA loc_009936

  loc_00992B:
    BIT #$0010
    BEQ loc_009934
    DEC $AC
    BRA loc_009936

  loc_009934:
    INC $AC

  loc_009936:
    JSR $&code_00943C
    BCS loc_00994D
    JSR $&code_009182
    JSR $&code_009824
    BCS loc_00994D
    LDA $10FC
    AND $0D
    BNE loc_00994D
    JSR $&code_0098A6

  loc_00994D:
    SEP #$20
    RTS 
}
---------------------------------------------

binary_009950 [
  &binary_009A07   ;00
  &code_009B80   ;01
  &code_009C2C   ;02
  &code_009BC2   ;03
  &code_009CA4   ;04
  &code_009D0F   ;05
  &code_009D5F   ;06
  &code_009D9D   ;07
  &code_009E20   ;08
  &code_009E20   ;09
  &code_009E20   ;0A
  &code_009E20   ;0B
  &code_009EB2   ;0C
  &code_009EFC   ;0D
  &code_009F4E   ;0E
  &code_009FAE   ;0F
]
---------------------------------------------

code_list_009970 [
  &code_00A0C7   ;00
  &code_00A141   ;01
  &binary_00A0E6   ;02
  &code_00A180   ;03
]
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_009978 {
    PHB 
    LDX #$6000
    STX $81
    REP #$20
    LDA $15E6
    BMI loc_009994
    ORA #$8000
    STA $85
    SEP #$20
    LDA #$16
    STA $87
    PHA 
    PLB 
    BRA loc_00999E

  loc_009994:
    STA $85
    SEP #$20
    LDA #$17
    STA $87
    PHA 
    PLB 

  loc_00999E:
    JSR $&code_0099CB
    LDX #$2000
    STX $81
    REP #$20
    LDA $15E4
    BMI loc_0099BC
    ORA #$8000
    STA $85
    SEP #$20
    LDA #$16
    STA $87
    PHA 
    PLB 
    BRA loc_0099C6

  loc_0099BC:
    STA $85
    SEP #$20
    LDA #$17
    STA $87
    PHA 
    PLB 

  loc_0099C6:
    JSR $&code_0099CB
    PLB 
    RTS 
}

code_0099CB {
    JSR $&code_00A08F

  loc_0099CE:
    LDA ($85)
    BEQ loc_009A06
    STA $83
    REP #$20
    AND #$0003
    ASL 
    STA $89
    SEP #$20
    LDA $83
    LSR 
    LSR 
    LSR 
    REP #$20
    INC $85
    AND #$00FE
    TAX 
    SEP #$20
    PHB 
    JSR ($&binary_009950, X)
    PLB 
    LDA $83
    BIT #$01
    BEQ loc_0099CE
    BIT #$F0
    BEQ loc_0099CE
    REP #$20
    INC $EA
    INC $EA
    SEP #$20
    BRA loc_0099CE

  loc_009A06:
    RTS 
}
---------------------------------------------

binary_009A07 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CMP #$04
    BNE loc_009A1C
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    RTS 

  loc_009A1C:
    CMP #$05
    BNE loc_009A2B
    LDA ($85)
    STA $95
    REP #$20
    INC $85
    SEP #$20
    RTS 

  loc_009A2B:
    CMP #$06
    BNE loc_009A3D
    REP #$20
    LDA ($85)
    XBA 
    STA $96
    INC $85
    INC $85
    SEP #$20
    RTS 

  loc_009A3D:
    CMP #$07
    BNE loc_009A48
    LDA #$7E
    PHA 
    PLB 
    BRL loc_00A237

  loc_009A48:
    CMP #$08
    BNE loc_009A5D
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    LDA #$7E
    PHA 
    PLB 
    BRL loc_00A249

  loc_009A5D:
    CMP #$01
    BNE loc_009AAA
    LDA ($85)
    REP #$20
    INC $85
    SEP #$20
    STA $BA
    LSR 
    REP #$20
    AND $0D
    TAX 
    SEP #$20
    LDA $region_unlock_word, X
    STA $B6
    LDA $BA
    BIT #$01
    BNE loc_009A86
    LDA $B6
    LSR 
    LSR 
    LSR 
    LSR 
    BRA loc_009A8A

  loc_009A86:
    LDA $B6
    AND #$0F

  loc_009A8A:
    STA $B6
    LDA ($85)
    REP #$20
    INC $85
    SEP #$20
    STA $B8
    AND #$0F
    CMP $B6
    BCC loc_009AAB
    LDA $B8
    LSR 
    LSR 
    LSR 
    LSR 
    STA $B8
    LDA $B6
    CMP $B8
    BCC loc_009AAB

  loc_009AAA:
    RTS 

  loc_009AAB:
    LDA ($85)
    BNE loc_009AB6
    REP #$20
    INC $85
    SEP #$20
    RTS 

  loc_009AB6:
    STA $83
    REP #$20
    INC $85
    SEP #$20
    AND #$F0
    BNE loc_009B04
    LDA $83
    CMP #$03
    BNE loc_009AD1
    REP #$20
    INC $85
    INC $85
    SEP #$20
    RTS 

  loc_009AD1:
    CMP #$04
    BNE loc_009ADC
    REP #$20
    INC $85
    SEP #$20
    RTS 

  loc_009ADC:
    CMP #$05
    BNE loc_009AE7
    REP #$20
    INC $85
    SEP #$20
    RTS 

  loc_009AE7:
    CMP #$06
    BNE loc_009AF4
    REP #$20
    INC $85
    INC $85
    SEP #$20
    RTS 

  loc_009AF4:
    CMP #$07
    BNE loc_009AF9
    RTS 

  loc_009AF9:
    CMP #$08
    BNE loc_009B03
    REP #$20
    INC $85
    SEP #$20

  loc_009B03:
    RTS 

  loc_009B04:
    CMP #$10
    BNE loc_009B21

  loc_009B08:
    LDA $83
    BIT #$08
    BEQ loc_009B16
    REP #$20
    INC $85
    INC $85
    SEP #$20

  loc_009B16:
    BIT #$04
    BEQ loc_009B20
    REP #$20
    INC $85
    SEP #$20

  loc_009B20:
    RTS 

  loc_009B21:
    CMP #$60
    BEQ loc_009B08
    CMP #$C0
    BEQ loc_009B08
    CMP #$D0
    BEQ loc_009B08
    CMP #$E0
    BEQ loc_009B08
    CMP #$F0
    BEQ loc_009B08
    CMP #$20
    BNE loc_009B43

  loc_009B39:
    REP #$20
    INC $85
    INC $85
    SEP #$20
    BRA loc_009B08

  loc_009B43:
    CMP #$30
    BEQ loc_009B39
    CMP #$40
    BEQ loc_009B39
    CMP #$70
    BEQ loc_009B39
    CMP #$50
    BNE loc_009B5B
    REP #$20
    INC $85
    SEP #$20
    BRA loc_009B08

  loc_009B5B:
    REP #$20
    INC $85
    INC $85
    SEP #$20
    LDA $83
    BIT #$08
    BEQ loc_009B75
    REP #$20
    INC $85
    INC $85
    INC $85
    INC $85
    SEP #$20

  loc_009B75:
    BIT #$04
    BEQ loc_009B7F
    REP #$20
    INC $85
    SEP #$20

  loc_009B7F:
    RTS 
}

code_009B80 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009BA6
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009BA6:
    BIT #$04
    BEQ loc_009BB6
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 

  loc_009BB6:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A295
    INC $90
    INC $90
    RTS 
}

code_009BC2 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009BE8
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009BE8:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $AC
    STZ $AD
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009C14
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009C14:
    LDA #$7E
    PHA 
    PLB 
    LDA $90
    CMP $AA
    BEQ loc_009C2A
    LDA $92
    CMP $AC
    BEQ loc_009C27
    BRL loc_00A301

  loc_009C27:
    BRL loc_009C9A

  loc_009C2A:
    BRA loc_009C91
}

code_009C2C {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009C52
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009C52:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $AC
    STZ $AD
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009C7E
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009C7E:
    LDA #$7E
    PHA 
    PLB 
    LDA $90
    CMP $AA
    BEQ loc_009C91
    LDA $92
    CMP $AC
    BEQ loc_009C9A
    BRL code_00A42D

  loc_009C91:
    LDA $92
    CMP $AC
    BEQ loc_009C9D
    BRL code_00A2D2

  loc_009C9A:
    BRL code_00A2A0

  loc_009C9D:
    BRL code_00A295

  loc_009CA0:
    BRA loc_009C91

  loc_009CA2:
    BRA loc_009C9A
}

code_009CA4 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009CCA
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009CCA:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $AC
    STZ $AD
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009CF6
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009CF6:
    LDA #$7E
    PHA 
    PLB 
    LDA $90
    CMP $AA
    BEQ loc_009CA0
    LDA $92
    CMP $AC
    BEQ loc_009CA2
    BRL loc_00A339

  loc_009D09:
    BRL loc_009C91

  loc_009D0C:
    BRL loc_009C9A
}

code_009D0F {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009D35
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009D35:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009D55
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009D55:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A35C
    DEC $92
    RTS 
}

code_009D5F {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009D85
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009D85:
    BIT #$04
    BEQ loc_009D96
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009D96:
    LDA #$7E
    PHA 
    PLB 
    BRL loc_00A54F
}

code_009D9D {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009DC3
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009DC3:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $AC
    STZ $AD
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009DEF
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009DEF:
    LDA #$7E
    PHA 
    PLB 
    LDA $90
    CMP $AA
    BEQ loc_009E04
    LDA $92
    CMP $AC
    BEQ loc_009E0F
    JSR $&code_00A42D
    BRA loc_009E17

  loc_009E04:
    LDA $92
    CMP $AC
    BEQ loc_009E14
    JSR $&code_00A2D2
    BRA loc_009E17

  loc_009E0F:
    JSR $&code_00A2A0
    BRA loc_009E17

  loc_009E14:
    JSR $&code_00A295

  loc_009E17:
    LDA $AA
    STA $90
    LDA $AC
    STA $92
    RTS 
}

code_009E20 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009E66
    PHA 
    LDA ($85)
    STA $98
    STZ $99
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $9A
    STZ $9B
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $9C
    STZ $9D
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $9E
    STZ $9F
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009E66:
    PHA 
    LDA ($85)
    STA $AA
    STZ $AB
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $AC
    STZ $AD
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 
    BIT #$04
    BEQ loc_009E92
    PHA 
    LDA ($85)
    STA $95
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009E92:
    LDA #$7E
    PHA 
    PLB 
    LDA $83
    AND #$F0
    CMP #$80
    BEQ loc_009EA9
    CMP #$90
    BEQ loc_009EAC
    CMP #$A0
    BEQ loc_009EAF
    BRL loc_00A7BF

  loc_009EA9:
    BRL loc_00A5C0

  loc_009EAC:
    BRL loc_00A70B

  loc_009EAF:
    BRL loc_00A764
}

code_009EB2 {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009ED8
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009ED8:
    BIT #$04
    BEQ loc_009EE9
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009EE9:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    INC $90
    DEC $94
    RTS 
}

code_009EFC {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009F22
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009F22:
    BIT #$04
    BEQ loc_009F33
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009F33:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A295
    INC $92
    INC $94
    INC $94
    JSR $&code_00A295
    INC $90
    INC $90
    DEC $92
    DEC $94
    DEC $94
    RTS 
}

code_009F4E {
    LDA $87
    PHA 
    PLB 
    LDA $83
    CLC 
    BIT #$08
    BEQ loc_009F74
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009F74:
    BIT #$04
    BEQ loc_009F85
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009F85:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $90
    INC $92
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $92
    INC $90
    DEC $94
    DEC $94
    DEC $94
    RTS 
}

code_009FAE {
    LDA $87
    PHA 
    PLB 
    LDA $83
    BIT #$08
    BEQ loc_009FD3
    PHA 
    LDA ($85)
    STA $90
    STZ $91
    REP #$20
    INC $85
    SEP #$20
    LDA ($85)
    STA $92
    STZ $93
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009FD3:
    BIT #$04
    BEQ loc_009FE4
    PHA 
    LDA ($85)
    STA $94
    REP #$20
    INC $85
    SEP #$20
    PLA 
    CLC 

  loc_009FE4:
    LDA #$7E
    PHA 
    PLB 
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $90
    INC $92
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $92
    INC $90
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    INC $92
    DEC $90
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $90
    DEC $90
    DEC $90
    INC $92
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $90
    INC $92
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    DEC $92
    INC $90
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    INC $92
    DEC $90
    INC $94
    JSR $&code_00A295
    INC $90
    INC $94
    JSR $&code_00A295
    INC $90
    DEC $92
    DEC $92
    DEC $92
    SEP #$20
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    DEC $94
    RTS 
}
---------------------------------------------

code_00A08F {
    REP #$20
    STZ $90
    STZ $92
    STZ $94
    STZ $98
    STZ $9A
    STZ $9C
    STZ $9E
    STZ $AE
    STZ $B0
    STZ $B4
    STZ $B6
    STZ $B8
    STZ $BA
    STZ $BC
    STZ $BE
    STZ $C0
    STZ $C2
    STZ $C4
    STZ $C6
    STZ $C8
    STZ $CA
    STZ $CC
    STZ $CE
    LDA #$5A5A
    STA $96
    SEP #$20
    RTS 
}

code_00A0C7 {
    LDA $AE
    BMI loc_00A0E2
    REP #$20
    TYA 
    BIT #$0080
    BNE loc_00A0E3
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA $94
    STA ($A0)

  loc_00A0E2:
    RTS 

  loc_00A0E3:
    SEP #$20
    RTS 
}
---------------------------------------------

binary_00A0E6 [
  #A5   ;00
  #AE   ;01
  #30   ;02
  #32   ;03
  #C2   ;04
  #20   ;05
  #29   ;06
  #03   ;07
  #00   ;08
  #0A   ;09
  #AA   ;0A
  #BF   ;0B
  #31   ;0C
  #A1   ;0D
  #01   ;0E
  #85   ;0F
  #C6   ;10
  #98   ;11
  #89   ;12
  #80   ;13
  #00   ;14
  #D0   ;15
  #20   ;16
  #29   ;17
  #03   ;18
  #00   ;19
  #0A   ;1A
  #AA   ;1B
  #BF   ;1C
  #39   ;1D
  #A1   ;1E
  #01   ;1F
  #25   ;20
  #C6   ;21
  #25   ;22
  #96   ;23
  #D0   ;24
  #14   ;25
  #98   ;26
  #EB   ;27
  #4A   ;28
  #18   ;29
  #65   ;2A
  #AE   ;2B
  #65   ;2C
  #81   ;2D
  #85   ;2E
  #A0   ;2F
  #E2   ;30
  #20   ;31
  #A5   ;32
  #95   ;33
  #92   ;34
  #A0   ;35
  #60   ;36
  #E2   ;37
  #20   ;38
  #60   ;39
  #98   ;3A
  #EB   ;3B
  #4A   ;3C
  #18   ;3D
  #65   ;3E
  #AE   ;3F
  #65   ;40
  #81   ;41
  #85   ;42
  #A0   ;43
  #E2   ;44
  #20   ;45
  #A5   ;46
  #94   ;47
  #92   ;48
  #A0   ;49
  #60   ;4A
  #88   ;4B
  #88   ;4C
  #44   ;4D
  #44   ;4E
  #22   ;4F
  #22   ;50
  #11   ;51
  #11   ;52
  #00   ;53
  #F0   ;54
  #00   ;55
  #0F   ;56
  #F0   ;57
  #00   ;58
  #0F   ;59
  #00   ;5A
]

code_00A141 {
    LDA $AE
    BMI loc_00A17F
    REP #$20
    TYA 
    BIT #$0080
    BNE loc_00A17D
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA $94
    STA ($A0)
    REP #$20
    LDX $8B
    LDA $AE
    STA $153A, X
    INC $8B
    INX 
    TYA 
    STA $153A, X
    INC $8B
    LDX $EA
    LDA $@map_record_index.bank18_pointer_table, X
    LDX $8B
    STA $153A, X
    INC $8B
    INC $8B

  loc_00A17D:
    SEP #$20

  loc_00A17F:
    RTS 
}

code_00A180 {
    LDA $AE
    BMI loc_00A1D9
    REP #$20
    AND #$0003
    ASL 
    TAX 
    LDA $@binary_00A0E6+4B, X
    STA $C6
    TYA 
    BIT #$0080
    BNE loc_00A1D7
    AND #$0003
    ASL 
    TAX 
    LDA $@binary_00A0E6+53, X
    AND $C6
    AND $96
    BNE loc_00A1DA
    TYA 
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA $95
    STA ($A0)
    REP #$20
    LDX $8B
    LDA $AE
    STA $153A, X
    INC $8B
    INX 
    TYA 
    STA $153A, X
    INC $8B
    LDX $EA
    LDA $@map_record_index.bank18_pointer_table, X
    LDX $8B
    STA $153A, X
    INC $8B
    INC $8B

  loc_00A1D7:
    SEP #$20

  loc_00A1D9:
    RTS 

  loc_00A1DA:
    TYA 
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA $94
    STA ($A0)
    REP #$20
    LDX $8B
    LDA $AE
    STA $153A, X
    INC $8B
    INX 
    TYA 
    STA $153A, X
    INC $8B
    LDX $EA
    LDA $@map_record_index.bank18_pointer_table, X
    LDX $8B
    STA $153A, X
    INC $8B
    INC $8B
    SEP #$20
    RTS 
}
---------------------------------------------

code_00A20E {
    REP #$20
    TYA 
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA ($A0)
    RTS 
}
---------------------------------------------

binary_00A21F {
    REP #$20
    TYA 
    XBA 
    LSR 
    CLC 
    ADC $AE
    ADC $81
    STA $A0
    SEP #$20
    LDA ($A0)
    CMP $95
    BEQ loc_00A235
    CLC 
    RTS 

  loc_00A235:
    SEC 
    RTS 

  loc_00A237:
    LDY $81
    STY $A0
    LDA $94
    LDY #$4000
    DEY 

  loc_00A241:
    STA ($A0), Y
    DEY 
    BNE loc_00A241
    STA ($A0), Y
    RTS 

  loc_00A249:
    LDY $81
    STY $A0
    LDY $0E

  loc_00A24F:
    STZ $AE

  loc_00A251:
    LDA $AE
    REP #$20
    AND #$0003
    ASL 
    TAX 
    LDA $@binary_00A0E6+4B, X
    STA $C6
    TYA 
    AND #$0003
    ASL 
    TAX 
    LDA $@binary_00A0E6+53, X
    AND $C6
    AND $96
    BNE loc_00A276
    SEP #$20
    LDA $95
    BRA loc_00A27A

  loc_00A276:
    SEP #$20
    LDA $94

  loc_00A27A:
    STA ($A0)
    REP #$20
    INC $A0
    SEP #$20
    LDA $AE
    CMP #$7F
    BCS loc_00A28C
    INC $AE
    BRA loc_00A251

  loc_00A28C:
    CPY #$007F
    BCS loc_00A294
    INY 
    BRA loc_00A24F

  loc_00A294:
    RTS 
}

code_00A295 {
    LDA $90
    STA $AE
    LDY $92
    LDX $89
    JMP ($&code_list_009970, X)
}

code_00A2A0 {
    LDA $90
    CMP $AA
    BCC loc_00A2B2
    STA $B6
    STZ $B7
    LDA $AA
    STA $B4
    STZ $B5
    BRA loc_00A2BC

  loc_00A2B2:
    STA $B4
    STZ $B5
    LDA $AA
    STA $B6
    STZ $B5

  loc_00A2BC:
    LDY $92
    LDA $B6
    STA $AE

  loc_00A2C2:
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $AE
    CMP $B4
    BEQ loc_00A2D1
    DEC $AE
    BRA loc_00A2C2

  loc_00A2D1:
    RTS 
}

code_00A2D2 {
    LDA $92
    CMP $AC
    BCC loc_00A2E4
    STA $B6
    STZ $B7
    LDA $AC
    STA $B4
    STZ $B5
    BRA loc_00A2EE

  loc_00A2E4:
    STA $B4
    STZ $B5
    LDA $AC
    STA $B6
    STZ $B7

  loc_00A2EE:
    LDA $90
    STA $AE
    LDY $B6

  loc_00A2F4:
    LDX $89
    JSR ($&code_list_009970, X)
    CPY $B4
    BEQ loc_00A300
    DEY 
    BRA loc_00A2F4

  loc_00A300:
    RTS 

  loc_00A301:
    LDA $AA
    STA $AE

  loc_00A305:
    LDY $92
    LDX $89
    JSR ($&code_list_009970, X)
    LDY $AC
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $AE
    CMP $90
    BEQ loc_00A31D
    DEC $AE
    BRA loc_00A305

  loc_00A31D:
    LDY $AC

  loc_00A31F:
    LDA $90
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $AA
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    CPY $92
    BEQ loc_00A338
    DEY 
    BRA loc_00A31F

  loc_00A338:
    RTS 

  loc_00A339:
    LDA $90
    STA $AE
    STA $B4
    LDY $92

  loc_00A341:
    LDA $B4
    STA $AE

  loc_00A345:
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $AE
    CMP $AA
    BCS loc_00A354
    INC $AE
    BRA loc_00A345

  loc_00A354:
    CPY $AC
    BCS loc_00A35B
    INY 
    BRA loc_00A341

  loc_00A35B:
    RTS 
}

code_00A35C {
    LDA $AA
    STA $B6
    ASL 
    STA $B8
    LDA #$03
    SEC 
    SBC $B8
    STA $B8
    LDA #$00
    STA $B4

  loc_00A36E:
    LDA $90
    CLC 
    ADC $B4
    STA $AE
    LDA $92
    CLC 
    ADC $B6
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    SEC 
    SBC $B4
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    CLC 
    ADC $B4
    STA $AE
    LDA $92
    SEC 
    SBC $B6
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    SEC 
    SBC $B4
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    CLC 
    ADC $B6
    STA $AE
    LDA $92
    CLC 
    ADC $B4
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    SEC 
    SBC $B6
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    CLC 
    ADC $B6
    STA $AE
    LDA $92
    SEC 
    SBC $B4
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $90
    SEC 
    SBC $B6
    STA $AE
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $B8
    BMI loc_00A414
    LDA $B4
    SEC 
    SBC $B6
    ASL 
    ASL 
    CLC 
    ADC #$0A
    ADC $B8
    STA $B8
    DEC $B6
    BRA loc_00A41F

  loc_00A414:
    LDA $B4
    ASL 
    ASL 
    CLC 
    ADC #$06
    ADC $B8
    STA $B8

  loc_00A41F:
    INC $B4
    LDA $B6
    CMP $B4
    BPL loc_00A429
    BRA loc_00A42C

  loc_00A429:
    BRL loc_00A36E

  loc_00A42C:
    RTS 
}

code_00A42D {
    LDA $AC
    SEC 
    SBC $92
    STA $B6
    BPL loc_00A439
    EOR $0D
    INC 

  loc_00A439:
    STA $C0
    LDA $AA
    SEC 
    SBC $90
    STA $B4
    BPL loc_00A447
    EOR $0D
    INC 

  loc_00A447:
    STA $BE
    CMP $C0
    BMI loc_00A473
    LDA $C0
    ASL 
    STA $BA
    SEC 
    SBC $BE
    SEC 
    SBC $BE
    STA $BC
    LDA $0D
    EOR $BE
    INC 
    STA $B8
    LDA $B4
    BMI loc_00A499
    LDA $90
    STA $AE
    LDA $AA
    STA $C2
    LDY $92
    LDA $B6
    BRA loc_00A4A7

  loc_00A473:
    LDA $BE
    ASL 
    STA $BA
    SEC 
    SBC $C0
    SEC 
    SBC $C0
    STA $BC
    LDA $0D
    EOR $C0
    INC 
    STA $B8
    LDA $B6
    BMI loc_00A4CF
    LDY $92
    LDA $AC
    STA $C2
    LDA $90
    STA $AE
    LDA $B4
    BRA loc_00A4DD

  loc_00A499:
    LDA $AA
    STA $AE
    LDA $90
    STA $C2
    LDY $AC
    LDA $B6
    EOR #$80

  loc_00A4A7:
    BMI loc_00A504

  loc_00A4A9:
    LDA $B8
    BMI loc_00A4B3
    INY 
    CLC 
    ADC $BC
    BRA loc_00A4B6

  loc_00A4B3:
    CLC 
    ADC $BA

  loc_00A4B6:
    STA $B8
    LDX $89
    JSR ($&code_list_009970, X)
    INC $AE
    LDA $C2
    CMP $AE
    BNE loc_00A4A9
    LDA $B8
    BMI loc_00A4CA
    INY 

  loc_00A4CA:
    LDX $89
    JMP ($&code_list_009970, X)

  loc_00A4CF:
    LDY $AC
    LDA $92
    STA $C2
    LDA $AA
    STA $AE
    LDA $B4
    EOR #$80

  loc_00A4DD:
    BMI loc_00A52A

  loc_00A4DF:
    LDA $B8
    BMI loc_00A4EA
    INC $AE
    CLC 
    ADC $BC
    BRA loc_00A4ED

  loc_00A4EA:
    CLC 
    ADC $BA

  loc_00A4ED:
    STA $B8
    LDX $89
    JSR ($&code_list_009970, X)
    INY 
    CPY $C2
    BNE loc_00A4DF
    LDA $B8
    BMI loc_00A4FF
    INC $AE

  loc_00A4FF:
    LDX $89
    JMP ($&code_list_009970, X)

  loc_00A504:
    LDA $B8
    BMI loc_00A50E
    DEY 
    CLC 
    ADC $BC
    BRA loc_00A511

  loc_00A50E:
    CLC 
    ADC $BA

  loc_00A511:
    STA $B8
    LDX $89
    JSR ($&code_list_009970, X)
    INC $AE
    LDA $C2
    CMP $AE
    BNE loc_00A504
    LDA $B8
    BMI loc_00A525
    DEY 

  loc_00A525:
    LDX $89
    JMP ($&code_list_009970, X)

  loc_00A52A:
    LDA $B8
    BMI loc_00A535
    DEC $AE
    CLC 
    ADC $BC
    BRA loc_00A538

  loc_00A535:
    CLC 
    ADC $BA

  loc_00A538:
    STA $B8
    LDX $89
    JSR ($&code_list_009970, X)
    INY 
    CPY $C2
    BNE loc_00A52A
    LDA $B8
    BMI loc_00A54A
    DEC $AE

  loc_00A54A:
    LDX $89
    JMP ($&code_list_009970, X)

  loc_00A54F:
    LDA $90
    STA $AE
    STA $B4
    LDA $92
    REP #$20
    AND $0D
    TAY 
    STA $B6
    SEP #$20
    JSR $&code_00A20E
    STA $B8

  loc_00A565:
    JSR $&code_00A588
    INC $B4
    JSR $&code_00A5A3
    DEC $B4
    INC $B6
    LDA $B6
    BMI loc_00A587
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDA $B4
    STA $AE
    JSR $&code_00A20E
    CMP $B8
    BEQ loc_00A565

  loc_00A587:
    RTS 
}

code_00A588 {
    LDY $B6
    LDA $B4
    STA $AE

  loc_00A58E:
    JSR $&code_00A20E
    CMP $B8
    BNE loc_00A5A2
    LDX $89
    JSR ($&code_list_009970, X)
    LDA $AE
    BEQ loc_00A5A2
    DEC $AE
    BRA loc_00A58E

  loc_00A5A2:
    RTS 
}

code_00A5A3 {
    LDY $B6
    LDA $B4
    STA $AE

  loc_00A5A9:
    LDA $AE
    CMP #$80
    BEQ loc_00A5BF
    JSR $&code_00A20E
    CMP $B8
    BNE loc_00A5BF
    LDX $89
    JSR ($&code_list_009970, X)
    INC $AE
    BRA loc_00A5A9

  loc_00A5BF:
    RTS 

  loc_00A5C0:
    LDA $94
    PHA 
    LDA $9E
    SEC 
    SBC $9A
    STA $B4
    LDA $9C
    SEC 
    SBC $98
    STA $B6
    LDA $98
    CMP $AA
    BCC loc_00A624
    LDA $AC
    CMP $9A
    BCC loc_00A628
    LDA $9E
    STA $B8
    LDA $AC
    CLC 
    ADC $B4
    STA $BA

  loc_00A5E8:
    LDA $B8
    CMP $9A
    BCC loc_00A626
    LDA $98
    STA $BC
    LDA $AA
    STA $BE

  loc_00A5F6:
    LDA $9C
    CMP $BC
    BCC loc_00A61A
    LDY $B8
    LDA $BC
    STA $AE
    JSR $&binary_00A21F
    BCS loc_00A614
    STA $94
    LDA $BE
    STA $AE
    LDY $BA
    LDX $89
    JSR ($&code_list_009970, X)

  loc_00A614:
    INC $BC
    INC $BE
    BRA loc_00A5F6

  loc_00A61A:
    LDA $B8
    BEQ loc_00A626
    DEC $B8
    DEC $BA
    BRA loc_00A5E8

  loc_00A624:
    BRA loc_00A66A

  loc_00A626:
    BRA loc_00A668

  loc_00A628:
    LDA $9A
    STA $B8
    LDA $AC
    STA $BA

  loc_00A630:
    LDA $9E
    CMP $B8
    BCC loc_00A668
    LDA $98
    STA $BC
    LDA $AA
    STA $BE

  loc_00A63E:
    LDA $9C
    CMP $BC
    BCC loc_00A662
    LDY $B8
    LDA $BC
    STA $AE
    JSR $&binary_00A21F
    BCS loc_00A65C
    STA $94
    LDA $BE
    STA $AE
    LDY $BA
    LDX $89
    JSR ($&code_list_009970, X)

  loc_00A65C:
    INC $BC
    INC $BE
    BRA loc_00A63E

  loc_00A662:
    INC $B8
    INC $BA
    BRA loc_00A630

  loc_00A668:
    BRA loc_00A6BE

  loc_00A66A:
    LDA $AC
    CMP $9A
    BCC loc_00A6C0
    LDA $9E
    STA $B8
    LDA $AC
    CLC 
    ADC $B4
    STA $BA

  loc_00A67B:
    LDA $B8
    CMP $9A
    BCC loc_00A6BE
    LDA $9C
    STA $BC
    LDA $AA
    CLC 
    ADC $B6
    STA $BE

  loc_00A68C:
    LDA $BC
    CMP $98
    BCC loc_00A6B4
    LDY $B8
    LDA $BC
    STA $AE
    JSR $&binary_00A21F
    BCS loc_00A6AA
    STA $94
    LDA $BE
    STA $AE
    LDY $BA
    LDX $89
    JSR ($&code_list_009970, X)

  loc_00A6AA:
    LDA $BC
    BEQ loc_00A6B4
    DEC $BC
    DEC $BE
    BRA loc_00A68C

  loc_00A6B4:
    LDA $B8
    BEQ loc_00A6BE
    DEC $B8
    DEC $BA
    BRA loc_00A67B

  loc_00A6BE:
    BRA loc_00A707

  loc_00A6C0:
    LDA $9A
    STA $B8
    LDA $AC
    STA $BA

  loc_00A6C8:
    LDA $9E
    CMP $B8
    BCC loc_00A707
    LDA $9C
    STA $BC
    LDA $AA
    CLC 
    ADC $B6
    STA $BE

  loc_00A6D9:
    LDA $BC
    CMP $98
    BCC loc_00A701
    LDY $B8
    LDA $BC
    STA $AE
    JSR $&binary_00A21F
    BCS loc_00A6F7
    STA $94
    LDA $BE
    STA $AE
    LDY $BA
    LDX $89
    JSR ($&code_list_009970, X)

  loc_00A6F7:
    LDA $BC
    BEQ loc_00A701
    DEC $BC
    DEC $BE
    BRA loc_00A6D9

  loc_00A701:
    INC $B8
    INC $BA
    BRA loc_00A6C8

  loc_00A707:
    PLA 
    STA $94
    RTS 

  loc_00A70B:
    REP #$20
    LDA $9A
    XBA 
    LSR 
    CLC 
    ADC $98
    ADC $81
    STA $A0
    LDA $AC
    XBA 
    LSR 
    CLC 
    ADC $AA
    ADC $81
    STA $A2
    LDA $9E
    SEC 
    SBC $9A
    TAX 
    INX 
    LDA $9C
    SEC 
    SBC $98
    STA $02

  loc_00A731:
    SEP #$20
    LDY $02

  loc_00A735:
    BEQ loc_00A743
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A740
    INC 
    STA ($A2), Y

  loc_00A740:
    DEY 
    BRA loc_00A735

  loc_00A743:
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A74C
    INC 
    STA ($A2), Y

  loc_00A74C:
    REP #$20
    LDA #$0080
    CLC 
    ADC $A0
    STA $A0
    LDA #$0080
    CLC 
    ADC $A2
    STA $A2
    DEX 
    BNE loc_00A731
    SEP #$20
    RTS 

  loc_00A764:
    REP #$20
    LDA $9A
    XBA 
    LSR 
    CLC 
    ADC $98
    ADC $81
    STA $A0
    LDA $AC
    XBA 
    LSR 
    CLC 
    ADC $AA
    ADC $81
    STA $A2
    LDA $9E
    SEC 
    SBC $9A
    TAX 
    INX 
    LDA $9C
    SEC 
    SBC $98
    STA $02

  loc_00A78A:
    SEP #$20
    LDY $02

  loc_00A78E:
    BEQ loc_00A79D
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A79A
    INC 
    INC 
    STA ($A2), Y

  loc_00A79A:
    DEY 
    BRA loc_00A78E

  loc_00A79D:
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A7A7
    INC 
    INC 
    STA ($A2), Y

  loc_00A7A7:
    REP #$20
    LDA #$0080
    CLC 
    ADC $A0
    STA $A0
    LDA #$0080
    CLC 
    ADC $A2
    STA $A2
    DEX 
    BNE loc_00A78A
    SEP #$20
    RTS 

  loc_00A7BF:
    REP #$20
    LDA $9A
    XBA 
    LSR 
    CLC 
    ADC $98
    ADC $81
    STA $A0
    LDA $AC
    XBA 
    LSR 
    CLC 
    ADC $AA
    ADC $81
    STA $A2
    LDA $9E
    SEC 
    SBC $9A
    TAX 
    INX 
    LDA $9C
    SEC 
    SBC $98
    STA $02

  loc_00A7E5:
    SEP #$20
    LDY $02

  loc_00A7E9:
    BEQ loc_00A7F9
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A7F6
    INC 
    INC 
    INC 
    STA ($A2), Y

  loc_00A7F6:
    DEY 
    BRA loc_00A7E9

  loc_00A7F9:
    LDA ($A0), Y
    CMP $95
    BEQ loc_00A804
    INC 
    INC 
    INC 
    STA ($A2), Y

  loc_00A804:
    REP #$20
    LDA #$0080
    CLC 
    ADC $A0
    STA $A0
    LDA #$0080
    CLC 
    ADC $A2
    STA $A2
    DEX 
    BNE loc_00A7E5
    SEP #$20
    RTS 
}
---------------------------------------------

code_00A81C {
    PHB 
    LDA #$7E
    PHA 
    PLB 
    LDX $E8
    LDA $@map_record_index.bank18_pointer_table, X
    STA $00
    INX 

  loc_00A82A:
    LDA $@map_record_index.bank18_pointer_table, X
    INX 
    STA $AE
    STZ $AF
    LDA $@map_record_index.bank18_pointer_table, X
    INX 
    REP #$20
    AND $0D
    TAY 
    SEP #$20
    LDA $@map_record_index.bank18_pointer_table, X
    PHX 
    PHA 
    REP #$20
    AND $0D
    LSR 
    LSR 
    LSR 
    TAX 
    SEP #$20
    LDA $10FD, X
    STA $B4
    PLA 
    REP #$20
    AND #$0007
    TAX 
    SEP #$20
    CMP #$00
    BEQ loc_00A869
    LDA #$01

  loc_00A863:
    ASL 
    DEX 
    BNE loc_00A863
    BRA loc_00A86B

  loc_00A869:
    LDA #$01

  loc_00A86B:
    AND $B4
    BEQ loc_00A873
    LDA #$7E
    BRA loc_00A875

  loc_00A873:
    LDA #$7D

  loc_00A875:
    STA $94
    REP #$20
    LDX #$6000
    STX $81
    SEP #$20
    JSR $&code_00A20E
    BPL loc_00A889
    LDA #$80
    TSB $94

  loc_00A889:
    LDX #$2000
    STX $81
    JSR $&code_00A0C7
    PLX 
    INX 
    DEC $00
    BNE loc_00A82A
    PLB 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_00A899 {
    LDA #$00
    STA $CGADD
    REP #$20
    LDA $DB
    TAX 
    CLC 
    ADC #$0100
    STA $02
    SEP #$20

  loc_00A8AB:
    LDA $@bank15_palette_b840, X
    STA $CGDATA
    INX 
    LDA $@bank15_palette_b840, X
    STA $CGDATA
    INX 
    CPX $02
    BNE loc_00A8AB
    RTS 
}
---------------------------------------------

binary_00A8C0 {
    PHB 
    LDA #$15
    PHA 
    PLB 
    LDA #$10
    STA $CGADD
    LDY $0E

  loc_00A8CC:
    LDA ($DB), Y
    STA $CGDATA
    INY 
    LDA ($DB), Y
    STA $CGDATA
    INY 
    CPY #$00E0
    BNE loc_00A8CC
    PLB 
    RTS 
}
---------------------------------------------

; Discussed in rs1-baserom RUNBOOK.md "5.36 JP range map: the 24 outer banks".

code_00A8DF {
    LDA #$80
    STA $CGADD
    LDX $0E

  loc_00A8E6:
    LDA $@bank15_palette_c840, X
    STA $CGDATA
    INX 
    LDA $@bank15_palette_c840, X
    STA $CGDATA
    INX 
    CPX #$0100
    BNE loc_00A8E6
    RTS 
}