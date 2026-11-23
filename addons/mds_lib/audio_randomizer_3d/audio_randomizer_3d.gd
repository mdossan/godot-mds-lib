class_name AudioRandomizer3D extends AudioStreamPlayer3D

@export var pitch_randomness: float = .1 

func play(from_position: float = 0.0):
	var lower_bound = 1 - pitch_randomness
	var upper_bound = 1 + pitch_randomness
	pitch_scale = randf_range(lower_bound, upper_bound)
	super(from_position)
