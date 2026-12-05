BadgeScalingCaps:
; Maps whose LEVEL_FROM_BADGES trainers, wild Pokémon and gifts stop rising: map, the most badges their
; levels count. Maps not listed count every badge.
	map_id ROUTE_46
	db 7
	map_id MOUNT_MORTAR_1F_OUTSIDE
	db 7
	map_id MOUNT_MORTAR_1F_INSIDE
	db 7
	map_id MOUNT_MORTAR_B1F
	db 7
	map_id MOUNT_MORTAR_2F_INSIDE
	db 7 ; it opens at 8 (Waterfall); its offsets are set for base 36, so it plays as it did at 8
	map_id RUINS_OF_ALPH_RESEARCH_CENTER
	db 6 ; revived fossils: level 30 at most (BadgeBaseLevels 31, given at -1)
	db -1 ; end
