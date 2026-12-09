extends Node2D

signal dot_clicked

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
			dot_clicked.emit(self)

func _on_area_entered(area: Node) -> void:
	if area.get_parent().get_parent().get_parent().name == "White Pieces":
		call_deferred("queue_free")
