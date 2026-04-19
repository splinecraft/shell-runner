extends Control

@export var level_id: String = "level_01"

@onready var label: Label = $Label
@onready var back_button: Button = $BackButton

func _ready() -> void:
	#label.text = "Level %s" % GameState.current_level_index
	back_button.pressed.connect(_on_back_pressed)
	
func _on_back_pressed():
	GameState.goto_scene("res://scenes/title/TitleScene.tscn")
	
func _input(event):
	if event.is_action("ui_accept"):
		ProgressionManager.on_level_completed(level_id)
