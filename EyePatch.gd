extends Node2D

@export var eye_pos: Vector2 = Vector2(22, 12)  # Top-right eye on 64x64 square
@export var patch_radius: float = 12.0
@export var band_width: float = 3.0

func _ready():
	queue_redraw()

func _draw():
	# Leather patch (filled semi-circle)
	draw_circle_arc_poly(eye_pos, patch_radius, -20, 160, Color(0.15, 0.08, 0.05, 1.0), 32)
	
	# Thick curved band (stitched look)
	draw_circle_arc(eye_pos, patch_radius + band_width/2, -20, 160, 64, 
					Color(0.08, 0.04, 0.02, 1.0), band_width, true)
	
	# Skull crossbones hint (tiny white stitches)
	draw_circle(eye_pos + Vector2(-2, 2), 1.2, Color.WHITE)
	draw_circle(eye_pos + Vector2(2, -2), 1.2, Color.WHITE)
	draw_line(eye_pos + Vector2(-4, 4), eye_pos + Vector2(4, -4), Color.WHITE, 1.5)

# From Godot docs: Draw filled arc poly (curved patch)
func draw_circle_arc_poly(center: Vector2, radius: float, angle_from: float, angle_to: float, color: Color, num_points: int):
	var points_arc = PackedVector2Array()
	points_arc.push_back(center)
	var colors = PackedColorArray([color])
	var angle_step = (angle_to - angle_from) / num_points
	for i in range(num_points + 1):
		var angle_point = angle_from + i * angle_step - deg_to_rad(90)  # Godot arc starts at 3 o'clock
		points_arc.push_back(center + Vector2(cos(angle_point), sin(angle_point)) * radius)
	draw_polygon(points_arc, colors)

# Wrapper for draw_arc (curved band)
func draw_circle_arc(center: Vector2, radius: float, angle_from: float, angle_to: float, 
					 num_points: int, color: Color, width: float, antialiased: bool):
	var points_arc = PackedVector2Array()
	var angle_step = (angle_to - angle_from) / num_points
	for i in range(num_points + 1):
		var angle_point = angle_from + i * angle_step - deg_to_rad(90)
		points_arc.push_back(center + Vector2(cos(angle_point), sin(angle_point)) * radius)
	draw_polyline(points_arc, color, width, antialiased)
