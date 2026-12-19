extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D

func test() -> void:
	Assert.equal(inventory_3d.active_items.get_child_count(), 0, "active_items should be empty")
	Assert.equal(inventory_3d.stored_items.get_child_count(), 0, "stored_iems should be empty")
	Assert.is_null(inventory_3d.inventory_slots.get(0), "slot 0 is null")
	Assert.is_null(inventory_3d.inventory_slots.get(1), "slot 1 is null")
	Assert.is_null(inventory_3d.inventory_slots.get(2), "slot 2 is null")
	Assert.equal(inventory_3d.max_stored_items, 3, "max_stored_items is 3 by default")
	var inventory_ui_slots = get_tree().get_nodes_in_group("inventory_slot")
	Assert.equal(inventory_ui_slots.size(), 3, "should have 3 ui slot")
