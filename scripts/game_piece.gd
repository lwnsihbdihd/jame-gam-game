extends Node2D

signal piece_clicked

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		piece_clicked.emit(self)
