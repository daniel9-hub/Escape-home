extends Node2D
@onready var number_label = $Label	#$Panel/
var active = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(10):
		var button = get_node(str(i))
		button.pressed.connect(_on_number_pressed.bind(i))
		var clear_button = get_node("11")
		clear_button.pressed.connect(_on_clear_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if number_label.text == "1549":
		print("correct")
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
