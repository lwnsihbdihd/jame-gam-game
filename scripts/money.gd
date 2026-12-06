extends Control

@onready var label: Label = $Label

#TODO: MAKE THIS UPDATE WHEN MONEY CHANGES FOR EFFICIENCY
func _process(delta: float) -> void:
	label.text = str(Global.money)
