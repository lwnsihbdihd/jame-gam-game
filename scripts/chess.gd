extends Node2D

@onready var white_pieces: Node2D = $"White Pieces"
@onready var black_pieces: Node2D = $"Black Pieces"
@onready var dots: Node2D = $Dots

var white: Dictionary
var white_piece_names: Array
var white_piece_positions: Array

var black: Dictionary
var black_piece_names: Array
var black_piece_positions: Array

var knight_moves: Array = [Vector2(1, 2), Vector2(-1, 2), Vector2(2, 1), Vector2(-2, 1), Vector2(1, -2), Vector2(2, -1), Vector2(-1, -2), Vector2(-2, -1)]

var selected_piece: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in white_pieces.get_children():
		for j in i.get_children():
			white[j.name] = j.position
	for x in range(white.size() - 1, -1, 1):
		white_piece_names.append(white[x].keys()[0])
		white_piece_positions.append(white[x].values()[0])
		print(white[x])
	for i in black_pieces.get_children():
		for j in i.get_children():
			black[j.name] = j.position
	for x in range(black.size() - 1, -1, 1):
		black_piece_names.append(black[x].keys()[0])
		black_piece_positions.append(black[x].values()[0])
	
	_set_up_pieces()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _set_up_pieces() -> void:
	for i in white_pieces.get_children():
		for j in i.get_children():
			j.piece_clicked.connect(on_piece_clicked)

func on_piece_clicked(piece: Node) -> void:
	show_dots(piece)

func _delete_dots() -> void:
	for i in dots.get_children():
		i.call_deferred("queue_free")

func show_dots(piece: Node) -> void:
	_delete_dots()
	if selected_piece == piece:
		selected_piece = null
		return
	selected_piece = piece
	var possible_moves: Array
	var piece_type: String = piece.get_parent().get_groups()[1]
	if piece_type == "Pawn":
		_append_piece_moves(0, 1, possible_moves, piece)
		if piece.position.y == 40:
			_append_piece_moves(0, 2, possible_moves, piece)
	if piece_type == "Knight":
		for i in knight_moves.size():
			_append_piece_moves(knight_moves[i].x, knight_moves[i].y, possible_moves, piece)
	for i in possible_moves:
		var dot_path = preload("res://scenes/dot.tscn")
		var dot = dot_path.instantiate()
		dots.call_deferred("add_child", dot)
		dot.position = i
		dot.z_index = _set_z_index(dot.position.y)
		if _is_outside_board(dot) or _is_inside_friendly_piece(dot):
			dot.call_deferred("queue_free")
	_set_up_dots()

func move_piece(dot: Node) -> void:
	dot.call_deferred("queue_free")

func _set_up_dots() -> void:
	for i in dots.get_children():
		i.dot_clicked.connect(move_piece)

func _append_piece_moves(right: int, up: int, array: Array, piece: Node) -> void:
	var x: float = piece.position.x + right * 16
	var y = piece.position.y - up * 16
	array.append(Vector2(x, y))

func _set_z_index(y: int) -> int:
	var index = 0.0625 * y + 4.5
	return index

func _is_outside_board(node: Node) -> bool:
	if node.position.x > 64 or node.position.x < -64 or node.position.y > 64 or node.position.y < -64:
		return true
	else:
		return false

func _is_inside_friendly_piece(node: Node) -> bool:
	if white_piece_positions.has(node.position):
		return true
	else:
		return false
