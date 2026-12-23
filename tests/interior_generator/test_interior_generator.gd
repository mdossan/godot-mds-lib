extends TestScene

@onready var modules: Node3D = %Modules
@onready var interior_module_four: InteriorModuleFour = %InteriorModuleFour

var deadlock_module: PackedScene = preload("res://addons/mds_lib/interior_generator/modules/interior_module_deadlock.tscn")

func test() -> void:
	Assert.instance_valid(interior_module_four, "instance should be valid")
	var connectors = interior_module_four.get_connectors()
	var results0 = await InteriorGenerator.spawn_module_and_check_placement(
		connectors.get(0),
		deadlock_module,
		modules
	)
	Assert.is_true(results0[0], "deadlock module should fit in connector 1")

	var results1 = await InteriorGenerator.spawn_module_and_check_placement(
		connectors.get(1),
		deadlock_module,
		modules
	)
	Assert.is_true(results1[0], "deadlock module should fit in connector 2")

	var results2 = await InteriorGenerator.spawn_module_and_check_placement(
		connectors.get(2),
		deadlock_module,
		modules
	)
	Assert.is_true(results2[0], "deadlock module should fit in connector 3")
