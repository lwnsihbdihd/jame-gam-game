extends StaticBody2D

var plant := Global.PlantType.NONE

#keeping growing because plant might have extra stage like wilted where its worth less
var plant_growing = false
var plant_grown = false
var plot_empty = false

var is_watered = true
var num_water_missed = 0

var is_locked = true
var price = 100

func _ready() -> void:
	plot_empty = true
	$Plant.hide()
	$LockedOverlay.show()
	$LockedOverlay/Price.text = str(price)

func _process(delta: float) -> void:
	if not plant_growing:
		plant = Global.plant_selected
		
		#switches ground texture from dry to wet
	if is_watered:
		$AnimatedSprite2D.frame = 1
	else:
		$AnimatedSprite2D.frame = 0

#Detects when clicked
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_locked:
				_purchase()
				return
				
			if Global.farm_action == "None":
				_plant()
			elif Global.farm_action == "Sell":
				_sell()
			elif Global.farm_action == "Water":
				_water()
			else:
				print("Invalid action selected")

#seperated click actions to make code more readable
func _plant():
	if plot_empty:
		match plant:
			Global.PlantType.CARROT:
				if Global.money >= Global.CARROT_PRICE:
					_start_growing("carrot", $CarrotTimer, Global.CARROT_PRICE)
				else:
					print("Not enough money")
			Global.PlantType.BLUEBERRY:
				if Global.money >= Global.BLUEBERRY_PRICE:
					_start_growing("blueberry", $BlueberryTimer, Global.BLUEBERRY_PRICE)
				else:
					print("Not enough money")
			Global.PlantType.STRAWBERRY:
				if Global.money >= Global.STRAWBERRY_PRICE:
					_start_growing("strawberry", $StrawberryTimer, Global.STRAWBERRY_PRICE)
				else:
					print("Not enough money")
			Global.PlantType.PUMPKIN:
				if Global.money >= Global.PUMPKIN_PRICE:
					_start_growing("pumpkin", $PumkinTimer, Global.PUMPKIN_PRICE)
				else:
					print("Not enough money")
			_:
				print("Invalid value selected")
	else:
		print("Plot is occupied")


func _start_growing(anim_name: String, timer: Timer, cost: int) -> void:
	plant_growing = true
	plant_grown = false
	plot_empty = false
	$Plant.show()
	timer.start()
	$Plant.animation = anim_name
	$Plant.frame = 0
	Global.money -= cost

func _sell():
	if plot_empty:
		return
	
	var money_debuff = (10 - float(num_water_missed))/10
	if money_debuff < 0:
		money_debuff = 0
	
	if plant_grown == true:
		
		match plant:
			Global.PlantType.CARROT:
				Global.money += int(Global.CARROT_SELL * money_debuff)
				$CarrotTimer.stop()
			Global.PlantType.BLUEBERRY:
				Global.money += int(Global.BLUEBERRY_SELL * money_debuff)
				$BlueberryTimer.stop()
			Global.PlantType.STRAWBERRY: 
				Global.money += int(Global.STRAWBERRY_SELL * money_debuff)
				$StrawberryTimer.stop()
			Global.PlantType.PUMPKIN: 
				Global.money += int(Global.PUMPKIN_SELL * money_debuff)
				$PumkinTimer.stop()
			_:
				print("Invalid plant")
		$SellParticle.restart()
		print(num_water_missed)
		$Plant.hide()
		plot_empty = true
		num_water_missed = 0
	else:
		print("You harvested to early for anything")


func _water():
	is_watered = true

func _purchase():
	if not is_locked:
		return
	
	if Global.money >= price:
		Global.money -= price
		$LockedOverlay.hide()
		is_locked = false
	else:
		print("You do not have enough money")


#These cause the plants to grow when timers finish
	print("Leek timeout")
	var strawberry_plant = $Plant
	if strawberry_plant.frame <= 4:
		if is_watered:
			strawberry_plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$StrawberryTimer.start()
	elif strawberry_plant.frame == 5:
		plant_grown = true
		plant_growing = false


func _on_carrot_timer_timeout() -> void:
	print("Carrot timeout")
	if $Plant.frame <= 2:
		if is_watered:
			$Plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$CarrotTimer.start()
	elif $Plant.frame == 1:
		plant_grown = true
		plant_growing = false


func _on_blueberry_timer_timeout() -> void:
	print("Blueberry timeout")
	if $Plant.frame <= 1:
		if is_watered:
			$Plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$BlueberryTimer.start()
	elif $Plant.frame == 2:
		plant_grown = true
		plant_growing = false


func _on_strawberry_timer_timeout() -> void:
	print("Strawberry timeout")
	if $Plant.frame <= 1:
		if is_watered:
			$Plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$StrawberryTimer.start()
	elif $Plant.frame == 2:
		plant_grown = true
		plant_growing = false


func _on_pumkin_timer_timeout() -> void:
	print("Pumpkin timeout")
	if $Plant.frame <= 1:
		if is_watered:
			$Plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$PumkinTimer.start()
	elif $Plant.frame == 2:
		plant_grown = true
		plant_growing = false
