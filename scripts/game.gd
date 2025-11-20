extends Node3D

@onready var player = $Player
@onready var hud = $HUD
@onready var soldier_spawn_timer = $SoldierSpawnTimer

var soldier_scene = preload("res://scenes/soldier.tscn")
var total_soldiers = 20
var remaining_soldiers = 50
var player_health = 100
var game_over = false
var difficulty = 1


func _ready():
	difficulty = GameState.difficulty
	spawn_environment()
	spawn_soldiers()
	update_hud()
	
	# Ajuster la difficulté
	if difficulty == 2:
		soldier_spawn_timer.wait_time = 0.5
	else:
		soldier_spawn_timer.wait_time = 1.0

func spawn_environment():
	# Créer le sol
	var ground = MeshInstance3D.new()
	var ground_mesh = PlaneMesh.new()
	ground_mesh.size = Vector2(500, 500)
	ground.mesh = ground_mesh
	
	var ground_material = StandardMaterial3D.new()
	ground_material.albedo_color = Color(0.3, 0.6, 0.3)
	ground.material_override = ground_material
	add_child(ground)
	
	# Créer des murs
	for i in range(10):
		create_wall(
			Vector3(randf_range(-80, 80), 5, randf_range(-80, 80)),
			Vector3(randf_range(5, 15), 10, randf_range(5, 15))
		)
	
	# Créer des arbres
	for i in range(20):
		create_tree(Vector3(randf_range(-90, 90), 0, randf_range(-90, 90)))

func create_wall(pos: Vector3, size: Vector3):
	var wall = StaticBody3D.new()
	var mesh_instance = MeshInstance3D.new()
	var box_mesh = BoxMesh.new()
	box_mesh.size = size
	mesh_instance.mesh = box_mesh
	
	var material = StandardMaterial3D.new()
	material.albedo_color = Color(0.6, 0.6, 0.6)
	mesh_instance.material_override = material
	
	var collision = CollisionShape3D.new()
	var shape = BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	
	wall.add_child(mesh_instance)
	wall.add_child(collision)
	wall.position = pos
	add_child(wall)

func create_tree(pos: Vector3):
	var tree = Node3D.new()
	
	# Tronc
	var trunk = MeshInstance3D.new()
	var trunk_mesh = CylinderMesh.new()
	trunk_mesh.height = 8
	trunk_mesh.top_radius = 0.5
	trunk_mesh.bottom_radius = 0.5
	trunk.mesh = trunk_mesh
	
	var trunk_material = StandardMaterial3D.new()
	trunk_material.albedo_color = Color(0.4, 0.2, 0.1)
	trunk.material_override = trunk_material
	trunk.position.y = 4
	
	# Feuillage
	var leaves = MeshInstance3D.new()
	var leaves_mesh = SphereMesh.new()
	leaves_mesh.radius = 4
	leaves_mesh.height = 8
	leaves.mesh = leaves_mesh
	
	var leaves_material = StandardMaterial3D.new()
	leaves_material.albedo_color = Color(0.1, 0.6, 0.1)
	leaves.material_override = leaves_material
	leaves.position.y = 10
	
	tree.add_child(trunk)
	tree.add_child(leaves)
	tree.position = pos
	add_child(tree)

func spawn_soldiers():
	for i in range(total_soldiers):
		var soldier = soldier_scene.instantiate()
		var spawn_pos = Vector3(
			randf_range(-90, 90),
			1,
			randf_range(-90, 90)
		)
		soldier.position = spawn_pos
		soldier.difficulty = difficulty
		soldier.connect("soldier_died", Callable(self, "_on_soldier_died"))
		add_child(soldier)

func _on_soldier_died():
	remaining_soldiers -= 1
	update_hud()
	check_win_condition()

func player_hit():
	if game_over:
		return
	
	player_health -= 1
	update_hud()
	check_lose_condition()

func update_hud():
	hud.update_stats(player_health, remaining_soldiers)

func check_win_condition():
	if remaining_soldiers <= 0 and not game_over:
		game_over = true
		hud.show_victory()

func check_lose_condition():
	if player_health <= 0 and not game_over:
		game_over = true
		hud.show_defeat()
