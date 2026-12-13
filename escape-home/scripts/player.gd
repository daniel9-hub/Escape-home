extends CharacterBody3D
@onready var couch = get_tree().current_scene.get_node("couch")
@onready var couch_popup = $"../CanvasLayer/Control"
@onready var neck :=$neck
@onready var camera :=$neck/Camera3D
@onready var player := $"."
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@onready var book1 = get_tree().current_scene.get_node("book1")
@onready var bookshelf = get_tree().current_scene.get_node("bookshelf")
@onready var bookshelf_book1 = get_tree().current_scene.get_node("bookshelf/bookshelf_book1")
@onready var lever = get_tree().current_scene.get_node("lever/lever")
@onready var lever2 = get_tree().current_scene.get_node("lever2/lever")
@onready var lever3 = get_tree().current_scene.get_node("lever3/lever")
@onready var lever4 = get_tree().current_scene.get_node("lever4/lever")
@onready var torch1 = get_tree().current_scene.get_node("torch")
@onready var torch2 = get_tree().current_scene.get_node("torch2")
@onready var Secret_wall = get_tree().current_scene.get_node("Secret_wall")
@onready var torch3 = get_tree().current_scene.get_node("torch3")
@onready var bookstand1 = get_tree().current_scene.get_node("bookstand1")
@onready var key_picture_staticbody = get_tree().current_scene.get_node("bookshelf/key_picture/key_picture_staticbody")
@onready var key_picture = get_tree().current_scene.get_node("bookshelf/key_picture")
@onready var electrical_box = get_tree().current_scene.get_node("electrical_box")
@onready var flashlight = get_tree().current_scene.get_node("flashlight")
@onready var keypad = get_tree().current_scene.get_node("keypad3d/CanvasLayer/keypad")
@onready var keypad_staticbody = get_tree().current_scene.get_node("keypad3d/StaticBody3D")
var l1 = false
var l2 = false
var l3 = false
var l4 = false
var torch_combination_correct = false
var interactable_objects = []
func _ready():
	$neck/Camera3D.make_current()
	interactable_objects = [
		couch,
		book1,
		bookshelf,
		bookshelf_book1,
		lever,
		lever2,
		lever3,
		lever4,
		torch1,
		torch2,
		torch3,
		Secret_wall,
		bookstand1,
		key_picture_staticbody,
		key_picture,
		electrical_box,
		flashlight,
		keypad_staticbody
	]
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	couch_popup.visible = false

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event:InputEvent) -> void:
	if event is InputEventMouseButton and bookstand1.active == false and electrical_box.active == false and keypad.active == false and $"../tv/CanvasLayer/tv".visible == false:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			player.rotate_y(-event.relative.x*0.002)
			neck.rotate_x(-event.relative.y*0.002)
			if neck.rotation_degrees.x > 90:
				neck.rotation_degrees.x = 90
			elif neck.rotation_degrees.x < -90:
				neck.rotation_degrees.x = -90
				
func _process(_delta: float) -> void:
	#for obj in interactable_objects:
		#obj.scale = Vector3.ONE
	var close_object_interactable = false
	if $neck/ShapeCast3D.is_colliding():
		for i in range($neck/ShapeCast3D.get_collision_count()):
			var close_object = $neck/ShapeCast3D.get_collider(i)
			#print(close_object)
			#print('touching')
			if close_object == couch:
				#print("couch")
				if couch.movement < 0:
					couch_popup.visible = true
				if Input.is_action_just_pressed("interact"):
					print("click")
					couch.moving = true
					interactable_objects.erase(couch)
			elif close_object == book1:
				if Input.is_action_just_pressed("interact"):
					print("click")
					book1.picked_up = true
			elif close_object == bookshelf:
				if Input.is_action_just_pressed("interact") and book1.picked_up == true:
					bookshelf_book1.visible = true
					book1.placed = true 
			elif close_object == torch1:
				#print("torch1")
				if Input.is_action_just_pressed("interact"):
					torch1.rotation.z += deg_to_rad(45)
			elif close_object == torch2:
				#print("torch2")
				if Input.is_action_just_pressed("interact"):
					torch2.rotation.z += deg_to_rad(-45)
			elif close_object == torch3 and torch_combination_correct:
				if Input.is_action_just_pressed("interact"):
					torch3.move = true
					bookstand1.position = Vector3(0.159,-0.26,-9.632)
					key_picture.visible = true
			elif close_object == bookstand1:
				if Input.is_action_just_pressed("interact"):
					switch_camera()
					print("bookstand1")
			if close_object == key_picture_staticbody and key_picture.visible == true:
				if Input.is_action_just_pressed("interact"):
					key_picture.visible = false
					print("key_picture")
					key_picture.picked_up = true
			#print(close_object)
			elif close_object == electrical_box:
				if Input.is_action_just_pressed("interact"):
					if electrical_box.door_open == false:
						if bookstand1.get_node("key3d").picked_up == false:
							$"../CanvasLayer/Label2".visible = true
							await get_tree().create_timer(1).timeout
							$"../CanvasLayer/Label2".visible = false
						else:
							electrical_box.door_open = true
					elif electrical_box.door_open == true:
						electrical_box.active = true
						Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
						print("box")
			elif close_object == flashlight:
				#close_object.scale = Vector3(1.5,1.5,1.5)
				print("scaling")
				if Input.is_action_just_pressed("interact"):
					print("flashlight")
					flashlight.visible = false
					$neck/flashlight.visible = true
					interactable_objects.erase(flashlight)
			elif close_object == keypad_staticbody:
				print("keypad")
				if Input.is_action_just_pressed("interact"):
					switch_camera2()
			elif close_object == $"../tv":
				#if $"../electrical_game".completed == true:
					if Input.is_action_just_pressed("interact"):
						if $neck/Camera3D.is_current():
							switch_camera3()
			if close_object in interactable_objects:
				#close_object.scale = Vector3(1.1,1.1,1.1)
				$"../indicator_light".position = close_object.position
				close_object_interactable = true
				#print(close_object)
			#else:
				#close_object.scale = Vector3(1,1,1)
				#$"../indicator_light".visible = false
	$"../indicator_light".visible = close_object_interactable
	if $neck/RayCast3D.is_colliding():
		var raycast_close_object = $neck/RayCast3D.get_collider()
		if raycast_close_object == lever:
			if Input.is_action_just_pressed(("interact")):
				print("lever")
				lever.rotation.z += deg_to_rad(180)
				if l1 == false:
					l1 = true
				else:
					l1 = false
		elif raycast_close_object == lever2:
			if Input.is_action_just_pressed(("interact")):
				print("lever2")
				lever2.rotation.z += deg_to_rad(180)
				if l2 == false:
					l2 = true
				else:
					l2 = false
		if raycast_close_object == lever3:
			if Input.is_action_just_pressed(("interact")):
				print("lever3")
				lever3.rotation.z += deg_to_rad(180)
				if l3 == false:
					l3 = true
				else:
					l3 = false
		if raycast_close_object == lever4:
			if Input.is_action_just_pressed(("interact")):
				print("lever4")
				lever4.rotation.z += deg_to_rad(180)
				if l4 == false:
					l4 = true
				else:
					l4 = false
					
	else:
		couch_popup.visible = false
	if l1 == true:
		if l2 == false:
			if l3 == true:
				if l4 == false:
					#print("open")
					Secret_wall.open = true
	if round(rad_to_deg(torch1.rotation.z)) >= 360.0:
		torch1.rotation.z = 0
	if round(rad_to_deg(torch2.rotation.z)) <= -360.0:
		torch2.rotation.z = 0
	if round(rad_to_deg(torch1.rotation.z)) == 90.0:
		if round(rad_to_deg(torch2.rotation.z)) == -225.0:
			#print("torch_combination_correct")
			torch_combination_correct = true
	#print(round(rad_to_deg(torch1.rotation.z)))
	#print(round(rad_to_deg(torch2.rotation.z)))
	#print(couch.get_path())
	#print(couch.get_script())
func switch_camera():
	if bookstand1.active == false:
		$"../bookstand1/Camera3D".make_current()
		bookstand1.active = true
		bookstand1.get_node("CanvasLayer").visible = true
	else:
		$neck/Camera3D.make_current()
		bookstand1.active = false
		bookstand1.get_node("CanvasLayer").visible = false
func switch_camera2():
	if keypad.active == false:
		$"../keypad3d/Camera3D".make_current()
		$"../keypad3d/CanvasLayer/keypad".visible = true
		keypad.active = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		$neck/Camera3D.make_current()
		$"../keypad3d/CanvasLayer/keypad".visible = false
		keypad.active = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func switch_camera3():
	if $neck/Camera3D.is_current():
		$"../tv/Camera3D".make_current()
		$"../tv/CanvasLayer/tv".visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		$neck/Camera3D.make_current()
		$"../tv/CanvasLayer/tv".visible = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
