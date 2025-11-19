extends Area2D

var speed = 100
var shoot_delay = 2.0

@onready var shoot_timer = $ShootTimer
var bullet_scene = preload("res://enemy_bullet.tscn")

func _ready():
	add_to_group("enemy")
	shoot_timer.wait_time = shoot_delay
	shoot_timer.timeout.connect(shoot)
	shoot_timer.start()

func _process(delta):
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var dir = (player.global_position - global_position).normalized()
		position += dir * speed * delta

func shoot():
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var b = bullet_scene.instantiate()
		b.global_position = global_position
		b.direction = (player.global_position - global_position).normalized()
		get_parent().add_child(b)

func take_damage(dmg: int = 1):
	get_parent().enemy_killed()
	queue_free()
