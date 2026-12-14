extends Node


func randomize_pitch(audio: AudioStreamPlayer) -> void:
	audio.pitch_scale = randf_range(1.0, 1.2)

func _play_audio(audio: AudioStreamPlayer, audio_name: String) -> void:
	audio.pitch_scale = randf_range(1.0, 1.2)
	# TODO: play inputted sfx
