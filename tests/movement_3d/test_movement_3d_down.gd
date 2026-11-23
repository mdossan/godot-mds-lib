class_name TestMovement3DDown extends TestScene

@onready var character_body_3d: CharacterBody3D = %CharacterBody3D

func test():
	TestInput.press("down")
	await wait_physics_frames(10)
	Assert.greater_than(character_body_3d.position.z, 0, "position.z should be > 0")
