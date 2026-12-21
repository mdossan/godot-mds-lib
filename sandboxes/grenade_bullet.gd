class_name GrenadeBullet extends RigidBody3D

@export var initial_impulse_force: float = 40
@export var initial_impulse_direction: Vector3 = Vector3(0, 0, -1)

func _ready() -> void:
	apply_impulse(initial_impulse_direction * initial_impulse_force)

func _on_body_entered(_body: Node) -> void:
	%MeshInstance3D.visible = false
	%CollisionShape3D.disabled = true
	%ExplosionParticles.emitting = true
	await get_tree().create_timer(1).timeout
	call_deferred("queue_free")
