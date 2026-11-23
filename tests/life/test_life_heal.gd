class_name TestLifeHeal extends TestScene

@onready var mds_life: Life = %Life

var heal_received_emitted: bool = false

func test():
	Assert.equal(mds_life.life, 80, "life should be 80")
	Assert.equal(mds_life.max_life, 100, "max_life should be 100")
	mds_life.heal(10)
	Assert.equal(mds_life.life, 90, "life should be 90")
	Assert.is_true(heal_received_emitted, "heal_received_emitted should be true")

func _on_life_heal_received(amount: float, remaining_life: float) -> void:
	heal_received_emitted = true
	Assert.equal(amount, 10, "amount should be 10")
	Assert.equal(remaining_life, 90, "remaining_life should be 90")
