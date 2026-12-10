class_name ItemEffects

static func on_end_of_using_move(battle : Battle, battler : Battler) -> Array[String] :
	return []

static func on_damage_taken(battle : Battle, target : Battler, total_damage : int) -> Array[String] :
	return []

static func survives_lethal_hit(battler : Battler) -> bool :
	return false

static func on_end_of_round(battle : Battle, battler : Battler) -> Array[String]:
	return []

static func speed_multiplier(battler : Battler) -> float :
	return 1.0

static func blocks_status(battler : Battler, status_id : StringName) -> bool :
	return false

static func extends_weather(battler : Battler, weather_id : StringName) -> bool :
	return false

static func can_use_in_battle(battle : Battle, battler : Battler, item_id : String) -> bool :
	return false
