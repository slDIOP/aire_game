extends Node3D

@export var soldier_model: PackedScene  # Référence à votre scene.gltf
var model_instance: Node3D

func _ready():
	if soldier_model:
		model_instance = soldier_model.instantiate()
		add_child(model_instance)
