extends Area2D
const SPEED = 200.0
@onready var timer = $Timer
var direction = Vector2.ZERO
var target: Player
var timerDone: bool = false

func _process(delta: float) -> void:
	if timer.is_stopped() == false:
		if is_instance_valid(target):
			direction = global_position.direction_to(target.global_position)
	position += direction * SPEED * delta

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.currentHealth -= 5
		body.hurt()
	queue_free()
