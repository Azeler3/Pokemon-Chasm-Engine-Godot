class_name AbilityEffects

const UNSUPPRESSABLE : Array[StringName] = []
const MENTAL_EFFECTS : Array[StringName] = []

static func on_switch_in(battle : Battle, battler : Battler) -> Array[String]:
	return []

static func on_end_of_round(battle : Battle, battler : Battler) -> Array[String]:
	return []

static func ignores_abilities(battler : Battler) -> bool :
	return false

static func speed_multiplier(battler : Battler) -> float :
	return 1.0

static func blocks_mental_effect(battler: Battler, effect_name : StringName) -> bool :
	return false

static func traps_opponent(opponent : Battler, battler : Battler) -> bool :
	return false

static func blocks_status(battler : Battler, status_id : StringName) -> bool :
	return false
