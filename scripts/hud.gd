extends CanvasLayer

@onready var health_label = $MarginContainer/VBoxContainer/HealthLabel
@onready var soldiers_label = $MarginContainer/VBoxContainer/SoldiersLabel
@onready var game_over_panel = $GameOverPanel
@onready var result_label = $GameOverPanel/VBoxContainer/ResultLabel
@onready var restart_button = $GameOverPanel/VBoxContainer/RestartButton
@onready var menu_button = $GameOverPanel/VBoxContainer/MenuButton

func _ready():
	game_over_panel.visible = false
	restart_button.connect("pressed", Callable(self, "_on_restart_pressed"))
	menu_button.connect("pressed", Callable(self, "_on_menu_pressed"))

func update_stats(health: int, soldiers: int):
	health_label.text = "Santé de l'avion: " + str(health)
	soldiers_label.text = "Soldats restants: " + str(soldiers)

func show_victory():
	result_label.text = "VICTOIRE !"
	result_label.add_theme_color_override("font_color", Color.GREEN)
	game_over_panel.visible = true

func show_defeat():
	result_label.text = "DÉFAITE !"
	result_label.add_theme_color_override("font_color", Color.RED)
	game_over_panel.visible = true

func _on_restart_pressed():
	get_tree().reload_current_scene()

func _on_menu_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
