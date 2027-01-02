extends Area2D
const SPEED = 200.0
@onready var timer = $Timer
var tween: Tween
var direction = Vector2.ZERO
var target: Player
var timerDone: bool = false

func _ready() -> void:
	tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)


func _process(delta: float) -> void:
	if timer.is_stopped() == false:
		if is_instance_valid(target):
			direction = global_position.direction_to(target.global_position)
	position += direction * SPEED * delta
	if position.y > 1000:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is Player and body.shieldOn == false:
		body.currentHealth -= 10
		body.hurt()
		queue_free()


func destruct():
	if tween:
		tween.kill()

	$CollisionShape2D.set_deferred("disabled", true)
	tween = create_tween()
	tween.tween_property(self, "scale", Vector2(4.1, 4.1), 0.5).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), 0.2).set_ease(Tween.EASE_OUT)
	tween.tween_callback(queue_free)
