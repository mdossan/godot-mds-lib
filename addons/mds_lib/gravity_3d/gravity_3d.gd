class_name Gravity3D extends Node3D

@export var character_body_3d: CharacterBody3D
@export var gravity_force: float = 9.8
@export var gravity_direction: Vector3 = Vector3.DOWN

func _physics_process(delta: float) -> void:
	if character_body_3d.is_on_floor():
		return
	character_body_3d.velocity = gravity_direction * gravity_force
	character_body_3d.move_and_slide()
