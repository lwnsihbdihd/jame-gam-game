extends TextureButton

@export var action: String = ""
@export var action_name: String = ""
@export var action_icon: Texture2D

var style := StyleBoxFlat.new()
func _ready() -> void:
	$Sprite2D.texture = action_icon
	style.bg_color = Color(0, 0, 0, 0) # Transparent background so only the border shows
	$Panel.add_theme_stylebox_override("panel", style)

func _process(delta: float) -> void:
	if Global.farm_action == action:
		style.set_border_width_all(3)
		style.border_color = Color.RED
	else:
		style.set_border_width_all(0)

func _on_pressed() -> void:	
	if Global.farm_action != action:
		Global.farm_action = action
	else:
		Global.farm_action = "None"
	
	print(Global.farm_action)
