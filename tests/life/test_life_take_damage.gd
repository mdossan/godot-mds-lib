class_name TestLifeTakeDamage extends TestScene

@onready var mds_life: Life = %Life

var damage_taken_emitted: bool = false

func test():
	Assert.equal(mds_life.life, 100, "life should be 100")
	Assert.equal(mds_life.max_life, 100, "max_life should be 100")
	mds_life.take_damage(20)
	Assert.equal(mds_life.life, 80, "life should be 80")
	Assert.is_true(damage_taken_emitted, "damage_taken signal should be emitted")

func _on_life_damage_taken(amount: float, remaining_life: float) -> void:
	damage_taken_emitted = true
	Assert.equal(amount, 20, "amount should be 20")
	Assert.equal(remaining_life, 80, "remaining_life should be 80")
