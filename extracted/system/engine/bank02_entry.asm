; Module (Phase 9, scripts/import/code-modules.mjs): bank $02 IRQ wrapper and entry thunks.
---------------------------------------------

?BANK 02

?INCLUDE 'display_object_engine'

---------------------------------------------

binary_010000 {
    JSR $&display_object_engine.code_013D3E
    RTL 
}

code_010004 {
    JSR $&display_object_engine.binary_014001
    RTL 
}

code_010008 {
    JSR $&display_object_engine.code_013D02
    RTL 
}
---------------------------------------------

; Bank $02 code span, $800C-$FFCF (file 0x01000C-0x017FCF). 490 indexed routines cover 27,412 of 32,707 bytes (83.8%); the gaps hold the far-call tables at $AA90 and $FF85 and unindexed data.
; rs1-baserom region `bank02_code` (code, partial): 0x01000C..0x017FCF.

Bank02_IrqWrapper {
    JSR $&display_object_engine.Bank02_IrqFrameHandler
    RTI 
}

Bank02_Thunk_8010 {
    JSR $&display_object_engine.code_0142D2
    RTL 
}

Bank02_Thunk_8014 {
    JSR $&display_object_engine.code_01431B
    RTL 
}
---------------------------------------------

binary_010018 {
    JSR $&display_object_engine.binary_014347
    RTL 
}

code_01001C {
    JSR $&display_object_engine.code_01436B
    RTL 
}
---------------------------------------------

; 4-byte thunk, `JSR $C27D` (rs1-baserom RUNBOOK.md, Script CALL targets)

Bank02_Thunk_8020 {
    JSR $&display_object_engine.code_01427D
    RTL 
}
---------------------------------------------

binary_010024 {
    JSR $&display_object_engine.code_01427D
    RTL 
}

code_010028 {
    JSR $&display_object_engine.code_01427D
    RTL 
}

code_01002C {
    JSR $&display_object_engine.code_01427D
    RTL 
}