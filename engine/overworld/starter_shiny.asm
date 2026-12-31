; Elm's starters were rolled shiny or not in the lab; this says whether a species of theirs was.

IsStarterShiny::
; in:  hl = a species index
; out: carry if it is one of Elm's starters or their evolutions, and the lab rolled that starter
;      shiny. Preserves hl.
	push hl
	ld d, h
	ld e, l
	ld hl, StarterShinyFlags
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .done ; the end; `or` has cleared carry
	ld a, c
	cp e
	jr nz, .next
	ld a, b
	cp d
	jr z, .found
.next
	inc hl
	inc hl
	jr .loop

.found
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a ; clears carry
	jr z, .done
	scf
.done
	pop hl
	ret

StarterShinyFlags:
; Each of Elm's starters' lines, and the lab flag that says whether that starter was rolled shiny:
; read for the starters on the lab's table, and for Silver's stolen line.
	dw CHIKORITA,  EVENT_ELMS_LAB_CHIKORITA_SHINY
	dw BAYLEEF,    EVENT_ELMS_LAB_CHIKORITA_SHINY
	dw MEGANIUM,   EVENT_ELMS_LAB_CHIKORITA_SHINY
	dw CYNDAQUIL,  EVENT_ELMS_LAB_CYNDAQUIL_SHINY
	dw QUILAVA,    EVENT_ELMS_LAB_CYNDAQUIL_SHINY
	dw TYPHLOSION, EVENT_ELMS_LAB_CYNDAQUIL_SHINY
	dw TOTODILE,   EVENT_ELMS_LAB_TOTODILE_SHINY
	dw CROCONAW,   EVENT_ELMS_LAB_TOTODILE_SHINY
	dw FERALIGATR, EVENT_ELMS_LAB_TOTODILE_SHINY
	dw 0 ; end
