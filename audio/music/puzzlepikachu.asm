; converted from Pokémon Puzzle Challenge's Music_MahoganyGym by tools/joe_tools/puzzle_music_to_crystal.py

Music_PuzzlePikachu:
	channel_count 4
	channel 1, Music_PuzzlePikachu_Ch1
	channel 2, Music_PuzzlePikachu_Ch2
	channel 3, Music_PuzzlePikachu_Ch3
	channel 4, Music_PuzzlePikachu_Ch4

Music_PuzzlePikachu_Ch1:
	note_type 12, 0, 0
	volume 7, 7
	volume_envelope 7, 3
	tempo 137
	duty_cycle 3
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO_2
	rest 10
	octave 3
	note C_, 2
	note D_, 2
	note E_, 2
.branch1:
	sound_call .branch2
	sound_call .branch3
	sound_call .branch2
	sound_call .branch4
	sound_loop 0, .branch1
.branch2:
	duty_cycle 0
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO_2
	octave 3
	note F_, 4
	rest 2
	note F_, 3
	rest 1
	note A#, 1
	rest 1
	note A_, 1
	rest 1
	note G_, 1
	rest 1
	note A_, 4
	rest 2
	note F_, 1
	rest 1
	note D_, 2
	octave 4
	note F_, 1
	rest 1
	note E_, 1
	note F_, 3
	octave 3
	note G_, 4
	rest 2
	note G_, 3
	rest 1
	note A_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 4
	rest 2
	note E_, 1
	rest 1
	note C_, 2
	octave 4
	note C_, 1
	rest 1
	note D_, 1
	note E_, 3
	rest 16
	rest 10
	note F_, 1
	rest 1
	note E_, 1
	note F_, 16
	tie
	note F_, 3
	rest 16
	octave 2
	note A#, 6
	octave 3
	note D_, 6
	note A#, 2
	rest 2
	note A_, 6
	note F_, 1
	rest 1
	note D_, 4
	rest 4
	octave 2
	note A#, 6
	octave 3
	note C#, 5
	rest 1
	note C#, 2
	rest 2
	sound_ret
.branch3:
	octave 3
	note C_, 16
	note C_, 1
	rest 1
	note G_, 1
	rest 1
	note A_, 1
	rest 1
	octave 4
	note C_, 1
	rest 9
	sound_ret
.branch4:
	octave 3
	note C_, 4
	rest 4
	octave 2
	note G_, 4
	note A_, 4
	octave 3
	note A#, 1
	octave 4
	note D_, 1
	note F_, 1
	note A#, 1
	octave 3
	note A#, 1
	octave 4
	note D_, 1
	note F_, 1
	note A#, 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note E_, 1
	rest 1
	note F_, 3
	note E_, 1
	rest 2
	note D_, 2
	rest 8
	octave 3
	note G_, 1
	note A#, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	note G_, 1
	note A#, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	note E_, 1
	note G_, 1
	note C_, 1
	note E_, 1
	note E_, 1
	note G_, 1
	note C_, 1
	note E_, 1
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO_2
	note G_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 1
	rest 1
	octave 2
	note F_, 2
	rest 1
	note E_, 1
	rest 2
	note F_, 1
	rest 1
	octave 3
	note D_, 1
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 9, 2
	note F_, 1
	note A#, 1
	octave 2
	note A#, 1
	octave 3
	note D_, 1
	note F_, 1
	note A#, 1
	octave 2
	note A#, 1
	octave 3
	note E_, 1
	note G_, 1
	octave 4
	note C_, 1
	octave 3
	note C_, 1
	note E_, 1
	note G_, 1
	octave 4
	note C_, 1
	octave 3
	note C_, 1
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO_2
	octave 4
	note E_, 2
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note F#, 1
	rest 3
	octave 3
	note F#, 1
	rest 1
	note F#, 1
	note F#, 1
	rest 2
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 6, 2
	octave 2
	note A#, 1
	octave 3
	note D_, 1
	note F_, 1
	octave 2
	note G_, 1
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 8, 2
	note A#, 1
	octave 3
	note D_, 1
	note F_, 1
	octave 2
	note G_, 1
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 9, 2
	note A#, 1
	octave 3
	note D_, 1
	note F_, 1
	octave 2
	note G_, 1
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 11, 2
	note A#, 1
	octave 3
	note D_, 1
	octave 2
	note A#, 1
	note G_, 1
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO_2
	rest 10
	note G_, 1
	rest 2
	note G_, 2
	rest 1
	note F_, 2
	rest 1
	note E_, 1
	rest 2
	note F_, 2
	rest 8
	note A_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 2
	rest 8
	octave 3
	note F_, 2
	rest 1
	note E_, 1
	rest 2
	note F_, 2
	rest 8
	note A_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 1
	rest 3
	note A_, 1
	rest 1
	note A_, 1
	note G_, 2
	rest 1
	note G_, 2
	rest 14
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_ret

Music_PuzzlePikachu_Ch2:
	note_type 12, 0, 0
	volume 7, 7
	volume_envelope 7, 3
	tempo 137
	duty_cycle 2
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	octave 3
	note C_, 2
	note D_, 2
	note E_, 2
	note D_, 2
	note E_, 2
	note G_, 2
	note A_, 2
	note A#, 2
.branch5:
	sound_call .branch6
	sound_call .branch7
	sound_call .branch6
	sound_call .branch8
	sound_loop 0, .branch5
.branch6:
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	pitch_script PITCH_SCRIPT_PUZZLE_SHORT_SCOOP
	octave 4
	note C_, 4
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	rest 2
	note D_, 3
	rest 1
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note A#, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	octave 4
	note C_, 4
	rest 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	octave 3
	note A_, 1
	rest 1
	note F_, 2
	octave 4
	note A_, 1
	rest 1
	note G_, 1
	note A_, 3
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	octave 3
	note A#, 4
	rest 2
	octave 4
	note C_, 3
	rest 1
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	note C_, 1
	rest 1
	octave 3
	note A#, 1
	rest 1
	note A_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	note A#, 4
	rest 2
	note G_, 1
	rest 1
	note E_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	octave 4
	note E_, 1
	rest 1
	note F_, 1
	note G_, 3
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	note_type 4, 0, 0
	octave 3
	note C#, 1
	note_type 68, 0, 0
	note D_, 1
	note_type 12, 0, 0
	note F_, 6
	octave 4
	note D_, 2
	rest 2
	note C_, 6
	octave 3
	note A_, 1
	rest 1
	note F_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	octave 4
	note A_, 1
	rest 1
	note G_, 1
	note A_, 3
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	octave 3
	note D_, 6
	note F_, 6
	octave 4
	note D_, 4
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	note C_, 4
	octave 3
	note E_, 4
	note D_, 4
	note E_, 2
	rest 2
	note D_, 6
	note F_, 6
	octave 4
	note D_, 2
	rest 2
	pitch_script PITCH_SCRIPT_PUZZLE_SHORT_SCOOP
	note C_, 6
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	octave 3
	note A_, 1
	rest 1
	note F_, 4
	rest 4
	note C#, 6
	note F_, 6
	note G_, 4
	sound_ret
.branch7:
	octave 3
	note F_, 16
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	note E_, 1
	rest 1
	octave 4
	note E_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 10
	sound_ret
.branch8:
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	octave 3
	note F_, 4
	rest 2
	octave 2
	note F_, 2
	note A#, 4
	octave 3
	note C_, 4
	octave 4
	note F_, 2
	rest 4
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	note D_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	pitch_script PITCH_SCRIPT_PUZZLE_SHORT_SCOOP
	note A_, 3
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	note G_, 1
	rest 2
	note F_, 2
	rest 8
	rest 4
	note F_, 6
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note A_, 1
	rest 1
	octave 4
	note C_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 1
	rest 1
	octave 2
	note A_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 1
	rest 1
	rest 4
	octave 4
	note F_, 6
	note D_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note A_, 2
	octave 5
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note F_, 2
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	octave 4
	note A_, 1
	rest 1
	pitch_script PITCH_SCRIPT_PUZZLE_SHORT_SCOOP
	note A#, 3
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	note A_, 1
	rest 2
	note F_, 6
	rest 4
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	octave 2
	note A#, 3
	note A_, 1
	rest 2
	note F_, 1
	rest 3
	octave 3
	note C_, 1
	rest 2
	octave 2
	note A#, 2
	rest 1
	note A_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 2
	rest 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	duty_cycle 0
	octave 4
	note D_, 1
	note D_, 2
	note D_, 1
	note D_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	duty_cycle 2
	octave 3
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 2
	rest 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	duty_cycle 0
	octave 4
	note D_, 1
	note D_, 2
	note D_, 1
	note D_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	duty_cycle 2
	octave 3
	note A_, 2
	rest 1
	note G_, 1
	rest 2
	note A_, 2
	rest 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	duty_cycle 0
	octave 4
	note D_, 1
	note D_, 2
	note D_, 1
	note D_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	duty_cycle 2
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note D_, 1
	note C_, 2
	rest 1
	note C_, 2
	rest 2
	note D_, 2
	rest 2
	note C_, 2
	note F_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 2
	rest 2
	note C_, 1
	rest 1
	note D_, 2
	rest 2
	octave 3
	note A_, 2
	rest 1
	note A#, 1
	rest 2
	octave 4
	note C_, 2
	rest 2
	octave 2
	note C_, 2
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note A_, 2
	note A#, 1
	rest 1
	note A_, 1
	rest 1
	note F_, 1
	rest 1
	note C_, 2
	rest 1
	note C_, 2
	rest 1
	note D_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_STEP_FADE
	duty_cycle 2
	octave 5
	note C_, 1
	note C_, 1
	octave 6
	note C_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	duty_cycle 0
	octave 5
	note C_, 1
	note C_, 1
	octave 6
	note C_, 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	duty_cycle 2
	octave 4
	note C#, 2
	rest 2
	note D#, 2
	rest 2
	octave 3
	note A#, 2
	note B_, 1
	rest 1
	octave 4
	note C#, 1
	rest 1
	note F#, 1
	rest 1
	note F_, 2
	rest 2
	note G#, 1
	rest 1
	volume_script VOLUME_SCRIPT_PUZZLE_STEP_FADE
	duty_cycle 2
	octave 5
	note C#, 2
	note C#, 1
	note C#, 1
	duty_cycle 0
	volume_script VOLUME_SCRIPT_PUZZLE_ECHO
	octave 6
	note C#, 2
	octave 5
	note C#, 1
	note C#, 1
	octave 6
	note C#, 2
	rest 2
	volume_script VOLUME_SCRIPT_PUZZLE_HOLD_7_FADE
	duty_cycle 2
	octave 3
	note C#, 1
	rest 1
	note D#, 2
	rest 2
	note F_, 3
	note G#, 1
	rest 2
	octave 4
	note C#, 2
	rest 16
	sound_ret

Music_PuzzlePikachu_Ch3:
	note_type 12, 1, 0
	wave_bank 1
	pitch_offset 0
	volume_script NO_VOLUME_SCRIPT
	volume_envelope 1, 2
	pitch_script PITCH_SCRIPT_PUZZLE_VIBRATO
	rest 4
	octave 3
	note C_, 2
	octave 2
	note A#, 2
	note A_, 2
	note G_, 2
	note F_, 2
	note E_, 2
.branch9:
	sound_call .branch10
	sound_call .branch11
	sound_call .branch10
	sound_call .branch12
	sound_call .branch13
	sound_loop 0, .branch9
.branch10:
	octave 2
	note G_, 2
	rest 2
	note G_, 3
	note D_, 1
	note F_, 1
	rest 1
	note G_, 2
	rest 2
	note A_, 3
	rest 1
	note G_, 1
	rest 1
	note A_, 2
	note C_, 2
	note D_, 1
	rest 1
	note D_, 4
	note F_, 1
	rest 1
	note G_, 2
	rest 2
	note G_, 3
	note D_, 1
	note F_, 1
	rest 1
	note G_, 4
	octave 3
	note C_, 2
	rest 2
	note C_, 1
	rest 1
	note C_, 2
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	octave 2
	note A#, 1
	note A_, 1
	note G_, 2
	rest 2
	note G_, 2
	rest 1
	note G_, 1
	rest 2
	note G_, 2
	rest 2
	note G_, 1
	rest 1
	note A_, 2
	rest 1
	note A_, 1
	rest 2
	note C_, 2
	note D_, 1
	rest 1
	note D_, 4
	octave 3
	note D_, 1
	rest 1
	octave 2
	note G_, 2
	rest 1
	note G_, 1
	note F_, 1
	note G_, 1
	rest 1
	note G_, 1
	rest 2
	note G_, 2
	rest 2
	note G_, 1
	rest 1
	note A_, 2
	rest 1
	note A_, 1
	octave 3
	note C_, 1
	octave 2
	note A_, 1
	octave 3
	note C_, 1
	note C#, 1
	note D_, 1
	rest 1
	note F_, 3
	octave 2
	note G_, 1
	note F_, 1
	note D_, 1
	note G_, 2
	rest 2
	note G_, 2
	rest 1
	note G_, 1
	rest 2
	note G_, 2
	rest 2
	note G_, 1
	rest 1
	note A_, 2
	rest 1
	note A_, 1
	rest 2
	note C_, 2
	note D_, 1
	rest 1
	note D_, 2
	rest 2
	note D_, 2
	sound_ret
.branch11:
	octave 2
	note F#, 2
	rest 2
	note F#, 2
	rest 1
	note F#, 1
	rest 2
	note F#, 2
	rest 2
	octave 3
	note C_, 2
	rest 2
	note C_, 1
	rest 1
	note C_, 2
	octave 2
	note G_, 2
	note C_, 3
	rest 1
	note C_, 2
	note G_, 2
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note E_, 1
	rest 3
	note C_, 3
	octave 2
	note G_, 1
	note C_, 1
	note E_, 1
	sound_ret
.branch12:
	octave 2
	note F#, 2
	rest 2
	note F#, 2
	rest 1
	note F#, 1
	rest 2
	octave 3
	note C#, 2
	rest 2
	note C#, 2
	sound_ret
.branch13:
	octave 2
	note F_, 2
	rest 1
	note F_, 1
	rest 2
	note F_, 2
	octave 3
	note D#, 4
	note F_, 4
	note A#, 4
	rest 12
	note A_, 2
	rest 1
	note A_, 1
	rest 2
	note D_, 2
	rest 2
	note D_, 1
	rest 1
	note D_, 1
	note C_, 2
	rest 1
	octave 2
	note G_, 2
	rest 1
	note G_, 1
	rest 2
	note G_, 2
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 2
	note A_, 2
	rest 1
	note A_, 1
	rest 2
	note D_, 2
	octave 3
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 1
	rest 1
	octave 2
	note A#, 2
	rest 2
	note A#, 2
	rest 1
	note A#, 1
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 2
	note E_, 2
	note A_, 2
	rest 1
	note A_, 1
	rest 2
	note D_, 2
	rest 2
	note D_, 1
	rest 1
	note D_, 1
	note D_, 1
	rest 2
	rest 8
	octave 4
	note A#, 3
	note A_, 1
	rest 2
	note F_, 2
	octave 2
	note A#, 3
	note A_, 1
	rest 2
	note F_, 1
	rest 3
	octave 3
	note C_, 1
	rest 2
	note C_, 2
	rest 1
	octave 2
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 2
	rest 8
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 2
	rest 8
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 2
	rest 8
	octave 3
	note D_, 2
	rest 1
	note C_, 1
	rest 2
	note D_, 1
	rest 3
	note D_, 1
	rest 1
	note D_, 1
	note C_, 2
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 3
	note C_, 1
	octave 2
	note C_, 1
	rest 16
	note C_, 2
	rest 1
	note C_, 2
	rest 1
	note D_, 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C_, 2
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note C#, 2
	octave 3
	note C#, 1
	rest 1
	octave 2
	note G#, 1
	note F#, 1
	note F_, 1
	note C#, 1
	sound_ret

Music_PuzzlePikachu_Ch4:
	toggle_noise 7
	drum_speed 12
	rest 16
.branch14:
	sound_call .branch15
	sound_loop 0, .branch14
.branch15:
	drum_note 5, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 2
	drum_note 4, 1
	drum_note 6, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 1, 3
	drum_note 1, 3
	drum_note 1, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 6, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	rest 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 1, 1
	rest 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 6, 2
	drum_note 6, 1
	drum_note 6, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 4, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 1, 1
	drum_note 2, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 1, 1
	drum_note 4, 1
	drum_note 4, 1
	drum_note 6, 1
	drum_note 6, 2
	drum_note 4, 1
	drum_note 6, 1
	sound_ret
