extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D

func test() -> void:
	Assert.equal(inventory_3d.stored_items.get_child_count(), 0, "stored_items should be empty")
	TestInput.press("interact")
	await inventory_3d.new_stored_item
	Assert.equal(inventory_3d.stored_items.get_child_count(), 1, "stored_items should contain an item")
