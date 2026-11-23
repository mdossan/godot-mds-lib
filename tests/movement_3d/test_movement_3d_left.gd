class_name TestMovement3DLeft extends TestScene

@onready var character_body_3d: CharacterBody3D = %CharacterBody3D

func test():
	TestInput.press("left")
	await wait_physics_frames(10)
	Assert.less_than(character_body_3d.position.x, 0, "position.x should be < 0")
