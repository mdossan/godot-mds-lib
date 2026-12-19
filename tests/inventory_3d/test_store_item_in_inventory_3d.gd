extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D
@onready var cube: Node3D = %Cube

func test() -> void:
	TestInput.press("interact")
	await inventory_3d.new_active_item
	Assert.equal(inventory_3d.inventory_slots.get(0), cube, "slot 0 contain the cube item")
	var item: Item3D = cube.get_meta(Item3D.META)
	Assert.is_false(item.is_pickable, "item should not be pickable in inventory")
