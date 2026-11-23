class_name MouseCapture extends Node

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("focus"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	if event.is_action_pressed("defocus"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
