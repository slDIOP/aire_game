extends Control

@onready var level1_button = $CenterContainer/VBoxContainer/Level1Button
@onready var level2_button = $CenterContainer/VBoxContainer/Level2Button
@onready var quit_button = $CenterContainer/VBoxContainer/QuitButton

func _ready():
	level1_button.connect("pressed", Callable(self, "_on_level1_pressed"))
	level2_button.connect("pressed", Callable(self, "_on_level2_pressed"))
	quit_button.connect("pressed", Callable(self, "_on_quit_pressed"))

func _on_level1_pressed():
	GameState.difficulty = 1
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_level2_pressed():
	GameState.difficulty = 2
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_quit_pressed():
	get_tree().quit()
