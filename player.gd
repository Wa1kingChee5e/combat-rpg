extends CharacterBody3D


@export var SPEED = 5.0
@export var JUMP_VELOCITY = 4.5
@export var sensitivity = 0.2
var _mouse_position : Vector2
var pitch_cons := Vector2(30,20)
var _total_pitch := 0.0

preload("buildings")

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var input_dir := Input.get_vector("Move Left", "Mover Right", "Move Up", "Move Down")
	var direction := (Vector3(input_dir.x, 0, input_dir.y)).normalized().rotated(Vector3(0,1,0),$CameraBoneYaw.rotation.y)
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _process(delta: float) -> void:
	_move_camera()

func _input(event):
	# Receives mouse motion
	if event is InputEventMouseMotion:
		_mouse_position = event.relative

func _move_camera():
	if Input.is_action_pressed("Move Cam"):
		_mouse_position *= sensitivity
		var yaw = _mouse_position.x
		var pitch = _mouse_position.y
		
		pitch = clamp(pitch, -pitch_cons.x - _total_pitch, pitch_cons.y - _total_pitch)
		_total_pitch += pitch
		
		$CameraBoneYaw.rotate_object_local(Vector3(0,1,0), deg_to_rad(-yaw))
		$CameraBoneYaw/CameraBonePitch.rotate_object_local(Vector3(1,0,0), deg_to_rad(-pitch))
		
	pass
