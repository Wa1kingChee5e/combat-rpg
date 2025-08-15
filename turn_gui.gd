extends Control

signal character_pressed(character_name : String)

@export var widget_width := 256

var template := preload("res://character_display.tscn")
var s = size
#var characters := []

@onready var character_place := $ScrollContainer/HBoxContainer

func _ready() -> void:
	$ScrollContainer.size = size
	$ScrollContainer/HBoxContainer.size = size
	get_tree().get_root().size_changed.connect(update_pos)

func add_character(_name : String,picture : Texture2D,health:float,max_health:float):
	var profile = template.instantiate()
	var node = Node.new()
	var n = character_place.get_child_count()
	
	character_place.add_child(node)
	node.add_child(profile)
	
	profile.scale = scale
	profile.position.x += n*profile.size.x
	profile.visible = true
	
	profile.set_display_name(_name)
	profile.set_picture(picture)
	profile.set_health(health,max_health)
	
	profile.pressed.connect(character_display_pressed)
	#
#func _process(delta: float) -> void:
	#print(global_position)

func character_display_pressed(character_name : String):
	#print("shit222!")
	emit_signal("character_pressed", character_name)


func update_pos():
	print(get_viewport().get_visible_rect().size)
	var a = 0
	for i in character_place.get_children():
		i.get_child(0).position.x = a*i.get_child(0).size.x*scale.x
		i.get_child(0).change_text_font_size()
		print(str(a)+" : "+str(i.get_child(0).position.x))
		a+=1
	
