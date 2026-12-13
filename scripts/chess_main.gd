extends Node

@onready var board: Node2D = $"Chess Board"
@onready var squares: Node2D = $Squares
@onready var dots: Node2D = %Dots

@onready var game_over_screen: Control = self.get_parent().get_node("Game Over")
@onready var game_over_text := game_over_screen.get_node("Label")

@onready var shop: Control = self.get_parent().get_node("Shop")
@onready var shop_windows: Array = shop.get_node("ScrollContainer/VBoxContainer").get_children()
var selected_shop_item
var is_placing_piece: bool = false

var selected_piece: Node2D
var can_castle_king_side: bool = true
var can_castle_queen_side: bool = true
var promoted_piece: Node2D
var is_promoting: bool

var player_team
var player_2_team
var player_2_type

var is_ai_thinking: bool
var moved_team
var current_turn: Global.PIECE_TEAM

var game_over: bool = false
var winner

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player_team = Global.player_team
	player_2_team = Global.player_2_team
	player_2_type = Global.player_2_type
	
	current_turn = player_team
	
	$PlayerTimer.start()
	_connect_pieces()
	_connect_shop_windows()
	for square in squares.get_children():
		if square.type == Global.PIECE_TYPES.EMPTY:
			square.empty_selected.connect(place_piece)

func _connect_shop_windows() -> void:
	for item in shop_windows:
		print(item)
		item.shop_item_selected.connect(_on_shop_select)

func _on_shop_select(item) -> void:
	delete_dots()
	selected_piece = null
	selected_shop_item = item
	is_placing_piece = true

func place_piece(square: Node2D) -> void:
	if not is_placing_piece or selected_shop_item == null or game_over or is_ai_thinking or is_promoting or not square.type == Global.PIECE_TYPES.EMPTY or Global.money < selected_shop_item.price:
		return
	print(square.board_pos.y)
	if square.board_pos.y >= 4:
		return
	Global.remove_money(selected_shop_item.price)
	square.type = selected_shop_item.type
	square.team = player_team
	square.set_sprite()
	square.set_team()
	if not square.is_connected("piece_selected", _on_piece_select):
		square.piece_selected.connect(_on_piece_select)
	is_placing_piece = false
	selected_shop_item = null
	

func dot() -> Node2D:
	var dot_node = load("res://scenes/dot.tscn").instantiate()
	dots.add_child(dot_node)
	dot_node.dot_clicked.connect(move_piece)
	dot_node.z_index = 100
	return dot_node

func _show_promote(piece: Node2D) -> void:
	if game_over:
		return
	is_promoting = true
	var promote_interface = load("res://scenes/promotion_selection.tscn").instantiate()
	add_child(promote_interface)
	promote_interface.name = "Promote Interface"
	for i in promote_interface.get_children():
		if i.name == "Panel":
			continue
		i.promote_selected.connect(promote)
	promote_interface.position = Vector2(piece.position.x, piece.position.y - 24)

func promote(selection: Node2D) -> void:
	var piece = promoted_piece
	self.get_node("Promote Interface").queue_free()
	piece.type = selection.type
	piece.set_sprite()
	piece.set_team()
	promoted_piece = null
	selected_piece = null
	is_promoting = false

	if not game_over:
		_switch_turn()
		self.get_node("Promote Interface").queue_free()


func delete_dots() -> void:
	for d in dots.get_children():
		dots.remove_child(d)
		d.queue_free()

func _connect_pieces() -> void:
	for square in squares.get_children():
		if not square.type == Global.PIECE_TYPES.EMPTY and square.team == player_team:
			square.piece_selected.connect(_on_piece_select)

func _on_piece_select(piece: Node) -> void:
	if is_ai_thinking or is_promoting or game_over:
		return
	if piece.type == Global.PIECE_TYPES.EMPTY:
		return
	if piece.team != current_turn:
		return
	selected_shop_item = null
	is_placing_piece = false
	show_moves(piece)

func ai_move() -> void:
	if is_promoting or game_over:
		return
	var moved: bool = false
	is_ai_thinking = true
	await get_tree().create_timer(randf_range(1, 5)).timeout
	if is_promoting or game_over:
		is_ai_thinking = false
		return
	var pieces: Array = []
	for square in squares.get_children():
		if square.type != Global.PIECE_TYPES.EMPTY and square.team == player_2_team:
			pieces.append(square)
	pieces.shuffle()
	for piece in pieces:
		selected_piece = null
		show_moves(piece)
		var options: Array = dots.get_children()
		if options.is_empty():
			continue
		move_piece(options.pick_random())
		moved = true
		break
	if not moved:
		delete_dots()
		selected_piece = null
	is_ai_thinking = false
	if current_turn == player_2_team:
		_switch_turn()

func move_piece(destination: Node2D) -> void:
	var piece = selected_piece
	var dest: Node2D = board.get_piece_at_pos(board.get_board_pos(destination.position))
	
	if selected_piece == null or dest == selected_piece or game_over:
		return
	if piece.team == player_team:
		if not dest.piece_selected.is_connected(_on_piece_select):
			dest.piece_selected.connect.call_deferred(_on_piece_select)
	elif dest.piece_selected.is_connected(_on_piece_select):
		dest.piece_selected.disconnect(_on_piece_select)
	
	moved_team = piece.team
	var was_pawn = piece.type == Global.PIECE_TYPES.PAWN

	if piece.type == Global.PIECE_TYPES.KING and piece.team == player_team:
		can_castle_king_side = false
		can_castle_queen_side = false
		var distance = dest.board_pos.x - piece.board_pos.x
		if abs(distance) == 2:
			var row = piece.board_pos.y
			var rook_from = board.get_piece_at_pos(Vector2(8 if distance > 0 else 1, row))
			var rook_to = board.get_piece_at_pos(Vector2(piece.board_pos.x + sign(distance), row))
			rook_to.type = rook_from.type
			rook_to.team = rook_from.team
			rook_from.type = Global.PIECE_TYPES.EMPTY
			rook_from.team = Global.PIECE_TEAM.NEUTRAL
			rook_to.set_sprite(); rook_to.set_team()
			rook_from.set_sprite(); rook_from.set_team()
			if not rook_to.is_connected("piece_selected", _on_piece_select):
				rook_to.piece_selected.connect.call_deferred(_on_piece_select)
			rook_from.piece_selected.disconnect(_on_piece_select)
			if not rook_from.is_connected("empty_selected", place_piece):
				rook_from.empty_selected.connect.call_deferred(place_piece)
	if piece.type == Global.PIECE_TYPES.ROOK and piece.team == player_team and piece.board_pos.y == 1:
		if piece.board_pos == Vector2(8, piece.board_pos.y):
			can_castle_king_side = false
		elif piece.board_pos == Vector2(1, piece.board_pos.y):
			can_castle_queen_side = false
	if dest.type == Global.PIECE_TYPES.KING:
		if dest.team == player_team:
			game_over = true
			game_over_screen.visible = true
			game_over_text.text = "You Lost..."
		if not dest.team == player_team:
			game_over_screen.visible = true
			game_over = true
			game_over_text.text = "You Won!"
	dest.type = piece.type
	dest.team = piece.team
	piece.type = Global.PIECE_TYPES.EMPTY
	piece.team = Global.PIECE_TEAM.NEUTRAL
	var promoting: bool = was_pawn and moved_team == player_team and dest.board_pos.y == 8
	if promoting and not game_over:
		promoted_piece = dest
		_show_promote(dest)
	if not piece.is_connected("empty_selected", place_piece):
		piece.empty_selected.connect(place_piece)
	if was_pawn and not moved_team == player_team and dest.board_pos.y == 1:
		dest.type = Global.PIECE_TYPES.QUEEN
	dest.set_sprite()
	dest.set_team()
	piece.set_sprite()
	piece.set_team()
	
	delete_dots()
	selected_piece = null

	if moved_team == player_team and not promoting and not game_over:
		_switch_turn()

func _is_path_clear(pos: Vector2, offset: Array) -> bool:
	for i in offset:
		var square = board.get_piece_at_pos(Vector2(pos.x + i, pos.y))
		if square == null or not square.type == Global.PIECE_TYPES.EMPTY:
			return false
	return true

func _has_rook(pos: Vector2) -> bool:
	var piece = board.get_piece_at_pos(pos)
	return piece.type == Global.PIECE_TYPES.ROOK and piece.team == player_team

func _switch_turn():
	if current_turn == player_team:
		current_turn = player_2_team
		$PlayerTimer.stop()
		if player_2_type == Global.PLAYER_2_TYPE.AI:
			ai_move()
	else:
		current_turn = player_team
		$PlayerTimer.start()

# instantiates and places dots based on selected piece
func show_moves(piece: Node) -> void:
	delete_dots()
	var pos: Vector2 = piece.board_pos
	var direction: Array = piece.directions
	if selected_piece == piece:
		selected_piece = null
		return
	
	
	
	selected_piece = piece
	if piece.type == Global.PIECE_TYPES.ROOK or piece.type == Global.PIECE_TYPES.BISHOP or piece.type == Global.PIECE_TYPES.QUEEN:
		for dir in direction:
			var new_pos = pos + dir
			while not board.is_outside_board(new_pos):
				var target = board.get_piece_at_pos(new_pos)
				if not target.type == Global.PIECE_TYPES.EMPTY:
					if not target.team == piece.team:
						dot().position = board.get_global_pos(new_pos)
					break
				dot().position = board.get_global_pos(new_pos)
				new_pos += dir
	
	elif piece.type == Global.PIECE_TYPES.PAWN:
		var is_player = piece.team == player_team
		var step = 1 if is_player else -1
		var pawn_start_row = 2 if is_player else 7
		var one = Vector2(pos.x, pos.y + step)
		var two = Vector2(pos.x, pos.y + 2 * step)
		
		if not board.is_outside_board(one):
			var front = board.get_piece_at_pos(one)
			if front and front.type == Global.PIECE_TYPES.EMPTY:
				dot().position = board.get_global_pos(one)
				# double step only if the square in front is also empty
				if pos.y == pawn_start_row:
					var front_front = board.get_piece_at_pos(two)
					if front_front and front_front.type == Global.PIECE_TYPES.EMPTY:
						dot().position = board.get_global_pos(two)
			
			for side in [-1, 1]:
				var diagonal = Vector2(pos.x + side, pos.y + step)
				if board.is_outside_board(diagonal):
					continue
				
				var target = board.get_piece_at_pos(diagonal)
				if target and target.type != Global.PIECE_TYPES.EMPTY and target.team != piece.team:
					dot().position = board.get_global_pos(diagonal)
	
	elif piece.type == Global.PIECE_TYPES.KNIGHT or piece.type == Global.PIECE_TYPES.KING:
		for dir in direction:
			var new_pos = pos + dir
			
			if not board.is_outside_board(new_pos):
				var target = board.get_piece_at_pos(new_pos)
				if target.type == Global.PIECE_TYPES.EMPTY or target.team != piece.team:
					dot().position = board.get_global_pos(new_pos)
		
		if piece.type == Global.PIECE_TYPES.KING and piece.team == player_team:
			if can_castle_king_side and _is_path_clear(pos, [1, 2]) and _has_rook(Vector2(8, pos.y)):
				dot().position = board.get_global_pos(Vector2(pos.x + 2, pos.y))
			
			if can_castle_queen_side and _is_path_clear(pos, [-1, -2, -3]) and _has_rook(Vector2(1, pos.y)):
				dot().position = board.get_global_pos(Vector2(pos.x - 2, pos.y))


func _on_player_timer_timeout() -> void:
	if current_turn != player_team:
		return
	
	delete_dots()
	selected_piece = null
	_switch_turn()
