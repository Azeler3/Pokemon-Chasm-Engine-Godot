class_name Minigames
## The short way to start a minigame

## The list of games in the game, where the ID is looked up
const LIBRARY_PATH: String = "res://data/minigames/minigame_library.tres"

## The location for duel rules, which isn't its own screen
const DUEL_RULES_PATH: String = "res://data/minigames/duel_rules.tres"

## The Triple Triad rules a duel falls back to
const TRIAD_RULES_PATH: String = "res://data/minigames/triad_rules.tres"

const COIN_CASE: StringName = &"COINCASE"

const VOLTORB_FLIP: StringName = &"VOLTORBFLIP"
const SLOT_MACHINE: StringName = &"SLOTMACHINE"
const MINING: StringName = &"MINING"
const TILE_PUZZLE: StringName = &"TILEPUZZLE"
const TRIAD_DUEL: StringName = &"TRIADDUEL"
const TRIAD_SHOP: StringName = &"TRIADSHOP"

static var _library: MinigameLibrary = null
static var _duel_rules: DuelRules = null



## The project's list of games, loaded on first use.
static func library() -> MinigameLibrary:
	if _library != null:
		return _library
	if ResourceLoader.exists(LIBRARY_PATH):
		_library = ResourceLoader.load(LIBRARY_PATH, "") as MinigameLibrary
	if _library == null:
		_library = MinigameLibrary.new()
		push_warning("Minigames: %s is missing; no game can be opened." % LIBRARY_PATH)
	return _library

## Forgets the loaded library, for a tool that has just edited it.
static func reload() -> void:
	_library = null
	_duel_rules = null

static func has(id: StringName) -> bool:
	var entry: MinigameEntry = library().entry(id)
	return entry != null and entry.is_playable()

## Plays the game called [param id] and returns whatever it closed with
static func open(id: StringName, setup: Callable = Callable()) -> Variant:
	var entry: MinigameEntry = library().entry(id)
	if entry == null:
		push_error("Minigames: there is no game called '%s'." % id)
		return null
	if not entry.is_playable():
		await Field.say(entry.excuse())
		return null
	await SceneRouter.fade_out()
	var result: Variant = await SceneRouter.push_screen(entry.scene, setup)
	await SceneRouter.fade_in()
	return result


# === The Game Corner ===

## Plays Voltorb Flip and returns the coins won.
static func voltorb_flip() -> int:
	if not _has_coin_case():
		await Field.say("You can't play unless you have a Coin Case.")
		return 0
	if _coins() >= GameSettings.data.max_coins:
		await Field.say("Your Coin Case is full!")
		return 0
	var won: Variant = await open(VOLTORB_FLIP)
	return int(won) if won != null else 0

## Plays a slot machine and returns how many coins the player is up or down by.
static func slot_machine(difficulty: int = 1) -> int:
	if not _has_coin_case():
		await Field.say("It's a Slot Machine.")
		return 0
	if _coins() <= 0:
		await Field.say("You don't have any Coins to play!")
		return 0
	if _coins() >= GameSettings.data.max_coins:
		await Field.say("Your Coin Case is full!")
		return 0
	var change: Variant = await open(SLOT_MACHINE, func(screen: Node) -> void:
		screen.difficulty = clampi(difficulty, 0, 2)
	)
	return int(change) if change != null else 0

static func _has_coin_case() -> bool:
	return GameState.bag.has_item(COIN_CASE)

static func _coins() -> int:
	return GameState.player.coins if GameState.player != null else 0

# === Mining ===

## Starts a wall mining, and returns the item ids of any retrieved items
static func mining() -> Array:
	var won: Variant = await open(MINING)
	return won if won is Array else []
