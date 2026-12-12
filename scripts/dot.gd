extends Node2D

signal dot_clicked

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
			dot_clicked.emit(self)
			print(self.name, " clicked")
