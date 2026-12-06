extends StaticBody2D

var plant = Global.plant_selected
var plant_growing = false
var plant_grown = false

func _process(delta: float) -> void:
	if plant_growing == false:
		plant = Global.plant_selected
