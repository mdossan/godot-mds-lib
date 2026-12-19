extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D
@onready var key: Node3D = %Key
@onready var torch: Node3D = %TorchLight3d

func test() -> void:
	Assert.is_true(torch.get_meta(Item3D.META).is_usable, "torch should be usable")
	Assert.is_false(key.get_meta(Item3D.META).is_usable, "key should not be usable")
	Assert.instance_valid(inventory_3d.inventory_slots.get(0), "slot 0 should be a valid instance")
	Assert.instance_valid(inventory_3d.inventory_slots.get(1), "slot 1 should be a valid instance")
	Assert.is_null(inventory_3d.inventory_slots.get(2), "slot 2 is null")
	TestInput.press("next_item")
	Assert.equal(inventory_3d.active_items.get_child(0), %Key, "key should be the active item")
	Assert.is_false(torch.get_meta(Item3D.META).is_usable, "torch should not be usable")
	Assert.is_true(key.get_meta(Item3D.META).is_usable, "key should be usable")
