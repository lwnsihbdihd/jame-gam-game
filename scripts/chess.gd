extends Node2D

@onready var white_pieces: Node2D = $"White Pieces"
@onready var black_pieces: Node2D = $"Black Pieces"
@onready var dots: Node2D = $Dots
@onready var board: Area2D = $Board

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
	_add_pieces_to_dict()
	_set_up_pieces()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _add_pieces_to_dict() -> void:
	# removes all entries from the dictionary and arrays
	white.clear()
	white_piece_names.clear()
	white_piece_positions.clear()
	
	# puts all white pieces on the board into a dictionary, storing their name and position
	for i in white_pieces.get_children():
		for j in i.get_children():
			white[j.name] = j.position
	# puts the names of the pieces from the dictionary and puts it in an array, does the same for the positions
	for x in white.size() - 1:
		white_piece_names.append(white.keys()[x])
		white_piece_positions.append(white.values()[x])
	# does the same stuff for the black pieces
	for i in black_pieces.get_children():
		for j in i.get_children():
			black[j.name] = j.position
	for x in black.size() - 1:
		pass
	# connects all pieces to a function


func _set_up_pieces() -> void:
	#for i in white_pieces.get_children():
		#for j in i.get_children():
			#j.piece_clicked.connect(on_piece_clicked)
	pass

# ran when piece is clicked, will have more stuff later
func on_piece_clicked(piece: Node) -> void:
	show_dots(piece)

# runs through all the nodes inside the "Dots" node and deletes them
func _delete_dots() -> void:
	for i in dots.get_children():
		i.call_deferred("queue_free")

func show_dots(piece: Node) -> void:
	_delete_dots()
	var parent = piece.get_parent()
	
	# sets selected piece to null if the same piece is selected
	if selected_piece == piece:
		return
	selected_piece = piece
	
	var possible_moves: Array
	
	# puts all possible moves into an array
	if parent.is_in_group("Pawn"):
		_append_piece_moves(0, 1, possible_moves, piece)
		if piece.position.y == 40:
			_append_piece_moves(0, 2, possible_moves, piece)
	if parent.is_in_group("Knight"):
		for i in knight_moves.size():
			_append_piece_moves(knight_moves[i].x, knight_moves[i].y, possible_moves, piece)
	if parent.is_in_group("Rook"):
		_append_piece_moves(8, 8, possible_moves, piece)
	if parent.is_in_group("Bishop"):
		_append_piece_moves(8, 8, possible_moves, piece)
	if parent.is_in_group("Queen"):
		_append_piece_moves(8, 8, possible_moves, piece)
	
	# instantiates dots at the position of all possible moves
	for i in possible_moves:
		var dot_path = load("res://scenes/dot.tscn")
		var dot = dot_path.instantiate()
		dots.call_deferred("add_child", dot)
		dot.position = i
		dot.z_index = _set_z_index(dot.position.y)
		dot.dot_clicked.connect(move_piece)
		if _is_outside_board(dot):
			dot.call_deferred("queue_free")
		
	# connects all instantiated dots to move_piece funciton
	#_set_up_dots()

# moves selected piece to dot location
func move_piece(dot: Node) -> void:
	selected_piece.position = dot.position
	selected_piece.z_index = _set_z_index(selected_piece.position.y)
	_delete_dots()
	_add_pieces_to_dict()
	
# connects all instantiated dots to move_piece function
#func _set_up_dots() -> void:
	#for dot in dots.get_children():
		#dot.dot_clicked.connect(move_piece)
	
# appends positions relative to a piece into an array
# right and up determine the number of squares, negative goes the oter direction
func _append_piece_moves(right: int, up: int, array: Array, piece: Node) -> void:
	var parent = piece.get_parent()
	var x: float = piece.position.x + right * 16
	var y = piece.position.y - up * 16
	# if right and up are both set to 8, append all squares horizontal/veritcal/diagonal to piece depending on what piece is selected
	if right == 8 and up == 8:
		if parent.is_in_group("Rook") or parent.is_in_group("Queen"):
			for i in 8:
				x = piece.position.x + (i) * 16
				y = piece.position.y
				array.append(Vector2(x, y))
				if white_piece_positions.has(Vector2(x, y)):
					break
			for i in 8:
				x = piece.position.x - (i) * 16
				y = piece.position.y
				array.append(Vector2(x, y))
				if white_piece_positions.has(Vector2(x, y)):
					break
			for i in 8:
				x = piece.position.x
				y = piece.position.y + (i-1) * 16
				array.append(Vector2(x, y))
				if white_piece_positions.has(Vector2(x, y)):
					break
			for i in 8:
				x = piece.position.x
				y = piece.position.y - (i+1) * 16
				array.append(Vector2(x, y))
				#if white_piece_positions.has(Vector2(x, y)):
					#break
		# appends all squares diagonal to piece in all directions
		if parent.is_in_group("Bishop")  or parent.is_in_group("Queen"):
			for i in 8:
				x = piece.position.x + i * 16
				y = piece.position.y + i * 16
				array.append(Vector2(x, y))
				x = piece.position.x - i * 16
				y = piece.position.y + i * 16
				array.append(Vector2(x, y))
				x = piece.position.x + i * 16
				y = piece.position.y - i * 16
				array.append(Vector2(x, y))
				x = piece.position.x - i * 16
				y = piece.position.y - i * 16
				array.append(Vector2(x, y))
	else:
		array.append(Vector2(x, y))
# returns the z index of something according to their y value. equation obtained from desmos
func _set_z_index(y: int) -> int:
	var index = 0.0625 * y + 4.5
	return index

# determines if the position of a node is outside the board via predetermined constraints
func _is_outside_board(node: Node) -> bool:
	if node.position.x > 64 or node.position.x < -64 or node.position.y > 64 or node.position.y < -64:
		return true
	else:
		return false

# determines if a node is inside of a friendly piece.
func _is_inside_friendly_piece(node: Node) -> bool:
	if node.position in white_piece_positions:
		return true
	else:
		return false

func _is_square_free(pos: Vector2) -> bool:
	if pos in white_piece_positions or pos in black_piece_positions:
		return false
	else:
		return true
