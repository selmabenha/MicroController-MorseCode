;file buttons.asm

 ; MOVE CURSOR TO LEFT IF NEXTBIT; RIGHT IF NEXTCHAR
 ; PRINT AT EVERY BIT INPUT
 ; CHANGE r17 to R17 and others as well
 ; ADD WAITS EVERYWHERE

 ;.include "macros.asm"
 ;.include "definitions.asm"
 ; r17 - current letter
 ; r18 - current input bit
 ; r19 - level
 
 resetbuttons:
		ldi r17, 0x20
		ldi r19, 0x00
		ldi r18, 0x65
		rcall LCD_cursor_right	; move cursor to right
		rjmp nextChar


nextChar:							;keeping affichage, setting cursor to next position, then reading next letter
		ldi	r17, $20
		ldi r19, 0x00
		jmp nextBit


nextBit:								;reading next bit
		ldi r18, 0x65			
		jmp buttonA


buttonA:

		sbic PIND, 4					;checking if button A 
		jmp buttonB
		jmp dot

buttonB:

		sbic PIND, 5					;checking if button B
		jmp buttonNext
		jmp dash

buttonNext:
		sbic PIND, 6					;checking if next  char
		jmp nextBit
		jmp nextCharsub
		

nextCharsub:
		rcall LCD_cursor_right	; move cursor to right
		WAIT_MS 1000
		jmp nextChar

Dot: 
		rcall LCD_cursor_left	; move cursor to left
		WAIT_MS 1000
		ldi r18, 0
		jmp testing
Dash:
		rcall LCD_cursor_left	; move cursor to left
		WAIT_MS 1000
		ldi r18, 1
		jmp testing
Testing:
		clz
		cpi r19, 0 					;which level of morse code are we reading?
		breq bit0
		cpi r19, 1
		breq bit1
		cpi r19, 2
		breq bit2sub
		cpi r19, 3
		breq bit3sub
bit2sub:
		jmp bit2
bit3sub:
		jmp	bit3

Bit0: 
		clz					;choosing options on first level based on input
		cpi r18, 0	
		breq bitEsub
		jmp bitT

bitEsub:
		jmp	bitE

Bit1:
		clz					;choosing options on second level based on first level
		cpi r17, $65		
		breq bit1E
		jmp bit1T
Bit1E: 
		clz
		cpi r18, 0				;choosing options on second level based on new input
		breq bitIsub
		jmp bitA
bitIsub:
		jmp bitI
Bit1T: 
		clz
		cpi r18, 0
		breq bitNsub
		jmp bitM

bitNsub:
		jmp	bitN

Bit2: 
		clz
		cpi r17, $69					;choosing options on third level based on second level
		breq bit2I
		cpi r17, $61
		breq bit2A
		cpi r17, $6e
		breq bit2N
		jmp bit2M
Bit2I: 
		clz
		cpi r18, 0					;choosing options on third level based on new input
		breq bitSsub
		jmp bitU
bitSsub:
		jmp	bitS
Bit2A: 
		clz
		cpi r18, 0
		breq bitRsub
		jmp bitW
bitRsub:
		jmp	bitR
Bit2N: 
		clz
		cpi r18, 0
		breq bitDsub
		jmp bitK
bitDsub:
		jmp	bitD
Bit2M: 
		clz
		cpi r18, 0
		breq bitGsub
		jmp bitO
bitGsub:
		jmp	bitG
Bit3: 
		clz
		cpi r17, $73					;choosing options on fourth level based on third level
		breq bit3S
		cpi r17, $75
		breq bit3U
		cpi r17, $72
		breq bit3R
		cpi r17, $77
		breq bit3W
		cpi r17, $64
		breq bit3D
		cpi r17, $6b
		breq bit3K
		jmp bit3G
Bit3S: 
		clz
		cpi r18, 0				;choosing options on fourth level based on new input
		breq bitHsub
		jmp bitV
bitHsub:
		jmp bitH
Bit3U: 
		clz
		cpi r18, 0				;choosing options on fourth level based on new input
		breq bitFsub
		jmp nextBit
bitFsub:
		jmp bitF
Bit3R: 
		clz
		cpi r18, 0				;choosing options on fourth level based on new input
		breq bitLsub
		jmp nextBit
bitLsub:
		jmp bitL
Bit3W: 
		clz
		cpi r18, 0
		breq bitPsub
		jmp bitJ
bitPsub:
		jmp	bitP
Bit3D: 
		clz
		cpi r18, 0
		breq bitB
		jmp bitX
Bit3K: 
		clz
		cpi r18, 0
		breq bitCsub
		jmp bitY
bitCsub:
		jmp	bitC
Bit3G: 
		clz
		cpi r18, 0
		breq bitZsub
		jmp bitQ
bitZsub:
		jmp	bitZ
;loading val for whatever was found at that level, going to the next level. 
;If last level, nextBit will redirect to nextChar where val will be printed

bitA:
;		rcall	LCD_cursor_left 
		PRINTF LCD
.db		"A", 0
WAIT_MS 1000
		ldi r17, $61
		inc r19 
		jmp nextBit				
bitB: 
		PRINTF LCD
.db		"B", 0
WAIT_MS 1000
		ldi r17, $62
		inc r19 
		jmp nextBit				
bitC: 
		PRINTF LCD
.db		"C", 0
WAIT_MS 1000
		ldi r17, $63
		inc r19 
		jmp nextBit							
bitD: 
		PRINTF LCD
.db		"D", 0
WAIT_MS 1000
		ldi r17, $64
		inc	r19 
		jmp nextBit				
bitE: 
		ldi r17, $65
		inc r19 

		PRINTF LCD
.db		"E", 0
WAIT_MS 1000
		
		jmp nextBit				
bitF: 
		PRINTF LCD
.db		"F", 0
WAIT_MS 1000
		ldi r17, $66
		inc r19 
		jmp nextBit				
bitG: 
		PRINTF LCD
.db		"G", 0
WAIT_MS 1000
		ldi r17, $67
		inc r19 
		jmp nextBit				
bitH: 
		PRINTF LCD
.db		"H", 0
WAIT_MS 1000
		ldi r17, $68
		inc r19 
		jmp nextBit				
bitI: 
		PRINTF LCD
.db		"I", 0
WAIT_MS 1000
		ldi r17, $69
		inc r19 
		jmp nextBit				
bitJ: 
		PRINTF LCD
.db		"J", 0
WAIT_MS 1000
		ldi r17, $6a 
		inc r19 
		jmp nextBit				
bitK: 
		PRINTF LCD
.db		"K", 0
WAIT_MS 1000
		ldi r17, $6b
		inc r19 
		jmp nextBit				
bitL: 
		PRINTF LCD
.db		"L", 0
WAIT_MS 1000
		ldi r17, $6c
		inc r19 
		jmp nextBit				
bitM: 
		PRINTF LCD
.db		"M", 0
WAIT_MS 1000
		ldi r17, $6d
		inc r19 
		jmp nextBit				
bitN: 
		PRINTF LCD
.db		"N", 0
WAIT_MS 1000
		ldi r17, $6e
		inc r19 
		jmp nextBit				
bitO: 
		PRINTF LCD
.db		"O", 0
WAIT_MS 1000
		ldi r17, $6f
		inc r19 
		jmp nextBit				
bitP: 
		PRINTF LCD
.db		"P", 0
WAIT_MS 1000
		ldi r17, $70
		inc r19 
		jmp nextBit				
bitQ: 
		PRINTF LCD
.db		"Q", 0
WAIT_MS 1000 
		ldi r17, $71	
		inc r19 
		jmp nextBit				
bitR:  
		PRINTF LCD
.db		"R", 0
WAIT_MS 1000
		ldi r17, $72
		inc r19 
		jmp nextBit				
bitS: 
		PRINTF LCD
.db		"S", 0
WAIT_MS 1000 
		ldi r17, $73	
		inc r19 
		jmp nextBit				
bitT:  
		PRINTF LCD
.db		"T", 0
WAIT_MS 1000
		ldi r17, $74	
		inc r19 
		jmp nextBit				
bitU:  
		PRINTF LCD
.db		"U", 0
WAIT_MS 1000
		ldi r17, $75	
		inc r19 
		jmp nextBit				
bitV:
		PRINTF LCD
.db		"V", 0
WAIT_MS 1000  
		ldi r17, $76	
		inc r19 
		jmp nextBit				
bitW: 
		PRINTF LCD
.db		"W", 0
WAIT_MS 1000 
		ldi r17, $77	
		inc r19 
		jmp nextBit				
bitX: 
		PRINTF LCD
.db		"X", 0
WAIT_MS 1000 
		ldi r17, $78	
		inc r19 
		jmp nextBit				
bitY: 
		PRINTF LCD
.db		"Y", 0
WAIT_MS 1000 
		ldi r17, $79	
		inc r19 
		jmp nextBit				
bitZ:  
		PRINTF LCD
.db		"Z", 0
WAIT_MS 1000
		ldi r17, $7a	
		inc r19 
		jmp nextBit				

