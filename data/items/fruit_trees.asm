FruitTreeItems:
; entries correspond to FRUITTREE_* constants: each tree's item is named with its constant
; (fruittree_const)
	table_width 2
	for _FT_TREE, 1, NUM_FRUIT_TREES + 1
		dw FRUITTREE_ITEM_{d:_FT_TREE}
	endr
	assert_table_length NUM_FRUIT_TREES

FruitTreeApricorns::
; a bit per FRUITTREE_* constant, from its item: set for an apricorn tree, clear for a berry tree.
; A tree's fruit object picks its frame from it (SetFacingFruitTree).
	for _FT_BYTE, (NUM_FRUIT_TREES + 7) / 8
		DEF _FT_BITS = 0
		for _FT_BIT, 8
			DEF _FT_TREE = _FT_BYTE * 8 + _FT_BIT + 1
			if _FT_TREE <= NUM_FRUIT_TREES
				fruit_tree_fruit FRUITTREE_ITEM_{d:_FT_TREE}
				DEF _FT_BITS |= FRUIT_TREE_IS_APRICORN << _FT_BIT
			endc
		endr
		db _FT_BITS
	endr
