extends Button

@export var piece_type: Global.PIECE_TYPES

var price

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	match piece_type:
		Global.PIECE_TYPES.PAWN:
			$Sprite2D.texture = load("res://assets/images/chess/White_Pawn.png")
			price = Global.PAWN_PRICE
		Global.PIECE_TYPES.KNIGHT:
			$Sprite2D.texture = load("res://assets/images/chess/White_Knight.png")
			price = Global.KIGHT_PRICE
		Global.PIECE_TYPES.BISHOP:
			$Sprite2D.texture = load("res://assets/images/chess/White_Bishop.png")
			price = Global.BISHOP_PRICE
		Global.PIECE_TYPES.ROOK:
			$Sprite2D.texture = load("res://assets/images/chess/White_Rook_1.png")
			price = Global.ROOK_PRICE
		Global.PIECE_TYPES.QUEEN:
			$Sprite2D.texture = load("res://assets/images/chess/queen_white.png")
			price = Global.QUEEN_PRICE
		Global.PIECE_TYPES.KING:
			$Sprite2D.texture = load("res://assets/images/chess/king_white.png")
			price = Global.KING_PRICE
		_:
			print("Invalid piece type")
			$Sprite2D.texture = load("res://icon.svg")
			price = 0
	
	$Label.text = str(price)
