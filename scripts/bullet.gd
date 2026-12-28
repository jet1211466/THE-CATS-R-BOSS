extends Area2D
const SPEED = 900.0
var bosses = [bossGrumbleton, bossLemon, bossCupcake]
@onready var b = [$bulletSprite, $bulletSprite2, $bulletSprite3, $bulletSprite4]
var direction = Vector2.ZERO

func _ready() -> void:
	for sprite in b.size():
		if sprite != CurrentGameStatus.currentGun - 1:
			b[sprite].visible = false


func _process(delta: float) -> void:
	position += direction * SPEED * delta



func _on_body_entered(body: Node2D) -> void:
	for boss in bosses:
		if is_instance_of(body, boss):
			if CurrentGameStatus.currentGun != 4:
				body.currentHealth -= 5
			else:
				body.currentHealth -= 60
			body.hurt()
			queue_free()
