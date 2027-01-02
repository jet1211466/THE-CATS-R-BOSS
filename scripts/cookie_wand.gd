extends Area2D

func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position:y", position.y - 100, 0.5)
	tween.parallel().tween_property(self, "modulate:a", 1.0, 0.3)
	await get_tree().create_timer(0.5).timeout

	tween = create_tween()
	tween.tween_property(self, "position:y", position.y + 150, 0.3)
	await get_tree().create_timer(5.0).timeout

	tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
