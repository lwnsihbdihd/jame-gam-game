extends Button

@export var crop_type: int = 1
@export var crop_name: String = ""


# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	text = crop_name

func _on_pressed() -> void:
	Global.plant_selected = crop_type
