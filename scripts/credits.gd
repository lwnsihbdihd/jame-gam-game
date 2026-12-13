extends CanvasLayer


#This is a script that can be optomized with a general scene that allows you to change scenes

var main_menu_path = "res://scenes/main_menu.tscn"

func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file(main_menu_path)
