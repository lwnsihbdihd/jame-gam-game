extends Node

var money = 0

signal farm_action_changed(new_action:String)


#Global storage on farming states
enum PlantType {
	NONE,
	CARROT,
	BLUEBERRY,
	STRAWBERRY,
	PUMPKIN,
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

func set_farm_action(new_action):
	if farm_action == new_action:
		return
		
	farm_action = new_action
	farm_action_changed.emit(farm_action)
