extends TextureButton

@export var action: String = ""
@export var action_name: String = ""
@export var action_icon: Texture2D

var style := StyleBoxFlat.new()
func _ready() -> void:
	Global.farm_action_changed.connect(_on_farm_action_changed)
	$Sprite2D.texture = action_icon
	#style.bg_color = Color(0, 0, 0, 0)
	$Panel.add_theme_stylebox_override("panel", style)

func _process(delta: float) -> void:
	if Global.farm_action == action:
		style.set_border_width_all(3)
		style.border_color = Color.RED
	else:
		style.set_border_width_all(0)

func _on_pressed() -> void:
	if Global.farm_action != action:
		Global.set_farm_action(action)
	else:
		Global.set_farm_action("None")
	
	print(Global.farm_action)

func _on_farm_action_changed()
