extends Panel

signal pressed(character_name : String)

var s = size

@onready var picture := $HBoxContainer/VBoxContainer/TextureRect
@onready var healthbar := $HBoxContainer/TextureProgressBar
@onready var display_name := $HBoxContainer/VBoxContainer/Label
@onready var healthtext := $HBoxContainer/TextureProgressBar/Label

@onready var st = picture.size
@onready var sp = healthbar.size
@onready var sn = display_name.size
@onready var sh = healthtext.size


func _ready() -> void:
	#await get_tree().create_timer(1.0).timeout
	#scale *= 0.5
	#change_text_font_size()
	pass


func set_picture(pic : Texture2D):
	picture.texture = pic


func set_display_name(_name : String):
	display_name.text = _name


func set_health(health : float, max_health : float):
	healthbar.value = health
	healthbar.max_value = max_health
	healthtext.text = str(health)+"/"+str(max_health)


func change_text_font_size():
	var a = 16 * scale.x
	display_name.add_theme_font_size_override("font_size", a) 
	print("Font size: %s" % a)
	print("Scale: %s" % scale)


func _on_ready() -> void:
	print("READY")
	

func _on_tree_entered() -> void:
	print("ENTER")


func _on_gui_input(event: InputEvent) -> void:
	if Input.is_action_pressed("Interact"):
		#print("shit!")
		emit_signal("pressed", display_name.text)
