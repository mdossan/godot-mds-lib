extends TestScene

@onready var world_items: Node3D = %WorldItems
@onready var inventory_3d: Inventory3D = %Inventory3D
@onready var torch: Node3D = %TorchLight3D

func test() -> void:
	Assert.is_false(Item3D.from(torch).is_pickable, "torch should not be pickable")
	Assert.is_true(Item3D.from(torch).is_usable, "torch should be usable")
	Assert.equal(world_items.get_child_count(), 0, "world items should have no child")
	TestInput.press("drop")
	Assert.is_null(inventory_3d.inventory_slots[0], "slot 0 should be null")
	Assert.equal(world_items.get_child_count(), 1, "world items should have one child")
	Assert.is_true(Item3D.from(torch).is_pickable, "torch should be pickable")
	Assert.is_false(Item3D.from(torch).is_usable, "torch should not be usable")
