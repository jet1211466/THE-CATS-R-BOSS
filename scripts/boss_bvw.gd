extends CharacterBody2D
class_name bossBaron
signal healthChanged

const BLADE = preload("res://scenes/blade.tscn")
const LEMON = preload("res://scenes/bossLemon.tscn")
const maxHealth = 3000
var healthBar = preload("res://scenes/boss_health_bar.tscn").instantiate()
var gold = preload("res://scenes/gold_anim.tscn")
@onready var hurtSquare = $hurtSquare
@onready var bossDeathSFX = $bossDeathSFX
@onready var bossHurtSFX = $bossHurtSFX
@onready var camera = $"../camShake"
@onready var bossfight: Node2D = get_parent()
var rocket = preload("res://scenes/rocket.tscn")
var currentHealth = CurrentGameStatus.bossBaronHP
var isDead: bool = false

func _ready() -> void:
		add_child(healthBar)
		spawnAnimation()
		$bossAttackTimer.timeout.connect(onTimerTimeout)


func _physics_process(_delta: float) -> void:
	move_and_slide()
	if currentHealth <= 0 and not isDead:
		isDead = true
		death()

func hurt():
	if currentHealth >= 0:
		healthChanged.emit()
		hurtSquare.flash()
		bossHurtSFX.play()
		CurrentGameStatus.bossGrumbletonHP = currentHealth

func onTimerTimeout() -> void:
	if not isDead:
		print("timer fired")
		var choice = 0
		
		if choice == 0:
			rockets()

func rockets():
	var player = get_tree().get_first_node_in_group("player")
	for i in range(8):
		var rocketInstance = rocket.instantiate()
		rocketInstance.global_position.y = global_position.y
		rocketInstance.global_position.x = global_position.x - randi_range(-50, 50)
		rocketInstance.direction = global_position.direction_to(player.global_position)
		rocketInstance.target = player
		get_tree().current_scene.add_child(rocketInstance)
		await get_tree().create_timer(0.5).timeout


func death():
	Gold.goldExpected = Gold.gold + 20
	CurrentGameStatus.currentBoss = 2
	if ScreenShakeToggle.toggle == 0:
		camera.start_shake(6.0)
	bossDeathSFX.play()
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.5)
	await bossDeathSFX.finished
	visible = false

	var goldStatusHUD = $"../goldStatusHUD"
	goldStatusHUD.visible = true
	tween = create_tween()
	tween.tween_property(goldStatusHUD, "modulate:a", 1.0, 0.2)
	for i in range(20):
		var goldInstance = gold.instantiate()
		goldInstance.position = Vector2(randf_range(200.0, 800.0), position.y)
		get_tree().current_scene.add_child(goldInstance)
		print("gold ran")
		await get_tree().create_timer(0.1, false).timeout
	await get_tree().create_timer(0.5).timeout
	tween = create_tween()
	tween.tween_property(goldStatusHUD, "modulate:a", 0.0, 0.2)

	var lemon = LEMON.instantiate()
	get_tree().current_scene.add_child(lemon)
	lemon.global_position = Vector2(576.0, 184.0)

	await get_tree().create_timer(1.0).timeout
	queue_free()

func spawnAnimation():
	if currentHealth >= 0:
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.5)
		tween.tween_property(self, "scale", Vector2(1, 1), 0.5)
