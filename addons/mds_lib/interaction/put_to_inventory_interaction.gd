class_name PutToInventoryInteraction extends Interaction

@export var item_3d: Item3D

func get_interaction_label() -> String:
	return "Put To Inventory"

func execute_interaction(interactor: Node):
	if not interactor.has_meta(Inventory3D.META):
		push_error("interactor should have a inventory meta")
	if not item_3d.is_pickable:
		return
	item_3d.is_pickable = false
	var inventory: Inventory3D = interactor.get_meta(Inventory3D.META)
	inventory.store_item(item_3d.parent)
