extends Node3D

@export var max_horizontal_deviation_degrees := 15.0
@export var max_vertical_deviation_degrees := 6.0

@export var min_y := 3.0
@export var max_y := 15.0
@export var zoom_speed := 58.0
@export var camera_movement_speed := 15.0

@onready var raycast = $RayCast3D

var screen_dimentions : Vector2
var actual_rotation : Vector3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_dimentions = get_viewport().size
	actual_rotation = rotation

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var movement = Input.get_vector("Move Left","Move Right","Move Up", "Move Down")
	position.x += movement.x * delta * camera_movement_speed
	position.z += movement.y * delta * camera_movement_speed
	
	if Input.is_action_just_released("Camera Zoom") or Input.is_action_pressed("Camera Zoom"):
		position.y -= zoom_speed*delta
	if Input.is_action_just_released("Camera Unzoom") or Input.is_action_pressed("Camera Unzoom"):
		position.y += zoom_speed*delta
	
	position.y = clampf(position.y, min_y, max_y)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mx = event.position.x
		var hsx = screen_dimentions.x- screen_dimentions.x/2
		rotation.y = actual_rotation.y + ((mx - hsx)/hsx)*deg_to_rad(max_horizontal_deviation_degrees)*-1
		
		var my = event.position.y
		var hsy = screen_dimentions.y- screen_dimentions.y/2
		rotation.x = actual_rotation.x + ((my - hsy)/hsy)*deg_to_rad(max_vertical_deviation_degrees)*-1
	
