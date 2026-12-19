extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D
@onready var cube: Node3D = %Cube

func test() -> void:
	TestInput.press("interact")
	await inventory_3d.new_active_item
	Assert.equal(inventory_3d.inventory_slots.get(0), cube, "slot 0 contain the cube item")
	var item: Item3D = Item3D.from(cube)
	Assert.is_false(item.is_pickable, "item should not be pickable in inventory")
	var inventory_ui_slots = get_tree().get_nodes_in_group("inventory_slot")
	var inventory_ui_slot_1: InventorySlot = inventory_ui_slots.get(0)
	Assert.equal(inventory_ui_slot_1.item_icon.texture, item.item_icon_texture, "item icon should be in ui slot")
