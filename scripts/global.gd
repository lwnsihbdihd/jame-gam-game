extends Node

enum PIECE_TYPES {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK,
	EMPTY
}

# not used for now
enum PROMOTION_OPTIONS {
	PAWN,
	KING,
	QUEEN,
	KNIGHT,
	BISHOP,
	ROOK
}

enum PIECE_TEAM { WHITE, BLACK, NEUTRAL }

enum PLAYER_TEAM { WHITE, BLACK }
var player_team = PLAYER_TEAM.WHITE

enum PLAYER_2_TEAM { WHITE, BLACK }
var player_2_team = PLAYER_2_TEAM.BLACK

enum PLAYER_2_TYPE { HUMAN, AI }
var player_2_type = PLAYER_2_TYPE.AI
var money = 0

signal farm_action_changed(new_action:String)

signal money_changed(new_amount:int)

signal plant_selected_changed(new_plant: PlantType)

#Global storage on farming states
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

func set_farm_action(new_action):
	if farm_action == new_action:
		return
		
	farm_action = new_action
	farm_action_changed.emit(farm_action)

func add_money(amount:int):
	money += amount
	money_changed.emit(money)

func remove_money(amount:int):
	if money < amount:
		return
	
	money -= amount
	money_changed.emit(money)

func set_plant_selected(new_plant: PlantType):
	if new_plant == plant_selected:
		return
	
	plant_selected = new_plant
	plant_selected_changed.emit(plant_selected)
