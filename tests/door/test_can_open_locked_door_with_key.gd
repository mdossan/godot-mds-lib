extends TestScene

@onready var door: Door = %Door

func test() -> void:
	await wait_physics_frame()

	# Pre Assert
	Assert.is_false(door.is_open, "Door should not be open")
	Assert.is_true(door.is_locked, "Door should be locked")

	# Act: Unlock Door
	TestInput.press("use")

	# Assert
	Assert.is_false(door.is_locked, "Door should be unlocked")

	# Act: Open Door
	TestInput.press("interact")
	await door.openned

	# Assert
	Assert.is_true(door.is_open, "Door should be open")
