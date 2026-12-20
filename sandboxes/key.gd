class_name Key extends Node3D

@export var target_door: Door

func _on_item_used() -> void:
	if not is_instance_valid(target_door):
		push_error("no target door")
		return
	target_door.unlock()

func _on_area_3d_body_entered(body: Node3D) -> void:
	target_door = body.owner

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body == target_door:
		target_door = null
