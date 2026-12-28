class_name Door extends Node3D

signal openned
signal locked_signal
signal unlocked_signal

@export var is_open: bool = false: set = set_is_open
@export var is_locked: bool = false

@onready var notifier_3d: Notifier3D = %Notifier3D
@onready var door_mesh: MeshInstance3D = %DoorMesh

var notices: Dictionary[String, String] = {
	"OPENABLE": "Press E to open",
	"CLOSABLE": "Press E to close",
	"LOCKED": "Locked",
}

func _ready() -> void:
	compute_notice()

func set_is_open(new_is_open: bool) -> void:
	if new_is_open and is_locked:
		locked_signal.emit()
		return
	
	is_open = new_is_open
	if is_open:
		open()
	else:
		close()
	compute_notice()

func open() -> void:
	door_mesh.rotation_degrees.y = 90
	openned.emit()

func close() -> void:
	door_mesh.rotation_degrees.y = 0

func _on_interaction(_actor: Node) -> void:
	set_is_open(!is_open)

func unlock() -> void:
	is_locked = false
	unlocked_signal.emit()
	compute_notice()

func compute_notice() -> void:
	if is_locked:
		notifier_3d.set_notice(notices["LOCKED"])
		return
	if is_open:
		notifier_3d.set_notice(notices["CLOSABLE"])
		return
	notifier_3d.set_notice(notices["OPENABLE"])
