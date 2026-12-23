class_name InteriorModule extends Node3D

signal placement_checked(is_placement_valid: bool)

@onready var module_area: Area3D = %ModuleArea

var should_compute_placement: bool = true

func get_connectors() -> Array[ConnectorTarget]:
	return []

func _physics_process(_delta: float) -> void:
	if not should_compute_placement:
		return
	should_compute_placement = false
	var overlapping_areas := module_area.get_overlapping_areas()
	if not overlapping_areas.is_empty():
		var are = overlapping_areas.get(0)
		var o = are.owner
		print(o)
	placement_checked.emit(overlapping_areas.is_empty())
