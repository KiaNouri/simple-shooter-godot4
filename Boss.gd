extends Area2D

signal boss_damaged(health_percent: float)

var health = 10
var max_health = 10

@onready var shoot_timer = $ShootTimer
var bullet_scene = preload("res://enemy_bullet.tscn")

func _ready():
	add_to_group("boss")
	add_to_group("enemy")
	shoot_timer.timeout.connect(shoot_pattern)
	shoot_timer.start()

func _process(delta):
	position.x = 640
	position.y += sin(Time.get_unix_time_from_system() * 2.0) * 50 * delta

func shoot_pattern():
	for i in 24:
		var b = bullet_scene.instantiate()
		b.global_position = global_position
		b.direction = Vector2.RIGHT.rotated(TAU * i / 24)
		b.speed = 350
		get_parent().add_child(b)

func take_damage(dmg: int = 1):
	health -= dmg
	boss_damaged.emit(health / float(max_health))
	if health <= 0:
		die()

func die():
	get_parent().boss_defeated()
	queue_free()
