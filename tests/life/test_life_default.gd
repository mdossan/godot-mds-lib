class_name TestLifeDefault extends TestScene

@onready var mds_life: Life = %Life

func test():
	Assert.equal(mds_life.life, 100, "life should be 100")
	Assert.equal(mds_life.max_life, 100, "max_life should be 100")
	Assert.equal(mds_life.parent, self, "parent should be the current test scene")
	Assert.equal(get_meta(Life.META), mds_life, "test scene should have meta corresponding to mds_life")
