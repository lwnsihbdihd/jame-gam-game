extends Button

@export var crop_type: int = 1
@export var crop_name: String = ""


# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	text = crop_name

func _process(delta: float) -> void:
	var style = get_theme_stylebox("normal").duplicate() as StyleBoxFlat
	
	if crop_type == Global.plant_selected:
		style.set_border_width_all(3)
		style.border_color = Color.WHITE
	else:
		style.set_border_width_all(0)
		
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)

func _on_pressed() -> void:
	Global.plant_selected = crop_type
