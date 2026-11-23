class_name TestJump extends TestScene

@onready var character_body_3d: CharacterBody3D = %CharacterBody3D

func test():
	TestInput.press("jump")
	await wait_physics_frames(10)
	Assert.greater_than(character_body_3d.position.y, 1, "Jump was done")
