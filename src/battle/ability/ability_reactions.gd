class_name AbilityReactions

static func priority_bonus(battler : Battler, move: MoveData) -> int:
	return 0

static func before_move_used(battle : Battle, battler : Battler, move : MoveData, used_type : StringName) -> Array[String] :
	return []

static func after_move_used(battle : Battle, battler : Battler, move : MoveData, any_hit : bool) -> Array[String] :
	return []

static func explosion_is_damped(battle : Battle, battler : Battler, effect : MoveEffect) -> bool :
	return false

static func on_flinch(battle : Battle, battler : Battler) -> Array[String]:
	return []

static func blocks_move(battle : Battle, battler : Battler, target : Battler, move : MoveData, priority : int, blocked : Array[String]) -> bool :
	return false

static func bounces_move(battler : Battler, target : Battler, move : MoveData) -> bool :
	return false

static func ignores_protection(battler : Battler, move : MoveData) -> bool :
	return false

static func extra_hits(battler : Battler, move : MoveData, effect : MoveEffect) -> int :
	return 0

static func extra_hit_multiplier(user : Battler) -> float :
	return 1

static func on_hit_taken(battle : Battle, user : Battler, target : Battler, move : MoveData, move_type : StringName, total_damage : int, any_critical : bool) -> Array[String] :
	return []

static func on_damage_dealt(battle : Battle, user : Battler, target : Battler, total_damage : int) -> Array[String] :
	return []

static func ignores_redirection(battler : Battler) -> bool:
	return false
	
static func on_switch_out(battle : Battle, battler : Battler) -> Array[String]:
	return []

static func dancers_for(battle : Battle, user : Battler, move : MoveData) -> Array[Battler]:
	return []

static func on_faint(battle : Battle, battler : Battler, culprit : Battler, culprit_move : MoveData) -> Array[String] :
	return []

static func on_status_inflicted(battler : Battler, inflicter : Battler, status_id : StringName) -> Array[String] :
	return []
