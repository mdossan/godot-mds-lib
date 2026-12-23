class_name InteriorGenerator extends Node3D

@export var initial_module: InteriorModule

var interior_module_deadlock_scene: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_deadlock.tscn")
var interior_module_three: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_three.tscn")
var interior_module_four: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_four.tscn")
var interior_module_stairs: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_stairs.tscn")

var module_scenes: Array[PackedScene] = [
	interior_module_deadlock_scene,
	interior_module_three,
	interior_module_four,
	interior_module_stairs
]

func _ready() -> void:
	spawn_random_module_for_each_connector(initial_module, 1, 8)

func spawn_random_module_for_each_connector(module: InteriorModule, depth: int, max_depth: int) -> void:
	if depth == max_depth:
		return
	
	var connectors := module.get_connectors()
	for connector in connectors:
		var spawn_result = await spawn_random_module_at_connector(connector)
		var is_valid = spawn_result[0]
		var new_module = spawn_result[1]
		if is_valid:
			await spawn_random_module_for_each_connector(new_module, depth + 1, max_depth)

func spawn_random_module_at_connector(connector: ConnectorTarget) -> Array:
	var random_indexes: Array[int] = get_module_indexes_in_random_order()
	for index in random_indexes:
		var random_module_scene: PackedScene = module_scenes[index]
		var results = await spawn_module_and_check_placement(
			connector,
			random_module_scene,
			self
		)
		var is_valid = results[0]
		var new_module = results[1]
		if is_valid:
			return results
		new_module.call_deferred("queue_free")
		await new_module.tree_exited 
	return [false, null]

static func spawn_module_and_check_placement(connector: ConnectorTarget, module_scene: PackedScene, node_destination: Node3D) -> Array:
	var module: InteriorModule = module_scene.instantiate()
	module.position = connector.global_position
	module.rotation = connector.global_rotation
	node_destination.add_child(module)
	var is_valid: bool = await module.placement_checked
	return [is_valid, module]

func get_module_indexes_in_random_order() -> Array[int]:
	var indexes: Array[int] = []
	indexes.assign(range(module_scenes.size()))
	indexes.shuffle()
	return indexes
