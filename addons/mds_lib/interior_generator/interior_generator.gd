class_name InteriorGenerator extends Node3D

@export var initial_module: InteriorModule

var interior_module_deadlock_scene: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_deadlock.tscn")
var interior_module_three: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_three.tscn")
var interior_module_four: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_four.tscn")

var module_scenes: Array[PackedScene] = [
	interior_module_deadlock_scene,
	interior_module_three,
	interior_module_four
]

func _ready() -> void:
	explore_connectors_and_spawn_module(initial_module, 1, 60)

func explore_connectors_and_spawn_module(module: InteriorModule, depth: int, max_depth: int) -> void:
	if depth == max_depth:
		return
	
	var connectors := module.get_connectors()
	for connector_target in connectors:
		var random_indexes: Array[int] = get_module_indexes_in_random_order()
		for index in random_indexes:
			var random_module_scene: PackedScene = module_scenes[index]
			
			var results = await spawn_module_and_check_placement(
				connector_target,
				random_module_scene,
				self
			)
			var is_valid = results[0]
			var new_module = results[1]
			if is_valid:
				await explore_connectors_and_spawn_module(new_module, depth + 1, max_depth)
				break
			else:
				new_module.call_deferred("queue_free")
				await new_module.tree_exited 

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
