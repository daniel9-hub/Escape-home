extends Line2D
var mouse_pressed
var rng = RandomNumberGenerator.new()
var target_angle = rng.randf_range(0,-3.14159274101257 - deg_to_rad(10))
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var direction = get_local_mouse_position().normalized()
		var mouse = get_local_mouse_position()
		if Geometry2D.get_closest_point_to_segment(mouse, points[0], points[1]).distance_to(mouse) < 15:
			set_point_position(0, Vector2.ZERO)
			set_point_position(1, direction * 200)
	var direction_angle = points[1] - points[0]
	var angle = direction_angle.angle()
		#if abs(angle_difference(angle, 340)) < deg_to_rad(5):
			#print("2")
	if angle > target_angle and angle < target_angle + deg_to_rad(20) and $"../../../../electrical_game".completed == true:				#rad_to_deg(angle) > -50 and rad_to_deg(angle) < -40:
		print("2")
		$"../Label2".visible = true
		$"../Label2".text = $"../../../../keypad3d/CanvasLayer/keypad".code.substr(2,2)
	else:
		$"../Label2".visible = false
