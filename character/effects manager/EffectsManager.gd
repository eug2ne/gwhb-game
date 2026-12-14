extends Node
class_name EffectsManager

@export var parent: Character
var timer: float = 0.0
var interval: float = 1.0


func _add_effect(effect: Effect) -> void:
	# add effect as child
	add_child(effect)
	effect.timer.start(10)

func _process(delta: float) -> void:
	if get_child_count() >= 0:
		timer += delta
		if timer >= interval:
			for effect in get_children():
				timer = 0.0
				effect._apply_effect(parent)
