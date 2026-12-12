extends Node2D

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var board: Node2D = $"../../Chess Board"

signal piece_selected

# board pos refers to the position of the piece using the columns/rows
var board_pos: Vector2

@export var type: PIECE_TYPES
@export var team: PIECE_TEAM
@export var column: int
@export var row: int

var directions: Array

enum PIECE_TYPES {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK,
	EMPTY
}

enum PIECE_TEAM { WHITE, BLACK, NEUTRAL }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	board_pos = Vector2(column, row)
	set_sprite()
	set_team()

func set_sprite() -> void:
	match type:
		# sets piece type depending on enum
		PIECE_TYPES.PAWN:
			sprite.animation = "Pawn"
			directions = [Vector2(0, 1)]
		PIECE_TYPES.KING:
			sprite.animation = "King"
			directions = [Vector2(0, 1), Vector2(1, 1), Vector2(1, 0), Vector2(1, -1), Vector2(0, -1), Vector2(-1, -1), Vector2(-1, 0), Vector2(-1, 1)]
		PIECE_TYPES.QUEEN:
			sprite.animation = "Queen"
			directions = [Vector2(0, 1), Vector2(1, 1), Vector2(1, 0), Vector2(1, -1), Vector2(0, -1), Vector2(-1, -1), Vector2(-1, 0), Vector2(-1, 1)]
		PIECE_TYPES.KNIGHT:
			sprite.animation = "Knight"
			directions = [Vector2(1, 2), Vector2(-1, 2), Vector2(2, 1), Vector2(-2, 1), Vector2(1, -2), Vector2(2, -1), Vector2(-1, -2), Vector2(-2, -1)]
		PIECE_TYPES.BISHOP:
			sprite.animation = "Bishop"
			directions = [Vector2(1, 1), Vector2(1, -1), Vector2(-1, -1), Vector2(-1, 1)]
		PIECE_TYPES.ROOK:
			sprite.animation = "Rook"
			directions = [Vector2(0, 1), Vector2(1, 0), Vector2(0, -1), Vector2(-1, 0)]
		PIECE_TYPES.EMPTY:
			sprite.animation = "Empty"
			directions = []

func set_team() -> void:
		match team:
			# sets piece color to white or black depending on enum
			PIECE_TEAM.WHITE:
				sprite.frame = 0
			PIECE_TEAM.BLACK:
				sprite.frame = 1
			PIECE_TEAM.NEUTRAL:
				sprite.frame = 0

func _on_piece_clicked(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		piece_selected.emit(self)
