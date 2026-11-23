class_name Movement3D extends Node3D

const META: String = "mds_movement_3d"

signal direction_changed(x: float, y: float, z: float)

@export var parent: CharacterBody3D

@export_group("Action Names")
@export var up_action = "up"
@export var down_action = "down"
@export var left_action = "left"
@export var right_action = "right"

@export_group("Movement")
@export var speed: int = 10
@export var disabled: bool = false:
	set(new_disabled):
		disabled = new_disabled
		if (disabled):
			process_mode = Node.PROCESS_MODE_DISABLED
		else:
			process_mode = Node.PROCESS_MODE_INHERIT

var backward_input: float = 0.0
var forward_input: float = 0.0
var right_input: float = 0.0
var left_input: float = 0.0

var previous_velocity: Vector3 = Vector3.ZERO

func _ready() -> void:
	parent.set_meta(META, self)

func _input(event: InputEvent) -> void:
	forward_input = get_data_from_event(event, up_action, forward_input)
	backward_input = get_data_from_event(event, down_action, backward_input)
	right_input = get_data_from_event(event, right_action, right_input)
	left_input = get_data_from_event(event, left_action, left_input)

func _physics_process(delta: float):
	var direction = get_current_direction()
	var target_velocity = direction * speed
	parent.velocity = previous_velocity.lerp(target_velocity, .1)
	previous_velocity = parent.velocity
	parent.move_and_slide()
	direction_changed.emit(
		right_input - left_input,
		0,
		forward_input - backward_input,
	)

func get_current_direction() -> Vector3:
	var forward: Vector3 = -parent.global_basis.z * forward_input
	var backward: Vector3 = parent.global_basis.z * backward_input
	var right: Vector3 = parent.global_basis.x * right_input
	var left: Vector3 = -parent.global_basis.x * left_input
	var final_direction: Vector3 = (forward + backward + right + left).normalized()
	return final_direction

func get_data_from_event(event: InputEvent, action: String, default: float) -> float:
	if event.is_action_pressed(action):
		return 1.0
	elif event.is_action_released(action):
		return 0.0
	return default
