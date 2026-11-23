class_name DespawnAfterTimer extends Node

signal despawned

@export var target: Node
@export var despawn_delay: float = 1.0

@onready var timer: Timer = %Timer

func _ready() -> void:
	timer.wait_time = despawn_delay
	timer.start()

func _on_timer_timeout() -> void:
	if target:
		target.call_deferred("queue_free")
		despawned.emit()
