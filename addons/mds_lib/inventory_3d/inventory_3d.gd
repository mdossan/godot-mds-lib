class_name Inventory3D extends Node3D

const META: String = "mds_inventory_3d"

signal new_stored_item(item: Node3D)

@export var parent: Node3D
@export var max_active_items: int = 1
@export var max_stored_items: int = 3

@onready var active_items: Node3D = %ActiveItems
@onready var stored_items: Node3D = %StoredItems

func _ready() -> void:
	parent.set_meta(META, self)

func store_item(item_owner: Node3D) -> void:
	if not item_owner.has_meta(Item3D.META):
		push_error("item should have item metadata")
		return
	if stored_items.get_child_count() >= max_stored_items:
		push_warning("inventory is full")
		return
	item_owner.reparent(stored_items, false)
	item_owner.position = Vector3.ZERO
	var item: Item3D = item_owner.get_meta(Item3D.META)
	item.is_usable = true

func _on_stored_items_child_entered_tree(node: Node) -> void:
	new_stored_item.emit(node)
