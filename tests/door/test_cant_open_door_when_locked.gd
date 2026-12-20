extends TestScene

@onready var door: Door = %Door

func test() -> void:
	# Pre Assert
	Assert.is_false(door.is_open, "Door should not be open")
	Assert.equal(door.rotation_degrees.y, 0, "rotation_degrees.y should be 0")

	# Act
	TestInput.press("interact")
	await door.locked_signal

	# Assert
	Assert.is_false(door.is_open, "Door should not be open")
	Assert.equal(door.rotation_degrees.y, 0, "rotation_degrees.y should be 0")
