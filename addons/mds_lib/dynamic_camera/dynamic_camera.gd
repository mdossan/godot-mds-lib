class_name DymamicCamera extends Node3D

@export var smooth: float = 10
@export var camera_position_target: Marker3D

func _process(delta: float) -> void:
	var t = 1 - exp(-smooth * delta)
	global_transform = global_transform.interpolate_with(camera_position_target.global_transform, t)
