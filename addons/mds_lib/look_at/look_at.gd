class_name LookAt extends Node3D

@export var source: Node3D
@export var target: Node3D

func _process(delta: float) -> void:
	source.look_at_from_position(source.global_position, target.global_position)
