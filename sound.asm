; file:	sound.asm   target ATmega128L-4MHz-STK300
; purpose library, sound generation

sound:
; in	a0	period of oscillation (in 10us)
; 	b0	duration of sound (in 2.5ms)
	mov	b1,b0		; duration high byte = b
	clr	b0		; duration  low byte = 0
	clr	a1		; period high byte = a
	tst	a0
	breq	sound_off	; if a0=0 then no sound	
sound1:
	mov	w,a0		
	rcall	wait9us		; 9us
	nop			; 0.25us
	dec	w		; 0.25us
	brne	PC-3		; 0.50us	total = 10us
	INVP	PORTE,SPEAKER	; invert piezo output
	sub	b0,a0		; decrement duration low  byte
	sbc	b1,a1		; decrement duration high byte
	brcc	sound1		; continue if duration>0
	ret

sound_off:
	ldi	a0,1
	rcall	wait9us
	sub	b0,a0		; decrement duration low  byte
	sbc	b1,a1		; decrement duration high byte
	brcc	PC-3		; continue if duration>0
	ret

; === wait routines ===

wait9us:rjmp	PC+1		; waiting 2 cycles
	rjmp	PC+1		; waiting 2 cylces
wait8us:rcall	wait4us		; recursive call with "falling through"
wait4us:rcall	wait2us	
wait2us:nop
	ret		; rcall(4), nop(1), ret(3) = 8cycl. (=2us)

;duration of sound
.equ	point	= 75
.equ	tiret = 225

