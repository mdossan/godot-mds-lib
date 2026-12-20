class_name Inventory3D extends Node3D

const META: String = "inventory_3d"

signal new_stored_item(item_owner: Node3D)
signal new_active_item(item_owner: Node3D)
signal new_item_selected(item_owner: Node3D)

@export var parent: Node3D
@export var max_stored_items: int = 3
@export var inventory_slots: Array[Node3D] = []
@export var selected_item_slot: int = 0

@onready var active_items: Node3D = %ActiveItems
@onready var stored_items: Node3D = %StoredItems
@onready var inventory_ui: InventoryUI = %InventoryUI

var world_items: Node3D = null

func _ready() -> void:
	parent.set_meta(META, self)
	for i in range(max_stored_items):
		inventory_slots.push_back(null)
		inventory_ui.add_inventory_slot()
	inventory_ui.select_slot(selected_item_slot)
	
	for child in active_items.get_children():
		assign_item_to_empty_slot(child)
		tweak_item_data_after_storage(child)
		disable_pickable_state(child)
	
	for child in stored_items.get_children():
		assign_item_to_empty_slot(child)
		disable_pickable_state(child)
	var nodes = get_tree().get_nodes_in_group("world_items")
	if nodes.is_empty():
		push_error("No world_items detected, drop may not function")
		return
	world_items = nodes[0]

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next_item"):
		select_next_item()
	if event.is_action_pressed("drop"):
		drop()

func store_item(item_owner: Node3D) -> void:
	if not Item3D.check(item_owner):
		push_error("item should have item metadata")
		return

	var item_is_stored = assign_item_to_empty_slot(item_owner)
	if not item_is_stored:
		push_warning("inventory is full")
		return

	tweak_item_data_after_storage(item_owner)
	put_item_in_tree(item_owner)

func assign_item_to_empty_slot(item_owner: Node3D) -> bool:
	if inventory_slots[selected_item_slot] == null:
		inventory_slots[selected_item_slot] = item_owner
		inventory_ui.load_item_icon_in_slot(selected_item_slot, Item3D.from(item_owner).item_icon_texture)
		return true
	
	for index in inventory_slots.size():
		if inventory_slots[index] == null:
			inventory_slots[index] = item_owner
			inventory_ui.load_item_icon_in_slot(index, Item3D.from(item_owner).item_icon_texture)
			return true
	return false

func put_item_in_tree(item_owner: Node3D) -> void:
	if active_items.get_child_count() == 0:
		item_owner.reparent(active_items, false)
	else:
		item_owner.reparent(stored_items, false)

func tweak_item_data_after_storage(item_owner: Node3D) -> void:
	item_owner.position = Vector3.ZERO
	item_owner.rotation = Vector3.ZERO
	var item: Item3D = Item3D.from(item_owner)
	item.is_usable = true

func select_next_item() -> void:
	increment_selected_item_slot()
	move_active_items_to_stored()
	move_select_item_index_to_active()
	inventory_ui.select_slot(selected_item_slot)

func drop() -> void:
	if not is_instance_valid(world_items):
		push_error("can't drop -> no world_items node")
		return
	var current_item_owner = inventory_slots[selected_item_slot]
	if not is_instance_valid(current_item_owner):
		return
	inventory_slots[selected_item_slot] = null
	inventory_ui.remove_icon_from_slot(selected_item_slot)
	current_item_owner.reparent(world_items)
	enable_pickable_state(current_item_owner)
	disable_usable(current_item_owner)

func increment_selected_item_slot() -> void:
	selected_item_slot = (selected_item_slot + 1) % max_stored_items

func move_active_items_to_stored() -> void:
	for active_node in active_items.get_children():
		Item3D.from(active_node).is_usable = false
		active_node.reparent(stored_items)

func move_select_item_index_to_active() -> void:
	var item_owner: Node3D = inventory_slots.get(selected_item_slot)
	if not is_instance_valid(item_owner):
		return
	item_owner.reparent(active_items)
	Item3D.from(item_owner).is_usable = true
	new_item_selected.emit(item_owner)

func disable_pickable_state(node: Node3D) -> void:
	Item3D.from(node).is_pickable = false

func disable_usable(node: Node3D) -> void:
	Item3D.from(node).is_usable = false

func enable_pickable_state(node: Node3D) -> void:
	Item3D.from(node).is_pickable = true

func _on_stored_items_child_entered_tree(node: Node) -> void:
	new_stored_item.emit(node)

func _on_active_items_child_entered_tree(node: Node) -> void:
	new_active_item.emit(node)
