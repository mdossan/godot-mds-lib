class_name InteriorGenerator extends Node3D

@export var initial_module: InteriorModule

var interior_module_deadlock_scene: PackedScene = preload("res://sandboxes/interior_module_deadlock.tscn")
var interior_module_three: PackedScene = preload("res://sandboxes/interior_module_three.tscn")
var interior_module_four: PackedScene = preload("res://sandboxes/interior_module_four.tscn")

var module_scenes: Array[PackedScene] = [
	interior_module_deadlock_scene,
	interior_module_three,
	interior_module_four
]

func _ready() -> void:
	explore_connectors_and_spawn_module(initial_module, 1, 10)

func explore_connectors_and_spawn_module(module: InteriorModule, depth: int, max_depth: int) -> void:
	if depth == max_depth:
		return
	
	var connectors := module.get_connectors()
	for connector_target in connectors:
		var random_indexes: Array[int] = get_module_indexes_in_random_order()
		for index in random_indexes:
			var random_module_scene: PackedScene = module_scenes[index]
			var child_module: InteriorModule = random_module_scene.instantiate()
			add_child(child_module)
			child_module.global_position = connector_target.global_position
			child_module.global_rotation = connector_target.global_rotation
			var is_valid = await child_module.placement_checked
			if is_valid:
				await explore_connectors_and_spawn_module(child_module, depth + 1, max_depth)
				break
			else:
				child_module.call_deferred("queue_free")
				await child_module.tree_exited 

func get_module_indexes_in_random_order() -> Array[int]:
	var indexes: Array[int] = []
	indexes.assign(range(module_scenes.size()))
	indexes.shuffle()
	return indexes
