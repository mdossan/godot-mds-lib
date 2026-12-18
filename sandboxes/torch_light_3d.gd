class_name TorchLight3D extends Node3D

@onready var spot_light_3d: SpotLight3D = %SpotLight3D

func _on_item_3d_item_used() -> void:
	spot_light_3d.visible = !spot_light_3d.visible
