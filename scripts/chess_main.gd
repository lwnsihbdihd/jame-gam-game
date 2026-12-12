extends Node

enum PLAYER_TEAM { WHITE, BLACK }
var player_team

enum PLAYER_2_TEAM { WHITE, BLACK }
var player_2_team

enum PLAYER_2_TYPE { HUMAN, AI }
var player_2_type

@onready var board: Node2D = $"Chess Board"
@onready var squares: Node2D = $Squares
@onready var dots: Node2D = %Dots

var selected_piece: Node2D
var capture_pos: Array

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_team = PLAYER_TEAM.WHITE
	player_2_team = PLAYER_2_TEAM.BLACK
	player_2_type = PLAYER_2_TYPE.AI
	
	_connect_pieces()

func dot() -> Node2D:
	var dot_node = preload("res://scenes/dot.tscn").instantiate()
	dots.add_child(dot_node)
	dot_node.dot_clicked.connect(move_piece)
	dot_node.z_index = 100
	return dot_node

func delete_dots() -> void:
	for d in dots.get_children():
		d.queue_free()

func _connect_pieces() -> void:
	for square in squares.get_children():
		if not square.type == square.PIECE_TYPES.EMPTY and square.team == player_team:
			square.piece_selected.connect(_on_piece_select)

func _on_piece_select(piece: Node) -> void:
	if piece.type == piece.PIECE_TYPES.EMPTY:
		return
	show_moves(piece)

func move_piece(destination: Node2D) -> void:
	print("destination: ", destination.name)
	var piece = selected_piece
	var dest: Node2D = board.get_piece_at_pos(board.get_board_pos(destination.position))
	if not dest.piece_selected.is_connected(_on_piece_select):
		dest.piece_selected.connect.call_deferred(_on_piece_select)
	if piece.piece_selected.is_connected(_on_piece_select):
		piece.piece_selected.disconnect(_on_piece_select)
	if selected_piece == null or dest == selected_piece:
		return
	dest.type = piece.type
	dest.team = piece.team
	piece.type = piece.PIECE_TYPES.EMPTY
	piece.team = piece.PIECE_TEAM.NEUTRAL
	dest.set_sprite()
	dest.set_team()
	piece.set_sprite()
	piece.set_team()
	delete_dots()
	selected_piece = null

# instantiates and places dots
func show_moves(piece: Node) -> void:
	delete_dots()
	var pos: Vector2 = piece.board_pos
	var direction: Array = piece.directions
	if selected_piece == piece:
		selected_piece = null
		return
	
	selected_piece = piece
	print(selected_piece.name)
	
	if piece.type == piece.PIECE_TYPES.ROOK or piece.type == piece.PIECE_TYPES.BISHOP or piece.type == piece.PIECE_TYPES.QUEEN:
		for dir in direction:
			var new_pos = pos + dir
			while not board.is_outside_board(new_pos):
				var target = board.get_piece_at_pos(new_pos)
				if not target.type == target.PIECE_TYPES.EMPTY:
					if not target.team == piece.team:
						dot().position = board.get_global_pos(new_pos)
					break
				dot().position = board.get_global_pos(new_pos)
				new_pos += dir
	
	elif piece.type == piece.PIECE_TYPES.PAWN:
		for dir in direction:
			var new_pos = pos + dir
			if not board.is_outside_board(new_pos):
				var front = board.get_piece_at_pos(new_pos)
				var front_front = board.get_piece_at_pos(Vector2(new_pos.x, new_pos.y + 1))
				if front and front.type == front.PIECE_TYPES.EMPTY:
					dot().position = board.get_global_pos(new_pos)
				if front_front and front_front.type == front_front.PIECE_TYPES.EMPTY and pos.y == 2:
					dot().position = board.get_global_pos(Vector2(new_pos.x, new_pos.y + 1))
				for side in [-1, 1]:
					var diagonal = Vector2(new_pos.x + side, new_pos.y)
					var target = board.get_piece_at_pos(diagonal)
					if target and target.type != target.PIECE_TYPES.EMPTY and target.team == player_2_team:
						dot().position = board.get_global_pos(diagonal)
	
	elif piece.type == piece.PIECE_TYPES.KNIGHT or piece.type == piece.PIECE_TYPES.KING:
		for dir in direction:
			var new_pos = pos + dir
			if not board.is_outside_board(new_pos):
				var target = board.get_piece_at_pos(new_pos)
				if target.type == target.PIECE_TYPES.EMPTY or target.team != piece.team:
					dot().position = board.get_global_pos(new_pos)
