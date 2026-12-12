extends TextureButton

@export var crop_type := Global.PlantType.NONE
@export var crop_name: String = ""
@export var crop_icon: Texture2D

var price
var style := StyleBoxFlat.new()

func _ready() -> void:
	$Sprite2D.texture = crop_icon
	$Panel.add_theme_stylebox_override("panel", style)
	style.bg_color = Color.from_hsv(0.1, 0.1, 0.1, 0.6)

	Global.money_changed.connect(_on_money_changed)
	Global.plant_selected_changed.connect(_on_new_plant_selected_changed)

	match crop_type:
		Global.PlantType.CARROT:
			price = Global.CARROT_PRICE
		Global.PlantType.BLUEBERRY:
			price = Global.BLUEBERRY_PRICE
		Global.PlantType.STRAWBERRY:
			price = Global.STRAWBERRY_PRICE
		Global.PlantType.PUMPKIN:
			price = Global.PUMPKIN_PRICE


func _on_money_changed(new_money):
	if price == null:
		return

	if price > Global.money:
		style.bg_color = Color.WEB_MAROON
		self_modulate = Color(1.0, 0.5, 0.5) 
	else:
		style.bg_color = Color.from_hsv(0.1, 0.1, 0.1, 0.6)
		self_modulate = Color.WHITE

func _on_new_plant_selected_changed(new_plant_selected):
	if crop_type == Global.plant_selected:
		style.set_border_width_all(3)
		style.border_color = Color.WHITE
	else:
		style.set_border_width_all(0)
	

func _on_pressed() -> void:
	Global.set_plant_selected(crop_type)
