extends Node2D

@onready var sprite: AnimatedSprite2D = $Sprite

var piece_position: Vector2

@export var type: piece_type
@export var team: piece_team

enum piece_type {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK
}

enum piece_team { WHITE, BLACK }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match type:
		# sets piece type depending on enum
		piece_type.PAWN:
			sprite.animation = "Pawn"
		piece_type.KING:
			sprite.animation = "King"
		piece_type.QUEEN:
			sprite.animation = "Queen"
		piece_type.KNIGHT:
			sprite.animation = "Knight"
		piece_type.BISHOP:
			sprite.animation = "Bishop"
		piece_type.ROOK:
			sprite.animation = "Rook"
	
	match team:
		# sets piece color to white or black depending on enum
		piece_team.WHITE:
			sprite.frame = 0
		piece_team.BLACK:
			sprite.frame = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
