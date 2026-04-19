extends Node2D

func _ready():
	print("Booting...")
	await get_tree().create_timer(0.2).timeout
	GameState.goto_scene("res://scenes/title/TitleScene.tscn")
