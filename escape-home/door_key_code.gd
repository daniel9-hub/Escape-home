extends Node2D
@onready var number_label = $Label	#$Panel/
var active = false
var code
var rng = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(10):
		var button = get_node(str(i))
		button.pressed.connect(_on_number_pressed.bind(i))
		var clear_button = get_node("11")
		clear_button.pressed.connect(_on_clear_pressed)
		var enter_button = get_node("10")
		enter_button.pressed.connect(_on_enter_pressed)
		var escape_button = get_node("12")
		escape_button.pressed.connect(_on_escape_pressed)
		code = str(rng.randi_range(0, 9999)).pad_zeros(4)
		
		print(code)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_number_pressed(number):#number
	if active:
		number_label.text += str(number)
		var keypad_button = get_node("../../StaticBody3D/keypad/" + str(number))
		keypad_button.position.x -= 0.01
		await get_tree().create_timer(0.3).timeout
		keypad_button.position.x += 0.01
		#pass
func _on_clear_pressed():
	if active:
		number_label.text = ""
		$"../../StaticBody3D/keypad/11".position.x -= 0.01
		await get_tree().create_timer(0.3).timeout
		$"../../StaticBody3D/keypad/11".position.x += 0.01
func _on_enter_pressed():
	if active:
		$"../../StaticBody3D/keypad/10".position.x -= 0.01
		await get_tree().create_timer(0.3).timeout
		$"../../StaticBody3D/keypad/10".position.x += 0.01
		if number_label.text == str(code):
			print("correct")
			number_label.text = "CORRECT"
			$"../../../door".rotation = Vector3.ZERO
			$"../../../door".position -= Vector3(1,0,-0.8)
			$"../../../CharacterBody3D".switch_camera2()
		else:
			number_label.text = "INCORRECT"
			await get_tree().create_timer(0.7).timeout
			number_label.text = ""
func _on_escape_pressed():
	visible = false
	$"../../../CharacterBody3D".switch_camera2()
