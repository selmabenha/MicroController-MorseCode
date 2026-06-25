; file	menu1.asm

.include "macros.asm"
.include "definitions.asm"

;=======interrupt table=========
.org	0
	jmp	reset
.org	INT0addr
	jmp	ext_int0
.org	INT1addr
	jmp	ext_int1

reset:
		LDSP	RAMEND
		rcall	LCD_init
		rcall	encoder_init
		OUTI	DDRD,0x00
		OUTI	EIMSK,0b00000011
		sei
		sbi		DDRE,SPEAKER
		ldi		a0,0
		ldi		b0,0
		jmp		main

.include "lcd.asm"
.include "printf.asm"
.include "encoder.asm"
.include "menu.asm"
.include "keyboard2.asm"
.include "buttons.asm"
.include "wire1_call.asm"
.include "morsesound.asm"

;=== interrupt service routines
ext_int0:
		jmp		reset
		reti
ext_int1:
		call	playsos
		reti


;===menu principal
main:
		rcall	encoder
		CYCLIC	a0,0,2

		call	LCD_clear
		call	LCD_home
		PRINTF	LCD
.db		CR,CR,0;FHEX,a,"=>",0

		rcall	menui
.db		"Encoder|Decoder|Temperature",0
		WAIT_MS	100

		WAIT_MS 1
		OUTI	DDRD,$00
		sbis	PIND,2
		jmp		check_e_d
		rjmp	main


;vérification du mode: encodeur,décodeur, ou température
check_e_d:
		clz
		cpi		a0,0
		breq	encod_funct
		cpi		a0,1
		breq	decod_funct
		jmp		temp_funct

;fonction pour le décodage, appelle une sous-routine du fichier "buttons.asm"
decod_funct:

		call	LCD_clear
		call	LCD_home
		rcall	resetbuttons
		jmp	reset 

		
;fonction pour l'encodage, appelle une sous-routine du fichier "keyboard2.asm"
encod_funct:
		call	LCD_clear
		call	LCD_home
		rcall	mainkeyboard
		jmp	reset

;fonction pour la température, appelle une sous-routine du fichier "wire1_call.asm"
temp_funct:
		call	LCD_clear
		call	LCD_home
		rcall	resettemp
		jmp	reset

