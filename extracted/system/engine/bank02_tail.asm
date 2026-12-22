?BANK 02

?INCLUDE 'display_object_engine'
?INCLUDE 'display_object_sprites'
?INCLUDE 'sprite_windows'

!L_WRMPYA                       004202
!L_WRDIVL                       004204
!L_WRDIVB                       004206
!L_RDDIVL                       004214
!L_RDMPYL                       004216

---------------------------------------------

binary_01776A {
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
    STY $03
    STX $05
    LDA $03
    JSR $&display_object_sprites.FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0004, X
    LDA $04
    JSR $&display_object_sprites.FUN_00f2ae
    TXA 
    LDX $05
    CLC 
    ADC $0006, X
    STA $0006, X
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

code_0177B1 {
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
    STY $03
    STX $05
    LDA $03
    JSR $&display_object_sprites.FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0004, X
    LDA $04
    JSR $&display_object_sprites.FUN_00f2ae
    TXA 
    LDX $05
    AND #$00FF
    STA $0006, X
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

code_0177F7 {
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
    LDA #$00
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_01780E {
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
    LDA #$01
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017825 {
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
    LDA #$02
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_01783C {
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
    LDA #$03
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017853 {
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
    LDA #$04
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_01786A {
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
    LDA #$05
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017881 {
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
    LDA #$06
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017898 {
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
    LDA #$07
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0178AF {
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
    LDA #$08
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0178C6 {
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
    LDA #$09
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0178DD {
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
    LDA #$0A
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0178F4 {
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
    LDA #$0B
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_01790B {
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
    LDA #$0C
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017922 {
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
    LDA #$0D
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017939 {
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
    LDA #$0E
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017950 {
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
    LDA #$0F
    XBA 
    TYX 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017967 {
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
    TYX 
    XBA 
    LDA #$00
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017984 {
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
    TYX 
    XBA 
    LDA #$01
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0179A1 {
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
    TYX 
    XBA 
    LDA #$02
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0179BE {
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
    TYX 
    XBA 
    LDA #$03
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0179DB {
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
    TYX 
    XBA 
    LDA #$04
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_0179F8 {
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
    TYX 
    XBA 
    LDA #$05
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017A15 {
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
    TYX 
    XBA 
    LDA #$06
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017A32 {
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
    TYX 
    XBA 
    LDA #$07
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017A4F {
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
    TYX 
    XBA 
    LDA #$08
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017A6C {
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
    TYX 
    XBA 
    LDA #$09
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017A89 {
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
    TYX 
    XBA 
    LDA #$0A
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017AA6 {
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
    TYX 
    XBA 
    LDA #$0B
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017AC3 {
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
    TYX 
    XBA 
    LDA #$0C
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017AE0 {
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
    TYX 
    XBA 
    LDA #$0D
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017AFD {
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
    TYX 
    XBA 
    LDA #$0E
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017B1A {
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
    TYX 
    XBA 
    LDA #$0F
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017B37 {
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
    PHY 
    LDA #$10
    JSR $&display_object_engine.code_014B90
    PLX 
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017B53 {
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
    PHY 
    LDA #$01
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$00
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017B78 {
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
    PHY 
    LDA #$03
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$01
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017B9D {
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
    PHY 
    LDA #$05
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$02
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017BC2 {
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
    PHY 
    LDA #$07
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$03
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017BE7 {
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
    PHY 
    LDA #$09
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$04
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017C0C {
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
    PHY 
    LDA #$0B
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$05
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017C31 {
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
    PHY 
    LDA #$0D
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$06
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017C56 {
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
    PHY 
    LDA #$0F
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$07
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}

code_017C7B {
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
    PHY 
    LDA #$11
    JSR $&display_object_engine.code_014B90
    PLX 
    SEC 
    SBC #$08
    CLC 
    ADC $000D, X
    AND #$0F
    XBA 
    PLA 
    JSR $&display_object_sprites.code_017411
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

code_list_017CA0 [
  &code_0177F7   ;00
  &code_01780E   ;01
  &code_017825   ;02
  &code_01783C   ;03
  &code_017853   ;04
  &code_01786A   ;05
  &code_017881   ;06
  &code_017898   ;07
  &code_0178AF   ;08
  &code_0178C6   ;09
  &code_0178DD   ;0A
  &code_0178F4   ;0B
  &code_01790B   ;0C
  &code_017922   ;0D
  &code_017939   ;0E
  &code_017950   ;0F
  &code_0177F7   ;10
  &code_01780E   ;11
  &code_017B37   ;12
  &code_01783C   ;13
  &code_017853   ;14
  &code_01786A   ;15
  &code_017881   ;16
  &code_017898   ;17
  &code_0178AF   ;18
  &code_0178C6   ;19
  &code_0178DD   ;1A
  &code_0178F4   ;1B
  &code_01790B   ;1C
  &code_017922   ;1D
  &code_017939   ;1E
  &code_017950   ;1F
  &code_017B53   ;20
  &code_017B78   ;21
  &code_017B9D   ;22
  &code_017BC2   ;23
  &code_017BE7   ;24
  &code_017C0C   ;25
  &code_017C31   ;26
  &code_017C56   ;27
  &code_017C7B   ;28
  &code_0178C6   ;29
  &code_0178DD   ;2A
  &code_0178F4   ;2B
  &code_01790B   ;2C
  &code_017922   ;2D
  &code_017939   ;2E
  &code_017950   ;2F
  &code_017967   ;30
  &code_017984   ;31
  &code_0179A1   ;32
  &code_0179BE   ;33
  &code_0179DB   ;34
  &code_0179F8   ;35
  &code_017A15   ;36
  &code_017A32   ;37
  &code_017A4F   ;38
  &code_017A6C   ;39
  &code_017A89   ;3A
  &code_017AA6   ;3B
  &code_017AC3   ;3C
  &code_017AE0   ;3D
  &code_017AFD   ;3E
  &code_017B1A   ;3F
]
---------------------------------------------

FUN_00fd20 {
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
    STX $02
    PHA 
    XBA 
    STA $01
    AND #$F0
    BEQ loc_017D3A
    CMP #$30
    BNE loc_017D52

  loc_017D3A:
    LDA $0001, X
    AND #$10
    BEQ loc_017D52
    LDA #$10
    SEC 
    SBC $01
    AND #$0F
    PHA 
    LDA $01
    AND #$F0
    ORA $01, S
    STA $01
    PLA 

  loc_017D52:
    LDA $01
    REP #$20
    AND #$00FF
    ASL 
    TAX 
    SEP #$20
    PLA 
    LDY $02
    JSR ($&code_list_017CA0, X)
    LDX $02
    JSR $&display_object_sprites.FUN_00eecd
    LDX $02
    JSR $&display_object_sprites.FUN_00efb1
    STA $03, S
    PLA 
    PLA 
    PLA 
    PLP 
    PLD 
    RTS 
}

FUN_00fd75 {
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
    LDA $04
    SEC 
    SBC $0004, X
    BCS loc_017D9D
    EOR #$FF
    INC 

  loc_017D9D:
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
    BCS loc_017DC4
    EOR #$FF
    INC 

  loc_017DC4:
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
    JSR $&display_object_engine.Bank02_IntegerSqrt16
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
    BNE loc_017E22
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
    BRA loc_017E28

  loc_017E22:
    LDA $01
    XBA 
    AND #$FF00

  loc_017E28:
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
    BNE loc_017E64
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
    BRA loc_017E6A

  loc_017E64:
    LDA $01
    XBA 
    AND #$FF00

  loc_017E6A:
    STA $08
    SEP #$20
    LDX $02
    LDA $0004, X
    CMP $04
    BEQ loc_017E79
    BCS loc_017E8C

  loc_017E79:
    LDA $001A, X
    CLC 
    ADC $06
    STA $001A, X
    LDA $0004, X
    ADC $07
    STA $0004, X
    BRA loc_017E9D

  loc_017E8C:
    LDA $001A, X
    SEC 
    SBC $06
    STA $001A, X
    LDA $0004, X
    SBC $07
    STA $0004, X

  loc_017E9D:
    LDA $0006, X
    CMP $05
    BEQ loc_017EA6
    BCS loc_017EB9

  loc_017EA6:
    LDA $001C, X
    CLC 
    ADC $08
    STA $001C, X
    LDA $0006, X
    ADC $09
    STA $0006, X
    BRA loc_017ECA

  loc_017EB9:
    LDA $001C, X
    SEC 
    SBC $08
    STA $001C, X
    LDA $0006, X
    SBC $09
    STA $0006, X

  loc_017ECA:
    JSR $&display_object_sprites.FUN_00eecd
    LDX $02
    JSR $&display_object_sprites.FUN_00efb1
    LDA $0A
    SEC 
    SBC $01
    BCS loc_017EDB
    LDA #$00

  loc_017EDB:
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

binary_017EEA {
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
    LDX $825C
    CMP #$07
    BNE loc_017F07
    LDX $825E

  loc_017F07:
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}
---------------------------------------------

FUN_00ff0e {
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
    LDX $825C
    CMP #$07
    BNE loc_017F2B
    LDX $825E

  loc_017F2B:
    PHX 
    JSR $&display_object_engine.FUN_00c524
    PLX 
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00ff37 {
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
    LDX $825C
    CMP #$07
    BNE loc_017F54
    LDX $825E

  loc_017F54:
    JSR $&display_object_engine.FUN_00c52e
    PLB 
    PLP 
    PLD 
    RTS 
}

FUN_00ff5b {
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
    LDX $825C
    CMP #$07
    BNE loc_017F78
    LDX $825E

  loc_017F78:
    PHX 
    JSR $&display_object_engine.FUN_00c4fc
    PLX 
    JSR $&display_object_engine.Bank02_FarCall_DEAB
    PLB 
    PLP 
    PLD 
    RTS 
}

Bank02_FarCall_EF4E {
    JSL $@sprite_windows.Bank09_Thunk_EF4E
    RTS 
}

Bank02_FarCall_EFD4 {
    JSL $@sprite_windows.Bank09_Thunk_EFD4
    RTS 
}

Bank02_FarCall_F2DF {
    JSL $@sprite_windows.Bank09_Thunk_F2DF
    RTS 
}

Bank02_FarCall_F3C2 {
    JSL $@sprite_windows.Bank09_Thunk_F3C2
    RTS 
}

Bank02_FarCall_F3E9 {
    JSL $@sprite_windows.Bank09_Thunk_F3E9
    RTS 
}

Bank02_FarCall_F40C {
    JSL $@sprite_windows.Bank09_Thunk_F40C
    RTS 
}

Bank02_FarCall_F42A {
    JSL $@sprite_windows.Bank09_Thunk_F42A
    RTS 
}

Bank02_FarCall_F449 {
    JSL $@sprite_windows.Bank09_Thunk_F449
    RTS 
}
---------------------------------------------

binary_017FAC {
    JSL $@sprite_windows.Bank09_Thunk_F470
    RTS 
}
---------------------------------------------

; Discussed in docs/reference/rs1-bank09-display-object-farcalls.md "Bank-2 call paths (32)".

Bank02_FarCall_F492 {
    JSL $@sprite_windows.Bank09_Thunk_F492
    RTS 
}

Bank02_FarCall_F4C7 {
    JSL $@sprite_windows.Bank09_Thunk_F4C7
    RTS 
}

Bank02_FarCall_F4ED {
    JSL $@sprite_windows.Bank09_Thunk_F4ED
    RTS 
}

FUN_00ffc0 {
    JSL $@sprite_windows.Bank09_Thunk_F513
    RTS 
}

Bank02_FarCall_F53C {
    JSL $@sprite_windows.Bank09_Thunk_F53C
    RTS 
}

FUN_00ffca {
    JSL $@sprite_windows.Bank09_Thunk_F55D
    RTS 
}
---------------------------------------------

binary_017FCF [
  #00   ;00
  #00   ;01
  #00   ;02
  #00   ;03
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
  #00   ;20
  #00   ;21
  #00   ;22
  #00   ;23
  #00   ;24
  #00   ;25
  #00   ;26
  #00   ;27
  #00   ;28
  #00   ;29
  #00   ;2A
  #00   ;2B
  #00   ;2C
  #00   ;2D
  #00   ;2E
  #00   ;2F
  #00   ;30
]