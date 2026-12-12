extends Button

@export var crop_type := Global.PlantType.NONE
@export var crop_name: String = ""
@export var crop_icon: Texture2D

var price

var style = get_theme_stylebox("normal").duplicate() as StyleBoxFlat

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	#text = crop_name
	$Sprite2D.texture = crop_icon
	
	match crop_type:
		1:
			price = Global.LEEK_PRICE
		2:
			price = Global.ONION_PRICE
		3:
			price = Global.STRAWBERRY_PRICE

func _process(delta: float) -> void:	
	if price == null:
		return
	
	if crop_type == Global.plant_selected:
		style.set_border_width_all(3)
		style.border_color = Color.WHITE
	else:
		style.set_border_width_all(0)
	
	if price > Global.money:
		style.bg_color = Color.WEB_MAROON
	else:
		style.bg_color = Color.from_hsv(0.1, 0.1, 0.1, 0.6)
		
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)
	add_theme_stylebox_override("pressed", style)

func _on_pressed() -> void:
	Global.plant_selected = crop_type
