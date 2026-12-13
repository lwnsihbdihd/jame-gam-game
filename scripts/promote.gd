extends Node2D

@export var type: Global.PIECE_TYPES
@onready var sprite: AnimatedSprite2D = $Sprite

signal promote_selected

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_sprite()

func set_sprite() -> void:
	match type:
		# sets piece type depending on enum
		Global.PIECE_TYPES.PAWN:
			sprite.animation = "Pawn"
		Global.PIECE_TYPES.KING:
			sprite.animation = "King"
		Global.PIECE_TYPES.QUEEN:
			sprite.animation = "Queen"
		Global.PIECE_TYPES.KNIGHT:
			sprite.animation = "Knight"
		Global.PIECE_TYPES.BISHOP:
			sprite.animation = "Bishop"
		Global.PIECE_TYPES.ROOK:
			sprite.animation = "Rook"


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		promote_selected.emit(self)
		print("promote option clicked")
