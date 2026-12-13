extends Button

@export var type: Global.PIECE_TYPES

signal shop_item_selected

var price
var style = StyleBoxFlat.new()

func _ready() -> void:
	Global.money_changed.connect(_on_money_changed)
	add_theme_stylebox_override("normal", style)
	
	match type:
		Global.PIECE_TYPES.PAWN:
			$Sprite2D.texture = load("res://assets/images/chess/White_Pawn.png")
			price = Global.PAWN_PRICE
		Global.PIECE_TYPES.KNIGHT:
			$Sprite2D.texture = load("res://assets/images/chess/White_Knight.png")
			price = Global.KNIGHT_PRICE
		Global.PIECE_TYPES.BISHOP:
			$Sprite2D.texture = load("res://assets/images/chess/White_Bishop.png")
			price = Global.BISHOP_PRICE
		Global.PIECE_TYPES.ROOK:
			$Sprite2D.texture = load("res://assets/images/chess/White_Rook_1.png")
			price = Global.ROOK_PRICE
		Global.PIECE_TYPES.QUEEN:
			$Sprite2D.texture = load("res://assets/images/chess/White_Queen.png")
			price = Global.QUEEN_PRICE
		Global.PIECE_TYPES.KING:
			$Sprite2D.texture = load("res://assets/images/chess/White_King.png")
			price = Global.KING_PRICE
			$Sprite2D.scale = Vector2.ONE*2.66666
		_:
			print("Invalid piece type")
			$Sprite2D.texture = load("res://icon.svg")
			price = 0
	
	$Label.text = str(price)

func _on_money_changed(_new_money):
	if price > Global.money:
		style.bg_color = Color.WEB_MAROON
		self.disabled = true
	else:
		style.bg_color = Color.from_hsv(0.1, 0.1, 0.1, 0.6)
		self.disabled = false


func _on_pressed() -> void:
	shop_item_selected.emit(self)
