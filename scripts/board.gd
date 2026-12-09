extends Node

# columns and rows are counted down-up, and left-right respectively (from the view of white).
var column: int = 0
var row: int = 0

var board_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	board_pos = Vector2(row, column)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# this returns the column/row number based on the actual position
# equations obtained from desmos
func _get_board_pos(pos: Vector2) -> Vector2:
	var x: int = pos.x * 0.0625 + 4.5
	var y: int = pos.y * -0.0625 + 4.5
	return Vector2(x, y)
# returns actual position based on board position
# equations obtained from desmos
func _get_pos(pos: Vector2) -> void:
	var x: int = pos.x * -16 - 72
	var y: int = pos.y * 16 - 72
	return Vector2(x, y)
