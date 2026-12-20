class_name NotifierDetector3D extends Area3D

@onready var notice: Label = %Notice

var current_notifier: Notifier3D

func _on_area_entered(area: Area3D) -> void:
	if not area is Notifier3D:
		push_error("area should be a Notifier3D")
		return
	current_notifier = area
	notice.text = current_notifier.notice

func _on_area_exited(area: Area3D) -> void:
	if area != current_notifier:
		return
	current_notifier = null
	notice.text = ""

func update() -> void:
	if is_instance_valid(current_notifier):
		notice.text = current_notifier.notice
