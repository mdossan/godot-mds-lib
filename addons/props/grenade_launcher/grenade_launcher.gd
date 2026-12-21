class_name GrenadeLauncher extends Node3D

var grenade_bullet_scene: PackedScene = preload("res://addons/props/grenade_launcher/grenade_bullet.tscn")

func _on_item_used() -> void:
	var grenade_bullet: GrenadeBullet = grenade_bullet_scene.instantiate()
	var camera: Camera3D = get_viewport().get_camera_3d()
	var target: Vector3 = (%Bullets.global_position - camera.global_basis.z.normalized()) - %Bullets.global_position
	grenade_bullet.look_at(target)
	grenade_bullet.initial_impulse_direction = target.normalized()
	%Bullets.add_child(grenade_bullet)
	grenade_bullet.global_position = %Bullets.global_position
