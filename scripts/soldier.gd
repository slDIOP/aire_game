extends CharacterBody3D

signal soldier_died

@onready var shoot_timer = get_node_or_null("ShootTimer")
@onready var detection_area = get_node_or_null("DetectionArea")
@onready var shoot_sound = get_node_or_null("ShootSound2")  # NOUVEAU: Son de tir

var bullet_scene = preload("res://scenes/bullet.tscn")
var player_ref = null
var difficulty = 1
var can_shoot = true
var is_alive = true

# Variables pour le déplacement aléatoire
var move_direction = Vector3.ZERO
var move_timer = 0.0
var move_change_interval = 2.0  # Changer de direction toutes les 2 secondes
const MOVE_SPEED = 8.0
const MOVE_RADIUS = 40.0  # Distance max depuis le point de spawn
var spawn_position = Vector3.ZERO

func _ready():
	# Sauvegarder la position de spawn
	spawn_position = global_position
	
	# DEBUG: Vérifier le son
	print("Soldier - ShootSound2 existe: ", shoot_sound != null)
	if shoot_sound:
		print("Soldier - ShootSound2 stream: ", shoot_sound.stream)
	
	# Configurer le timer de tir selon la difficulté
	if shoot_timer:
		if difficulty == 2:
			shoot_timer.wait_time = 2.5
		else:
			shoot_timer.wait_time = 4.5
		
		shoot_timer.start()
		
		# Connecter le signal si nécessaire
		if not shoot_timer.timeout.is_connected(_on_shoot_timer_timeout):
			shoot_timer.timeout.connect(_on_shoot_timer_timeout)
	
	# Première direction aléatoire
	change_move_direction()

func _physics_process(delta):
	if not is_alive:
		return
	
	# Trouver le joueur
	if player_ref == null:
		player_ref = get_tree().get_first_node_in_group("player")
	
	if player_ref:
		# Regarder vers le joueur
		look_at(Vector3(player_ref.global_position.x, global_position.y, player_ref.global_position.z), Vector3.UP)
	
	# Déplacement aléatoire
	if move_timer >= 0:  # Vérification de sécurité
		move_timer += delta
		if move_timer >= move_change_interval:
			move_timer = 0.0
			change_move_direction()
	
	# Appliquer le mouvement
	velocity.x = move_direction.x * MOVE_SPEED
	velocity.z = move_direction.z * MOVE_SPEED
	
	# Limiter le déplacement autour du point de spawn
	if spawn_position != null:
		var distance_from_spawn = global_position.distance_to(spawn_position)
		if distance_from_spawn > MOVE_RADIUS:
			# Retourner vers le point de spawn
			var direction_to_spawn = (spawn_position - global_position).normalized()
			velocity.x = direction_to_spawn.x * MOVE_SPEED
			velocity.z = direction_to_spawn.z * MOVE_SPEED
	
	move_and_slide()

func change_move_direction():
	# Choisir une direction aléatoire
	var angle = randf() * TAU  # Angle aléatoire entre 0 et 2π
	move_direction = Vector3(cos(angle), 0, sin(angle)).normalized()
	
	# Parfois rester immobile (20% de chance)
	if randf() < 0.2:
		move_direction = Vector3.ZERO

func shoot():
	if not is_alive or player_ref == null:
		return
	
	# NOUVEAU: Jouer le son de tir OU créer un bip temporaire
	if shoot_sound and shoot_sound.stream:
		print("Soldier tire - son joué")
		shoot_sound.play()
	else:
		# TEMPORAIRE: Créer un son "bip" si pas de fichier audio
		print("Soldier tire - bip temporaire")
		var temp_sound = AudioStreamPlayer.new()
		add_child(temp_sound)
		
		var tone = AudioStreamGenerator.new()
		tone.mix_rate = 18000.0  # Tonalité différente des joueurs
		temp_sound.stream = tone
		temp_sound.volume_db = -12
		temp_sound.play()
		
		# Arrêter après 0.08 secondes (son plus grave/long que le joueur)
		await get_tree().create_timer(0.08).timeout
		temp_sound.stop()
		temp_sound.queue_free()
	
	var bullet = bullet_scene.instantiate()
	bullet.position = global_position + Vector3(0, 1.5, 0)
	
	# Direction vers le joueur
	var direction = (player_ref.global_position - global_position).normalized()
	# Vitesse réduite de 40.0 à 25.0
	bullet.velocity = direction * 25.0
	bullet.is_player_bullet = false
	
	get_parent().add_child(bullet)

func _on_shoot_timer_timeout():
	if is_alive and can_shoot:
		shoot()

func die():
	if is_alive:
		is_alive = false
		emit_signal("soldier_died")
		queue_free()

func _on_detection_area_body_entered(body):
	if body.is_in_group("player_bullet"):
		die()
