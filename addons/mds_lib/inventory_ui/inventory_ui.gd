class_name InventoryUI extends CanvasLayer

@onready var inventory_slots: Control = %InventorySlots

var inventory_slot_scene: PackedScene = preload("res://addons/mds_lib/inventory_ui/inventory_slot.tscn")

func select_slot(slot_index) -> void:
	var counter: int = 0
	for slot: InventorySlot in inventory_slots.get_children():
		if counter == slot_index:
			slot.display_as_active()
		else:
			slot.display_as_inactive()
		counter += 1

func add_inventory_slot() -> void:
	var inventory_slot: InventorySlot = inventory_slot_scene.instantiate()
	inventory_slots.add_child(inventory_slot)

func load_item_icon_in_slot(slot_index: int, item_icon: Texture2D) -> void:
	var inventory_slot: InventorySlot = inventory_slots.get_children().get(slot_index)
	inventory_slot.set_item_icon(item_icon)

func remove_icon_from_slot(slot_index: int) -> void:
	var inventory_slot: InventorySlot = inventory_slots.get_children().get(slot_index)
	inventory_slot.set_item_icon(null)
