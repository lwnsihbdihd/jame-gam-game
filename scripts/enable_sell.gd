extends Button

func _on_pressed() -> void:
	var style = get_theme_stylebox("normal").duplicate() as StyleBoxFlat

	Global.sell = !Global.sell
	
	if Global.sell:
		style.set_border_width_all(3)
		style.border_color = Color.RED
	else:
		style.set_border_width_all(0)
		
	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)
