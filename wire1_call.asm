; file	wire1_call.asm		
; purpose Dallas 1-wire(R) temperature sensor interfacing: temperature
; module: M5, input port: PORTB

; === initialization (reset) ===
resettemp:		
	rcall	wire1_init		; initialize 1-wire(R) interface
	rjmp	maintemp

.include "wire1.asm"		; include Dallas 1-wire(R) routines

; === main program ===
maintemp:
	rcall	wire1_reset			; send a reset pulse
	CA	wire1_write, skipROM	; skip ROM identification
	CA	wire1_write, convertT	; initiate temp conversion
	WAIT_MS	750					; wait 750 msec
	
	rcall	LCD_clear
	rcall	LCD_home
	rcall	wire1_reset			; send a reset pulse
	CA	wire1_write, skipROM
	CA	wire1_write, readScratchpad	
	rcall	wire1_read			; read temperature LSB
	mov	c0,a0
	rcall	wire1_read			; read temperature MSB
	mov	a1,a0
	mov	a0,c0

	PRINTF	LCD
.db	"temp=",FFRAC2+FSIGN,a,4,$42,"C ",CR,0


	cln
	mov a2, a0
	SUBi a2, 0b11100000
	brpl sosCall
	jmp maintemp

sosCall:
	sbi DDRE, SPEAKER
	rcall playsos
	jmp maintemp

jmp	maintemp
