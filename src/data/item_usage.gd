class_name ItemUsage

static func can_use_on(item: ItemData, pokemon: Pokemon) -> bool :
	return false

static func use_on_pokemon(item : ItemData, pokemon : Pokemon, index: int, lesson: MoveLearning) -> bool:
	return false

const MOVE_TARGET_ITEMS = {}
