; morsesound.asm


	rjmp	mainmorse

.include "sound.asm"


;=====les codes morse de toutes les lettres=====
lettera:
.db		point,tiret,0
letterb:
.db		tiret,point,point,point,0
letterc:
.db		tiret,point,tiret,point,0
letterd:
.db		tiret,point,point,0
lettere:
.db		point,0
letterf:
.db		point,point,tiret,point,0
letterg:
.db		tiret,tiret,point,0
letterh:
.db		point,point,point,point,0
letteri:
.db		point,point,0
letterj:
.db		point,tiret,tiret,tiret,0
letterk:
.db		tiret,point,tiret,0
letterl:
.db		point,tiret,point,point,0
letterm:
.db		tiret,tiret,0
lettern:
.db		tiret,point,0
lettero:
.db		tiret,tiret,tiret,0
letterp:
.db		point,tiret,tiret,point,0
letterq:
.db		tiret,tiret,point,tiret,0
letterr:
.db		point,tiret,point,0
letters:
.db		point,point,point,0
lettert:
.db		tiret,0
letteru:
.db		point,point,tiret,0
letterv:
.db		point,point,point,tiret,0
letterw:
.db		point,tiret,tiret,0
letterx:
.db		tiret,point,point,tiret,0
lettery:
.db		tiret,point,tiret,tiret,0
letterz:
.db		tiret,tiret,point,point,0
morsesos:
.db		point,point,point,tiret,tiret,tiret,point,point,point,0

playsos:
		ldi		zl,	low(2*morsesos)
		ldi		zh, high(2*morsesos)	
		jmp		play
mainmorse:	
		clz
		rjmp	checkleta
playsub:
		jmp		play
;===vérification de la lettre tapée sur le clavier===
checkleta:
		ldi		zl,	low(2*lettera)
		ldi		zh, high(2*lettera)	
		cpi		r21,$61
		breq	playsub
checkletb:
		ldi		zl,	low(2*letterb)
		ldi		zh, high(2*letterb)	
		cpi		r21,$62
		breq	playsub
checkletc:
		ldi		zl,	low(2*letterc)
		ldi		zh, high(2*letterc)	
		cpi		r21,$63
		breq	playsub
checkletd:
		ldi		zl,	low(2*letterd)
		ldi		zh, high(2*letterd)	
		cpi		r21,$64
		breq	playsub
checklete:
		ldi		zl,	low(2*lettere)
		ldi		zh, high(2*lettere)	
		cpi		r21,$65
		breq	playsub
checkletf:
		ldi		zl,	low(2*letterf)
		ldi		zh, high(2*letterf)	
		cpi		r21,$66
		breq	playsub
checkletg:
		ldi		zl,	low(2*letterg)
		ldi		zh, high(2*letterg)	
		cpi		r21,$67
		breq	playsub
checkleth:
		ldi		zl,	low(2*letterh)
		ldi		zh, high(2*letterh)	
		cpi		r21,$68
		breq	playsub
checkleti:
		ldi		zl,	low(2*letteri)
		ldi		zh, high(2*letteri)	
		cpi		r21,$69
		breq	playsub
checkletj:
		ldi		zl,	low(2*letterj)
		ldi		zh, high(2*letterj)	
		cpi		r21,$6a
		breq	playsub
checkletk:
		ldi		zl,	low(2*letterk)
		ldi		zh, high(2*letterk)	
		cpi		r21,$6b
		breq	play
checkletl:
		ldi		zl,	low(2*letterl)
		ldi		zh, high(2*letterl)	
		cpi		r21,$6c
		breq	play
checkletm:
		ldi		zl,	low(2*letterm)
		ldi		zh, high(2*letterm)	
		cpi		r21,$6d
		breq	play
checkletn:
		ldi		zl,	low(2*lettern)
		ldi		zh, high(2*lettern)	
		cpi		r21,$6e
		breq	play
checkleto:
		ldi		zl,	low(2*lettero)
		ldi		zh, high(2*lettero)	
		cpi		r21,$6f
		breq	play
checkletp:
		ldi		zl,	low(2*letterp)
		ldi		zh, high(2*letterp)	
		cpi		r21,$70
		breq	play
checkletq:
		ldi		zl,	low(2*letterq)
		ldi		zh, high(2*letterq)	
		cpi		r21,$71
		breq	play
checkletr:
		ldi		zl,	low(2*letterr)
		ldi		zh, high(2*letterr)	
		cpi		r21,$72
		breq	play
checklets:
		ldi		zl,	low(2*letters)
		ldi		zh, high(2*letters)	
		cpi		r21,$73
		breq	play
checklett:
		ldi		zl,	low(2*lettert)
		ldi		zh, high(2*lettert)	
		cpi		r21,$74
		breq	play
checkletu:
		ldi		zl,	low(2*letteru)
		ldi		zh, high(2*letteru)	
		cpi		r21,$75
		breq	play
checkletv:
		ldi		zl,	low(2*letterv)
		ldi		zh, high(2*letterv)	
		cpi		r21,$76
		breq	play
checkletw:
		ldi		zl,	low(2*letterw)
		ldi		zh, high(2*letterw)	
		cpi		r21,$77
		breq	play
checkletx:
		ldi		zl,	low(2*letterx)
		ldi		zh, high(2*letterx)	
		cpi		r21,$78
		breq	play
checklety:
		ldi		zl,	low(2*lettery)
		ldi		zh, high(2*lettery)	
		cpi		r21,$79
		breq	play
checkletz:
		ldi		zl,	low(2*letterz)
		ldi		zh, high(2*letterz)	
		cpi		r21,$7a
		breq	play
checkspace:
		rcall	sound_off
		rjmp	end
;sous-routine qui joue le code morse de la lettre
play:	
		rcall	sound_off
		lpm
		adiw	zl,1
		tst		r0
		breq	end
		ldi		a0,100000/517
		mov		b0,r0
		rcall	sound
		rjmp	play


end:
		ret