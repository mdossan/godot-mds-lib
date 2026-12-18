class_name CameraControl3D extends Node3D

@export var horizontal_rotation_target: Node3D
@export var vertical_rotation_target: Node3D
@export var camera_sensitivity: float = 0.5
@export var max_vertical_rotation: float = 60
@export var min_vertical_rotation: float = -60

var current_rot = Vector2.ZERO

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		current_rot.x = current_rot.x - event.relative.x
		current_rot.y = current_rot.y - event.relative.y

func _process(delta: float) -> void:
	apply_camera_rotation()

func apply_camera_rotation() -> void:
	apply_horizontal_rotation()
	apply_vertical_rotation()

func apply_vertical_rotation() -> void:
	var unclamped_rotation = vertical_rotation_target.rotation_degrees.x + current_rot.y * camera_sensitivity
	var final_rotation = clamp(unclamped_rotation, min_vertical_rotation, max_vertical_rotation)
	vertical_rotation_target.rotation_degrees.x = final_rotation
	current_rot.y = 0

func apply_horizontal_rotation() -> void:
	horizontal_rotation_target.rotation_degrees.y += current_rot.x * camera_sensitivity
	current_rot.x = 0
