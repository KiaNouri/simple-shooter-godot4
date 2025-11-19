extends Node2D

var score = 0
var wave = 1
var enemies_per_wave = 0
var enemies_alive = 0
var boss_active = false

@onready var score_label = $UI/ScoreLabel
@onready var health_label = $UI/HealthLabel
@onready var wave_label = $UI/WaveLabel
@onready var victory_screen = $UI/VictoryScreen
@onready var game_over_screen = $UI/GameOverScreen
@onready var boss_health_bar = $UI/BossHealthBar
@onready var enemy_timer = $EnemyTimer
@onready var enemy_scene = preload("res://enemy.tscn")
@onready var boss_scene = preload("res://boss.tscn")

func _ready():
	enemy_timer.timeout.connect(_on_enemy_timer_timeout)
	start_new_wave()
	update_health(5)

func _process(_delta):
	if game_over_screen.visible or victory_screen.visible:
		if Input.is_action_just_pressed("ui_accept"):  # ENTER/R
			get_tree().reload_current_scene()

func start_new_wave():
	if wave == 6:  # Boss after Wave 5
		spawn_boss()
		return
	
	enemies_per_wave = wave * 3 + 2
	enemies_alive = enemies_per_wave
	enemy_timer.wait_time = max(0.4, 2.0 - (wave * 0.12))
	enemy_timer.start()
	update_wave_label()

func _on_enemy_timer_timeout():
	if enemies_alive <= 0:
		return
	
	var e = enemy_scene.instantiate()
	e.speed = 60 + (wave * 8)
	e.shoot_delay = max(0.8, 3.0 - (wave * 0.08))
	
	var side = randi() % 4
	match side:
		0: e.position = Vector2(randi_range(100, 1180), -50)
		1: e.position = Vector2(1330, randi_range(100, 620))
		2: e.position = Vector2(randi_range(100, 1180), 770)
		3: e.position = Vector2(-50, randi_range(100, 620))
	add_child(e)
	enemies_alive -= 1
	update_wave_label()

func enemy_killed():
	add_score(10)
	
	if enemies_alive <= 0 and not enemy_timer.is_stopped():
		enemy_timer.stop()
		wave += 1
		await get_tree().create_timer(3.0).timeout
		start_new_wave()

func spawn_boss():
	var boss = boss_scene.instantiate()
	boss.position = Vector2(640, 360)
	boss.boss_damaged.connect(_on_boss_damaged)
	add_child(boss)
	boss_active = true
	enemy_timer.stop()
	wave_label.text = "BIG BOSS"
	boss_health_bar.visible = true
	boss_health_bar.value = 1.0

func _on_boss_damaged(health_percent: float):
	boss_health_bar.value = health_percent

func boss_defeated():
	boss_active = false
	enemy_timer.stop()
	boss_health_bar.visible = false
	victory_screen.visible = true
	print("🎉 YOU WON! Final Score: %d" % score)
	
func add_score(points: int):
	score += points
	score_label.text = "Score: " + str(score)

func update_health(new_health: int):
	health_label.text = "Health: " + str(new_health)

func update_wave_label():
	wave_label.text = "Wave: %d" % wave

func game_over():
	enemy_timer.stop()
	game_over_screen.visible = true
