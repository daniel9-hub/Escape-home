extends Node2D
@onready var number_label = $Panel/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(10):
		var button = get_node(str(i))
		button.pressed.connect(_on_number_pressed.bind(i))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_number_pressed(number):#number
	number_label.text += str(number)
	#pass
