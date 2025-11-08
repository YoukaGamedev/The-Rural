extends CharacterBody3D

@export_group("Movement")
@export var move_speed := 8.0
@export var accel := 20.0
@export var rotation_speed := 12.0
@export var jump_impulse := 12.0

var last_movement_direction := Vector3.BACK
var gravity := -30.0
var active_camera_index := 0

@onready var body: Node3D = %Body
@onready var camera_3d: Camera3D = $camera1/Camera3D
@onready var camera_3d2: Camera3D = $camera2/Camera3D
@onready var cameras: Array = [camera_3d, camera_3d2]

func _ready():
	_set_active_camera(0)
	body.idle()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("cap"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	if event.is_action_pressed("toggle"):
		_toggle_camera()

func _toggle_camera():
	active_camera_index = (active_camera_index + 1) % cameras.size()
	_set_active_camera(active_camera_index)

func _set_active_camera(index: int):
	for i in range(cameras.size()):
		cameras[i].current = (i == index)

func _physics_process(delta: float) -> void:
	var input_dir = Input.get_vector("Left", "Right", "Down", "Up")
	var camera = cameras[active_camera_index]

	var cam_basis = camera.global_transform.basis
	var forward = -cam_basis.z.normalized()
	var right = cam_basis.x.normalized()
	var direction = (right * input_dir.x + forward * input_dir.y).normalized()

	if direction:
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.z = move_toward(velocity.z, 0, move_speed)

	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0.0

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y += jump_impulse

	move_and_slide()

	if direction.length() > 0.2:
		last_movement_direction = direction
	var target_angle = Vector3.BACK.signed_angle_to(last_movement_direction, Vector3.UP)
	body.global_rotation.y = lerp_angle(body.rotation.y, target_angle, rotation_speed * delta)

	if is_on_floor():
		var ground_speed := velocity.length()
		if ground_speed > 0.0:
			body.walk()
		else:
			body.idle()
