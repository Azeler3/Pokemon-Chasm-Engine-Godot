class_name DamageCalculator

static func move_type_for(battle : Battle, user : Battler, target: Battler, move : MoveData, effect : MoveEffect) -> StringName:
	return ""

static func rolls_hit(battle : Battle, user : Battler, target : Battler, move : MoveData, effect : MoveEffect) -> bool : 
	return true

static func calculate(battle : Battle, user : Battler, target : Battler, move : MoveData, effect : MoveEffect) -> DamageResult :
	return DamageResult.new()

class DamageResult :
	var damage : int
