extends Node3D

@export var gui : Control
@export var camera : Camera3D
@export var character_node : Node

var characters : Array[Node]
var selected_character := 0
var player_character_ind : Array

var pic = preload("res://icon.svg")

var mouse_pos := Vector2.ZERO

var is_player_turn := true



func _ready() -> void:
	await get_tree().process_frame
	await get_tree().create_timer(0.1).timeout 
	_add_characters_to_gui()
	gui.character_pressed.connect(select_character)
	#gui.reparent(camera)
		
		
		
func _input(event: InputEvent) -> void:	
	if event is InputEventMouseMotion:
		mouse_pos = event.position
		

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Interact") and is_player_turn: # click to move
		_move_selected_character()
	
		

func _add_characters_to_gui():
	print("-")
	print(character_node.get_children(true))
	for i in character_node.get_children(true):
		characters.append(i)
		if i.belongs_to_player:
			player_character_ind.append(i)
			gui.add_character(i.name, i.picture,i.health,i.max_health)
			print("fuickweg")
	print("-")

func _move_selected_character():
	var from = camera.project_ray_origin(mouse_pos)#*100

	var to = from + camera.project_ray_normal(mouse_pos)*100
	var space_state = get_world_3d().direct_space_state
	var params = PhysicsRayQueryParameters3D.new()
	params.from = from
	params.to = to
	var result = space_state.intersect_ray(params)
	if result.has("position"):
		characters[selected_character].set_movement_target(result.position)
		print(characters[selected_character])
		print(characters)
		print(selected_character)

func select_character(character_name:String):
	var a = 0
	for i in characters:
		print(a)
		if character_name == i.name:
			selected_character = a
			return
			#return a
		a+=1
	return 0
