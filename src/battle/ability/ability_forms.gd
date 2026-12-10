class_name AbilityForms

static func begin_illusion(battle : Battle, battler : Battler) -> void :
	return

static func break_illusion(target : Battler, broken : Array[String]) -> bool :
	return false 

static func refresh_weather_forms(battle : Battle, user : Battler) -> Array[String] :
	return []

static func absorbs_hit(battle : Battle, user : Battler, move : MoveData, shielded : Array[String]) -> bool :
	return false

static func refresh_hp_forms(battle : Battle, battler : Battler) -> Array[String] :
	return []
