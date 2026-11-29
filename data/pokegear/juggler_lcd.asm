; Made by plans/juggler_art/cut_lcd.py from gfx/pokegear/juggler_lcd.png; run it again after
; changing the art.

; the lit pieces' sprite tiles (juggler_pieces.png), and the ball's
DEF JUGGLER_PIECES_TILES EQU 32
DEF JUGGLER_BALL_TILE EQU 22
; each arc's last position, its right catch spot; 0 is its left
DEF JUGGLER_INNER_LAST EQU 7
DEF JUGGLER_MIDDLE_LAST EQU 9
DEF JUGGLER_OUTER_LAST EQU 11
; the crash's steps, lit one more at a time
DEF JUGGLER_CRASH_STEPS EQU 4
; the LCD cells his poses redraw, and the tiles they take from juggler_poses.png
DEF JUGGLER_POSE_CELLS EQU 22
DEF JUGGLER_POSE_TILES EQU 44

; Each sprite list: its count, then each sprite's OAM y, x, tile and flips.

JugglerForearms:
; each side's forearm for hand positions 0-2: left, then right
	dw .Left0, .Left1, .Left2
	dw .Right0, .Right1, .Right2
.Left0:
	db 7
	db 112, 38, 0, 0
	db 112, 46, 1, 0
	db 120, 38, 2, 0
	db 120, 46, 3, 0
	db 120, 54, 2, OAM_XFLIP | OAM_YFLIP
	db 128, 46, 4, 0
	db 128, 54, 5, 0
.Left1:
	db 4
	db 112, 50, 6, 0
	db 112, 58, 7, 0
	db 120, 50, 8, 0
	db 120, 58, 9, 0
.Left2:
	db 3
	db 112, 61, 10, 0
	db 112, 69, 7, 0
	db 120, 61, 11, 0
.Right0:
	db 4
	db 112, 106, 12, 0
	db 112, 114, 13, 0
	db 120, 106, 14, 0
	db 120, 114, 15, 0
.Right1:
	db 3
	db 112, 117, 16, 0
	db 112, 125, 7, 0
	db 120, 117, 17, 0
.Right2:
	db 5
	db 112, 128, 18, 0
	db 112, 136, 5, 0
	db 120, 120, 19, 0
	db 120, 128, 20, 0
	db 128, 120, 21, 0

JugglerCrashes:
; each side's crash's steps: left, then right
	dw .Left0, .Left1, .Left2, .Left3
	dw .Right0, .Right1, .Right2, .Right3
.Left0:
	db 2
	db 136, 48, 23, 0
	db 144, 48, 24, 0
.Left1:
	db 2
	db 136, 40, 25, 0
	db 144, 40, 26, 0
.Left2:
	db 4
	db 136, 24, 27, 0
	db 136, 32, 28, 0
	db 144, 24, 29, 0
	db 144, 32, 30, 0
.Left3:
	db 1
	db 128, 32, 31, 0
.Right0:
	db 2
	db 136, 120, 23, OAM_XFLIP
	db 144, 120, 24, OAM_XFLIP
.Right1:
	db 2
	db 136, 128, 25, OAM_XFLIP
	db 144, 128, 26, OAM_XFLIP
.Right2:
	db 4
	db 136, 144, 27, OAM_XFLIP
	db 136, 136, 28, OAM_XFLIP
	db 144, 144, 29, OAM_XFLIP
	db 144, 136, 30, OAM_XFLIP
.Right3:
	db 1
	db 128, 136, 31, OAM_XFLIP

JugglerArcInner:
	db 102, 59
	db 88, 61
	db 75, 67
	db 65, 76
	db 65, 93
	db 75, 102
	db 88, 108
	db 102, 110
JugglerArcMiddle:
	db 102, 48
	db 87, 50
	db 72, 55
	db 59, 63
	db 51, 76
	db 51, 93
	db 59, 106
	db 72, 114
	db 87, 119
	db 102, 121
JugglerArcOuter:
	db 102, 37
	db 86, 38
	db 70, 43
	db 56, 50
	db 44, 61
	db 37, 76
	db 37, 93
	db 44, 108
	db 56, 119
	db 70, 126
	db 86, 131
	db 102, 132
JugglerArcsEnd:

JugglerPoseCells:
; each cell's place from the LCD's top left, row * SCREEN_WIDTH + column
	dw 205, 206, 213, 214, 225, 226, 233, 234
	dw 247, 248, 251, 252, 267, 268, 269, 270
	dw 271, 272, 288, 289, 290, 291

JugglerPoses:
; each pose's tile for each cell: standing on his left leg (hand position 0), on both (1), on his
; right (2)
	db 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
	db 16, 17, 18, 19, 20, 21
	db 22, 23, 24, 25, 26, 27, 28, 29, 8, 9, 30, 31, 12, 13, 14, 32
	db 33, 34, 18, 19, 35, 36
	db 0, 1, 2, 3, 4, 5, 6, 7, 37, 38, 30, 31, 39, 40, 41, 32
	db 33, 34, 42, 43, 35, 36
JugglerPosesEnd:
