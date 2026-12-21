class_name TorchLight3D extends Node3D

@onready var spot_light_3d: SpotLight3D = %SpotLight3D
@onready var stamina: Stamina = %Stamina

var is_active: bool = true

func _process(_delta: float) -> void:
	spot_light_3d.visible = is_active and stamina.has_stamina()

func _on_item_3d_item_used() -> void:
	is_active = !is_active

func _on_stamina_timer() -> void:
	if spot_light_3d.visible:
		stamina.consume_stamina(1)
