class_name Item3D extends Node3D

signal item_used()

const META = "mds_item_3d"

@export var parent: Node3D
@export var is_usable: bool = false

func _input(event: InputEvent) -> void:
	if not is_usable:
		return

	if event.is_action_pressed("use"):
		item_used.emit()

func _ready() -> void:
	parent.set_meta(META, self)
