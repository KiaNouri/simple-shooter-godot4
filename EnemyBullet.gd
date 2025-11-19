extends Area2D

var direction = Vector2.RIGHT
var speed = 400

func _ready():
	if has_node("VisibleOnScreenNotifier2D"):
		$VisibleOnScreenNotifier2D.screen_exited.connect(queue_free)

func _process(delta):
	position += direction * speed * delta

func _on_area_entered(area):
	if area.is_in_group("player"):
		area.take_damage()
		queue_free()
