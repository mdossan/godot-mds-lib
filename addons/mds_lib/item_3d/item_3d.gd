class_name Item3D extends Node3D

const META = "item_3d"

static func from(node: Node3D) -> Item3D:
	if not node.has_meta(META):
		push_error("Node %s does not have a meta %s" % [node, META])
	return node.get_meta(META)

static func check(node: Node3D) -> bool:
	return node.has_meta(META)

signal item_used()

@export var parent: Node3D
@export var is_pickable: bool = true
@export var is_usable: bool = false
@export var item_icon_texture: Texture2D = preload("res://addons/mds_lib/item_3d/missing-item-icon.png")

func _input(event: InputEvent) -> void:
	if not is_usable:
		return

	if event.is_action_pressed("use"):
		item_used.emit()

func _ready() -> void:
	parent.set_meta(META, self)

func _on_interaction(actor: Node) -> void:
	if not actor.has_meta(Inventory3D.META):
		push_error("interactor should have a inventory meta")
	if not is_pickable:
		return
	is_pickable = false
	var inventory: Inventory3D = actor.get_meta(Inventory3D.META)
	inventory.store_item(parent)
