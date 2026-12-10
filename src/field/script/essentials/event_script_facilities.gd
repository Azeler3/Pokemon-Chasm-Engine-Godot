class_name EventScriptFacilities
extends RefCounted
## The static systems such as pokegear, daycare, safari zone, etc.
## These are seperate from [EventScriptRecievers] as they are more than read/write

## The bridge this belongs to, held weakly because it would cause a circular dependency otherwise
var bridge: EventScriptBridge:
	get:
		return _bridge.get_ref() as EventScriptBridge if _bridge != null else null

var _bridge: WeakRef = null

## The Frontier challenge last named, and its state
var _challenge_name: String = "towersingle"
var _challenge_rules: ChallengeRules = null
var _challenge_decision: int = 0
var _challenge_won: bool = false



func _init(for_bridge: EventScriptBridge) -> void:
	_bridge = weakref(for_bridge)


## Runs `<receiver>.<method>(...)` when [param receiver] names one of these systems,
## otherwise [constant EventScriptBridge.Unsupported]
func dispatch(receiver: String, method: String, arguments: Array, raw: String) -> Variant:
	match receiver:
		"pbBattleChallenge":
			return await challenge(method, arguments, raw)
		"pbBattleChallenge.extra":
			return _challenge_extra(method, raw)
	return EventScriptBridge.Unsupported.new(raw)

static func _start_version(arguments: Array) -> int:
	return int(_number(arguments[2])) if arguments.size() >= 3 else 0

static func _is_number(value: Variant) -> bool:
	return value is int or value is float

# === Battle Frontier ===

## `pbBattleChallenge` — the Battle Frontier attendant's script
func challenge(method: String, arguments: Array, raw: String) -> Variant:
	match method:
		"set":
			if not arguments.is_empty():
				_challenge_name = String(arguments[0])
				if arguments.size() >= 3 and arguments[2] is ChallengeRules:
					_challenge_rules = arguments[2]
				return true
		"start":
			_challenge_won = await Field.run_challenge(challenge_facility(), _challenge_rules)
			_challenge_decision = 1 if _challenge_won else 2
			return _challenge_won
		"decision":
			return _challenge_decision
		"setDecision":
			if not arguments.is_empty():
				_challenge_decision = int(_number(arguments[0]))
				return true
		"wins", "battleNumber":
			return Field.challenge_streak(challenge_facility())
		"getPreviousWins":
			return Field.challenge_streak(_facility_named(arguments))
		"getMaxWins":
			return Field.challenge_best_streak(_facility_named(arguments))
		"pbGoOn", "pbGoToStart", "pbAddWin", "pbRest", "pbCancel", "pbEnd":
			return true
		"pbResting?":
			return false
		"pbMatchOver?":
			return true
		"extra":
			return EventScriptBridge.Handle.new("pbBattleChallenge.extra")
	return EventScriptBridge.Unsupported.new(raw)


## The Battle Factory's swaps and the rental teams
static func _challenge_extra(method: String, raw: String) -> Variant:
	match method:
		"pbPrepareRentals", "pbChooseRentals", "pbPrepareSwaps", "pbChooseSwaps":
			return true
	return EventScriptBridge.Unsupported.new(raw)


func _facility_named(arguments: Array) -> StringName:
	if arguments.is_empty():
		return challenge_facility()
	return EventScriptGlobals.facility_of(String(arguments[0]))


## The Frontier building the attendant's script is about
func challenge_facility() -> StringName:
	return EventScriptGlobals.facility_of(_challenge_name)


# === Internals ===

static func _id_of(value: Variant) -> StringName:
	if value is GameDataResource:
		return value.id
	return StringName(String(value))


static func _number(value: Variant) -> float:
	return EventScriptBridge.as_number(value)
