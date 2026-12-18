extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D

func test() -> void:
	Assert.equal(inventory_3d.active_items.get_child_count(), 0, "active_items should be empty")
	Assert.equal(inventory_3d.stored_items.get_child_count(), 0, "stored_iems should be empty")
	Assert.equal(inventory_3d.max_active_items, 1, "max_active_item is 1 by default")
	Assert.equal(inventory_3d.max_stored_items, 3, "max_stored_items is 3 by default")
