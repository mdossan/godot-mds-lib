class_name InventorySlot extends Control

@export var is_active: bool = false

@onready var item_icon: TextureRect = %ItemIcon

func set_item_icon(texture_2d: Texture2D) -> void:
	item_icon.texture = texture_2d

func display_as_active() -> void:
	is_active = true
	modulate = Color(1, 1, 1, 1)

func display_as_inactive() -> void:
	is_active = false
	modulate = Color(1, 1, 1, .333)
