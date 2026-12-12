extends Node

var money = 0




#Constant values for farming game
#Global storage on farming states
#var plant_selected = 1
enum PlantType {
	NONE,
	CARROT,
	BLUEBERRY,
	STRAWBERRY,
	PUMPKIN,
}

enum PIECE_TYPES {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK,
	EMPTY
}

var plant_selected := PlantType.NONE



var farm_action = "None"

const CARROT_PRICE = 100
const CARROT_SELL = 150

const BLUEBERRY_PRICE = 100
const BLUEBERRY_SELL = 150

const STRAWBERRY_PRICE = 100
const STRAWBERRY_SELL = 150

const PUMPKIN_PRICE = 100
const PUMPKIN_SELL = 150

const PAWN_PRICE = 200
const KIGHT_PRICE = 500
const ROOK_PRICE = 750
const BISHOP_PRICE = 500
const QUEEN_PRICE = 2000
const KING_PRICE = 5000
