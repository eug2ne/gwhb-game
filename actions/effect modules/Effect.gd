extends Node2D
class_name Effect

var parent: Action
@onready var timer: Timer = $Timer


func _apply_effect(target: Character) -> void:
	print("apply effect to target: ", Character)

func _on_timer_timeout() -> void:
	# destroy self
	queue_free()
