extends Line2D
var mouse_pressed
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var mouse = get_local_mouse_position()
		if Geometry2D.get_closest_point_to_segment(mouse, points[0], points[1]).distance_to(mouse) < 15:
			var direction = get_local_mouse_position().normalized()
			set_point_position(0, Vector2.ZERO)
			set_point_position(1, direction * 200)
	var direction_angle = points[1] - points [0]
	var angle = direction_angle.angle()
	if rad_to_deg(angle) > -80 and rad_to_deg(angle) < -60:
		#print("1")
		$"../Label".visible = true
		if $"../Label2".visible == true:
			$"../../../../CharacterBody3D".switch_camera3()
	else:
		$"../Label".visible = false
