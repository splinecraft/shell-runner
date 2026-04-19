extends Node

const SAVE_PATH := "user://savegame.json"

func save_game(profile: Dictionary, settings: Dictionary) -> void:
	var data := {
		"profile": profile,
		"settings": settings
	}
	
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()
	else:
		print("Failed to open save file for writing")
		
func load_game() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}  # no save file yet
		
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		return {} # failed to open file
		
	var content := file.get_as_text()
	file.close()
	
	var result = JSON.parse_string(content)
	if typeof(result) == TYPE_DICTIONARY:
		return result
	else:
		print("Save file corrupted or invalid JSON")
		return {}
