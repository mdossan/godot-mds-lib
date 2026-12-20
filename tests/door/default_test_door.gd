extends TestScene

@onready var door: Door = %Door

func test() -> void:
	Assert.instance_valid(door, "Door instance should be valid")
	Assert.is_false(door.is_open, "Door should be closed by default")
