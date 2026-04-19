extends Control

@onready var btn_new_game: Button = $VBoxContainer/Button_NewGame
@onready var btn_continue: Button = $VBoxContainer/Button_Continue
@onready var btn_options: Button = $VBoxContainer/Button_Options
@onready var btn_quit: Button = $VBoxContainer/Button_Quit

func _ready():
	btn_new_game.pressed.connect(_on_new_game)
	btn_continue.pressed.connect(_on_continue)
	btn_options.pressed.connect(_on_options)
	btn_quit.pressed.connect(_on_quit)
	
func _on_new_game():
	GameState.start_new_game()
	
func _on_continue():
	GameState.continue_game()
	
func _on_options():
	GameState.open_options()
	
func _on_quit():
	GameState.quit_game()
	
