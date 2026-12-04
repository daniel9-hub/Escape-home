extends Node2D
@onready var number_label = $Label	#$Panel/

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(10):
		var button = get_node(str(i))
		button.pressed.connect(_on_number_pressed.bind(i))
		var clear_button = get_node("11")
		clear_button.pressed.connect(_on_clear_pressed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_number_pressed(number):#number
	number_label.text += str(number)
	#pass
func _on_clear_pressed():
	number_label.text = ""
