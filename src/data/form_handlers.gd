class_name FormHandlers

const TYPE_ITEM_FORMS : Dictionary[StringName, PackedStringArray] = {}

static func default_form(pokemon : Pokemon) -> int :
	return 0

static func on_leaving_battle(pokemon : Pokemon, used_in_battle : bool, end_battle:bool) -> int :
	return 0

static func on_entering_battle(pokemon : Pokemon, is_wild : bool) -> int :
	return 0
