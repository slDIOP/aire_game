extends Area3D

var velocity = Vector3.ZERO
var is_player_bullet = true
var lifetime = 5.0

func _ready():
	add_to_group("player_bullet" if is_player_bullet else "enemy_bullet")
	connect("body_entered", Callable(self, "_on_body_entered"))
	
	# ✨ AGRANDIR UNIQUEMENT LES BALLES DU JOUEUR
	if is_player_bullet:
		scale = Vector3(8.0, 8.0, 8.0)  # 2x plus grosse

func _physics_process(delta):
	position += velocity * delta
	
	lifetime -= delta
	if lifetime <= 0:
		queue_free()

func _on_body_entered(body):
	if is_player_bullet:
		# Balle du joueur touche un soldat
		if body.is_in_group("soldier"):
			body.die()
			queue_free()
	else:
		# Balle ennemie touche le joueur
		if body.is_in_group("player"):
			get_tree().get_first_node_in_group("game_manager").player_hit()
			queue_free()
	
	# Collision avec l'environnement
	if body is StaticBody3D:
		queue_free()
