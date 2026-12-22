extends Node3D

var effect: AudioEffectCapture
var recording

# Voice
#func _ready():
	## We get the index of the "Record" bus.
	#var idx = AudioServer.get_bus_index("Capture")
	## And use it to retrieve its first effect, which has been defined
	## as an "AudioEffectRecord" resource.
	#effect = AudioServer.get_bus_effect(idx, 0)
#
#func _process(delta: float) -> void:
	#var frames = effect.get_frames_available()
	## print(effect.get_buffer(frames))
