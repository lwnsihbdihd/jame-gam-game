extends Button

@export var action: String = ""
@export var action_name: String = ""

func _ready() -> void:
	text = action_name

func _on_pressed() -> void:
	var style = get_theme_stylebox("normal").duplicate() as StyleBoxFlat
	
	if Global.farm_action != action:
		Global.farm_action = action
	else:
		Global.farm_action = "None"
	
	if Global.farm_action == action:
		style.set_border_width_all(3)
		style.border_color = Color.RED
	else:
		style.set_border_width_all(0)
		
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)
	
	print(Global.farm_action)
