extends Camera3D

var _rotation := rotation
var _mouse_position : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation = _rotation
	if Input.is_action_pressed("Move Cam"):
		
