extends Node
@onready var squares: Node2D = $"../Squares"
@onready var chess_main: Node2D = $".."

var board_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func is_outside_board(pos: Vector2) -> bool:
	if pos.x > 8 or pos.x < 1 or pos.y > 8 or pos.y < 1:
		return true
	else:
		return false

# this returns the column/row number based on the actual position
# equations obtained from desmos
func get_board_pos(pos: Vector2) -> Vector2:
	var x: float = pos.x * 0.0625 + 4.5
	var y: float = pos.y * -0.0625 + 4.5
	return Vector2(x, y)
# returns actual position relative to the board based on board position
# equations obtained from desmos
func get_global_pos(pos: Vector2) -> Vector2:
	var x: float = pos.x * 16 - 72
	var y: float = pos.y * -16 + 72
	return Vector2(x, y)

func get_piece_at_pos(pos: Vector2) -> Node2D:
	var node: Node2D
	for square in squares.get_children():
		if get_board_pos(square.position) == pos:
			node = square
			break
	return node

func is_piece_at_pos(pos: Vector2) -> bool:
	var ans: bool
	for square in squares.get_children():
		if get_board_pos(square.position) == pos and (not square.type == square.PIECE_TYPES.EMPTY):
			ans = true
		else:
			ans = false
	return ans
