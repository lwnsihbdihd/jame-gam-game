extends Control

@onready var label: Label = $Label

func _ready() -> void:
	Global.money_changed.connect(_on_money_changed)
	label.text = str(Global.money)

func _on_money_changed(_new_money) -> void:
	label.text = str(Global.money)
