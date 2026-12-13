extends CanvasLayer

#Currently set tonfarming main
#Im planning on integrating the mains after we merge, and keeping mine seperate rn to prevent merge conflicts
var main_scene_path = "res://scenes/main.tscn"
var credit_scene_path = "res://scenes/credits.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

#Switches from 
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file(main_scene_path)


func _on_credit_button_pressed() -> void:
	get_tree().change_scene_to_file(credit_scene_path)
