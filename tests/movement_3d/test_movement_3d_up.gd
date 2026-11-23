class_name TestMovement3DUp extends TestScene

@onready var character_body_3d: CharacterBody3D = %CharacterBody3D

func test():
	TestInput.press("up")
	await wait_physics_frames(10)
	Assert.less_than(character_body_3d.position.z, 0, "position.z should be < 0")
