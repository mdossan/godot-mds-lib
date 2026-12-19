extends TestScene

@onready var inventory_3d: Inventory3D = %Inventory3D
@onready var cube: Node3D = %Cube

func test() -> void:
	Assert.equal(inventory_3d.selected_item_slot, 1, "selected_item_slot should be 1")
	var inventory_ui_slots = get_tree().get_nodes_in_group("inventory_slot")
	var inventory_ui_slot_2: InventorySlot = inventory_ui_slots.get(1)
	Assert.is_true(inventory_ui_slot_2.is_active, "ui slot 2 should be active")
	TestInput.press("interact")
	await inventory_3d.new_active_item
	Assert.equal(inventory_3d.inventory_slots.get(1), cube, "slot 1 should contain the cube item")
