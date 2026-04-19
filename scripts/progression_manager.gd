extends Node

var progression_data: ProgressionData

func _ready() -> void:
	progression_data = load("res://data/progression.tres")
	
func on_level_completed(id: String) -> void:
	# 1. Update profile
	GameState.set_last_level_completed(id)
	
	# 2. Determine next level
	var next_id = progression_data.levels.get(id)
	
	# 3. Unlock next level (if any)
	if next_id != null:
		GameState.unlock(next_id)
		_load_level(next_id)
	else:
		_return_to_title()
		
func _load_level(id: String) -> void:
	get_tree().change_scene_to_file("res://scenes/levels/%s.tscn" % id)
	
func _return_to_title() -> void:
	get_tree().change_scene_to_file("res://scenes/title/TitleScene.tscn")
