class_name DymamicCamera extends Node3D

@export var smooth: float = 1
@export var camera_position_target: Marker3D
@export var look_at_target: Node3D

func _process(delta: float) -> void:
	global_position = dynamic(
		global_position,
		camera_position_target.global_position,
		delta
	)
	look_at(look_at_target.global_position)

func dynamic(current_pos: Vector3, target_pos: Vector3, delta: float) -> Vector3:
	var t = 1 - exp(-smooth * delta)
	return current_pos.lerp(target_pos, t)
