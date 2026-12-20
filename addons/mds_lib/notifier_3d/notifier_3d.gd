class_name Notifier3D extends Area3D

@export var notice: String = "undefined"

var current_notifier_detector_3d: NotifierDetector3D

func set_notice(new_notice: String):
	notice = new_notice
	if is_instance_valid(current_notifier_detector_3d):
		current_notifier_detector_3d.update()

func _on_area_entered(area: Area3D) -> void:
	if not area is NotifierDetector3D:
		push_error("area should be a NotifierDetector3D")
		return
	current_notifier_detector_3d = area

func _on_area_exited(area: Area3D) -> void:
	if area == current_notifier_detector_3d:
		current_notifier_detector_3d = null
