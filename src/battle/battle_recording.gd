extends Resource
class_name BattleRecording

static func from_dict(dictionary : Dictionary) -> BattleRecording :
	return BattleRecording.new()

static func start(battle : Battle, record_name : String = "") -> BattleRecording :
	return BattleRecording.new()

static func path_for(name:String) -> String:
	return name

func save_to(path : String) -> bool:
	return true
