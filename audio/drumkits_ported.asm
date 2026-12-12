PortedDrumkits:
; Kits NUM_DRUMKITS and up, from Pokémon TCG and Pokémon Puzzle Challenge. Their drums use
; noise_step, which Crystal Tracker can't read, so they stay out of audio/drumkits.asm.
	dw Drumkit6
	dw Drumkit7

Drumkit6:
	dw TcgUnused
	dw TcgBass
	dw TcgUnused
	dw TcgSnare1
	dw TcgUnused
	dw TcgSnare2
	dw TcgUnused
	dw TcgSnare3
	dw TcgUnused
	dw TcgSnare4
	dw TcgUnused
	dw TcgUnused
	dw TcgSnare5

Drumkit7:
	dw TcgUnused
	dw PuzzleSweep
	dw PuzzleHat
	dw PuzzleLongHat
	dw PuzzleSnare
	dw PuzzleCrash
	dw PuzzleSnare2

TcgBass:
	noise_step 1, 13, 2, 70
	noise_freq_step 2, 97
	noise_step 1, 0, 8, 0
	sound_ret

TcgUnused:
	noise_step 1, 0, 8, 0
	sound_ret

TcgSnare1:
	noise_step 3, 10, 1, 22
	noise_freq_step 1, 21
	noise_freq_step 1, 23
	sound_ret

TcgSnare2:
	noise_step 1, 9, 5, 5
	noise_freq_step 1, 4
	noise_freq_step 1, 2
	noise_freq_step 1, 1
	sound_ret

TcgSnare3:
	noise_step 1, 11, 1, 2
	noise_freq_step 2, 1
	noise_step 1, 0, 8, 0
	sound_ret

TcgSnare4:
	noise_step 1, 8, 4, 4
	noise_freq_step 1, 2
	sound_ret

TcgSnare5:
	noise_step 1, 12, 4, 5
	noise_freq_step 8, 3
	noise_freq_step 16, 2
	noise_freq_step 16, 2
	noise_freq_step 1, 1
	sound_ret

; Pokémon Puzzle Challenge noise instruments, one step per frame they write

PuzzleSweep:
	noise_step 1, 10, 8, $4f
	noise_step 1,  9, 8, $5d
	noise_step 1,  8, 8, $5f
	noise_step 1,  4, 8, $6f
	noise_step 1,  2, 8, $7d
	noise_step 1,  1, 8, $7f
	noise_step 1,  0, 8, $7f
	sound_ret

PuzzleHat:
	noise_step 4, 4, 1, $03
	noise_step 1, 0, 8, $03
	sound_ret

PuzzleLongHat:
	noise_step 8, 8, 2, $03
	noise_step 1, 0, 8, $03
	sound_ret

PuzzleSnare:
	noise_step 1, 8, 8, $3d
	noise_step 1, 3, 8, $3d
	noise_step 3, 6, 2, $03
	noise_step 1, 0, 8, $03
	sound_ret

PuzzleCrash:
	noise_step 16, 13, 2, $02
	noise_freq_step 1, $02
	noise_step 1, 0, 8, $02
	sound_ret

PuzzleSnare2:
	noise_step 1, 10, 8, $2f
	noise_step 1,  6, 8, $2f
	noise_step 1,  3, 8, $2f
	noise_step 1,  2, 8, $2f
	noise_step 1,  1, 8, $2f
	noise_step 1,  0, 8, $2f
	sound_ret
