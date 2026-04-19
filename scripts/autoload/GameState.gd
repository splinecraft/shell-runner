extends Node

var current_level_index := 0
var profile := {
	"last_level_completed": "none",
	"unlocks": {},
	"character_level": 1
}

var settings := {
	"music_volume": 0.8,
	"sfx_volume": 0.8
}

func _ready() -> void:
	print("GameState initialized")
	
func goto_scene(path: String) -> void:
	get_tree().change_scene_to_file(path)
	
func start_new_game():
	current_level_index = 0
	goto_scene("res://scenes/levels/level_01.tscn")
	
func continue_game():
	var data = SaveManager.load_game()
	if data.is_empty():
		print("No save file found")
		return
		
	GameState.load_profile(data)
	var last = profile.last_level_completed
	
	var next_level = "level_01"
	if last != "none":
		next_level = last
	
	get_tree().change_scene_to_file("res://scenes/levels/%s.tscn" % next_level)
	
func open_options():
	print("Options pressed (placeholder)")
	
func quit_game():
	get_tree().quit()
	
func set_last_level_completed(id: String) -> void:
	if profile.last_level_completed == id:
		return
		
	profile.last_level_completed = id
	SaveManager.save_game(profile, settings)
	
func unlock(id:String) -> void:
	if profile.unlocks.get(id, false):
		return
		
	profile.unlocks[id] = true
	SaveManager.save_game(profile, settings)
	
func load_profile(data: Dictionary) -> void:
	if data.has("profile"):
		profile = data.profile
	if data.has("settings"):
		settings = data.settings
