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

var plant_selected := PlantType.NONE



var farm_action = "None"

const LEEK_PRICE = 100
const LEEK_SELL = 150

const ONION_PRICE = 100
const ONION_SELL = 150

const STRAWBERRY_PRICE = 100
const STRAWBERRY_SELL = 150
