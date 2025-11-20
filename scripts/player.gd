extends CharacterBody3D

const SPEED = 30.0
const ROTATION_SPEED = 2.0
const VERTICAL_SPEED = 20.0  # NOUVEAU: Vitesse verticale
const BULLET_SPEED = 80.0

@onready var camera = $Camera3D
@onready var shoot_timer = $ShootTimer
@onready var shoot_sound = $ShootSound

var bullet_scene = preload("res://scenes/bullet.tscn")
var can_shoot = true

func _ready():
	# Position initiale de l'avion
	position = Vector3(0, 15, 0)
	rotation_degrees.x = -15
	
	# Connecter le signal du timer
	if shoot_timer and not shoot_timer.timeout.is_connected(_on_shoot_timer_timeout):
		shoot_timer.timeout.connect(_on_shoot_timer_timeout)

func _physics_process(delta):
	if get_parent().game_over:
		return
	
	# Réinitialiser la vélocité
	velocity = Vector3.ZERO
	
	# Avancer/Reculer (W/S)
	if Input.is_action_pressed("move_forward"):
		velocity += -transform.basis.z * SPEED
	if Input.is_action_pressed("move_backward"):
		velocity += transform.basis.z * SPEED
	
	# Rotation gauche/droite (A/D)
	if Input.is_action_pressed("move_left"):
		rotate_y(ROTATION_SPEED * delta)
	if Input.is_action_pressed("move_right"):
		rotate_y(-ROTATION_SPEED * delta)
	
		# TEST DE DEBUG
	if Input.is_action_pressed("move_up"):
		print("MOVE_UP DÉTECTÉ - Touche E appuyée")
		position.y += 0.5  # Monte directement
	
	if Input.is_action_pressed("move_down"):
		print("MOVE_DOWN DÉTECTÉ - Touche A appuyée")
		position.y -= 0.5  # Descend directement
	
	# Limiter l'altitude
	position.y = clamp(position.y, 10, 30)
		
		
	
	# Limiter les mouvements dans la zone de jeu
	position.x = clamp(position.x, -95, 95)
	position.z = clamp(position.z, -95, 95)
	position.y = clamp(position.y, 10, 30)
	
	move_and_slide()
	
	# Tir
	if Input.is_action_just_pressed("shoot") and can_shoot:
		shoot()

func shoot():
	can_shoot = false
	shoot_timer.start()
	
	if shoot_sound:
		shoot_sound.play()
	
	var bullet = bullet_scene.instantiate()
	bullet.position = global_position + transform.basis.z * -3.0
	bullet.rotation = global_rotation
	bullet.velocity = -transform.basis.z * BULLET_SPEED
	bullet.is_player_bullet = true
	get_parent().add_child(bullet)
	
	if bullet.has_node("MeshInstance3D"):
		var mesh_instance = bullet.get_node("MeshInstance3D")
		var material = StandardMaterial3D.new()
		material.albedo_color = Color(1.0, 0.1, 0.1)
		material.emission_enabled = true
		material.emission = Color(1.0, 0.1, 0.1)
		material.emission_energy = 4.0
		mesh_instance.material_override = material

func _on_shoot_timer_timeout():
	can_shoot = true
