class_name TestSingleCustomInteraction extends TestScene

@onready var interaction_custom: InteractionCustom = %MdsInteractionCustom

func test():
	TestInput.press("interact")
	await interaction_custom.interacting
	Assert.is_true(true, "Interaction was recorded")
