class_name StaminaUseInteraction extends Interaction
@export var amount: float = 10.0
@export var interaction_label: String = "Use Stamina"

func get_interaction_label() -> String:
	return interaction_label

func execute_interaction(actor: Node):
	if !actor.has_meta("mds_stamina_logic"):
		push_error("Actor %s does not have a StaminaLogic reference" % actor)
		return;
	
	var stamina_node: Stamina = actor.get_meta(Stamina.META)
	stamina_node.consume_stamina(amount)
