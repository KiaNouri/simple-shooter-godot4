extends Area2D

var speed = 300
var health = 5
var bullet_scene = preload("res://bullet.tscn")

@onready var screensize = get_viewport_rect().size

func _ready():
	add_to_group("player")

func _process(delta):
	var input_dir = Vector2.ZERO
	input_dir.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_dir.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	if input_dir.length() > 0:
		input_dir = input_dir.normalized()
	
	position += input_dir * speed * delta
	position = position.clamp(Vector2.ZERO, screensize)
	
	if Input.is_action_just_pressed("shoot"):
		shoot()

func shoot():
	var b = bullet_scene.instantiate()
	b.global_position = global_position
	b.direction = (get_global_mouse_position() - global_position).normalized()
	get_parent().add_child(b)

func take_damage():
	health -= 1
	get_parent().update_health(health)
	if health <= 0:
		get_parent().game_over()
