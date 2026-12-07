extends StaticBody2D

var plant = Global.plant_selected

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
		if plant == 1:
			if Global.money >= Global.LEEK_PRICE:
				plant_growing = true
				plot_empty = false
				$Plant.show()
				$LeekTimer.start()
				$Plant.animation = "leek"
				$Plant.frame = 0
				Global.money -= Global.LEEK_PRICE
			else:
				print("Not enough money")
		if plant == 2:
			if Global.money >= Global.ONION_PRICE:
				plant_growing = true
				plot_empty = false
				$Plant.show()
				$OnionTimer.start()
				$Plant.animation = "onion"
				$Plant.frame = 0
				Global.money -= Global.ONION_PRICE
			else:
				print("Not enough money")
		if plant == 3:
			if Global.money >= Global.STRAWBERRY_PRICE:
				plant_growing = true
				plot_empty = false
				$Plant.show()
				$StrawberryTimer.start()
				$Plant.animation = "strawberry"
				$Plant.frame = 0
				Global.money -= Global.STRAWBERRY_PRICE
			else:
				print("Not enough money")
	else:
		print("Plot is occupied")

func _sell():
	if plot_empty:
		return
	
	var plant_frames = $Plant
	
	if plant_grown == true:
		if plant == 1:
			Global.money += Global.LEEK_SELL
		if plant == 2:
			Global.money += Global.ONION_SELL
		if plant == 3:
			Global.money += Global.STRAWBERRY_SELL
	elif plant_grown == true and plant.frames >= 3:
		if plant_frames.frame == 1:
			Global.money += Global.LEEK_SELL/2
		if plant_frames.frame == 2:
			Global.money += Global.ONION_SELL/2
		if plant_frames.frame == 3:
			Global.money += Global.STRAWBERRY_SELL/2
	else:
		print("You harvested to early for anything")
	$Plant.hide()
	plot_empty = true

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
func _on_leek_timer_timeout() -> void:
	print("Leek timeout")
	var leek_plant = $Plant
	if leek_plant.frame <= 4:
		if is_watered:
			leek_plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$LeekTimer.start()
	elif leek_plant.frame == 5:
		plant_grown = true
		plant_growing = false

func _on_onion_timer_timeout() -> void:
	print("Leek timeout")
	var onion_plant = $Plant
	if onion_plant.frame <= 4:
		if is_watered:
			onion_plant.frame += 1
			is_watered = false
		else:
			num_water_missed += 1
		$OnionTimer.start()
	elif onion_plant.frame == 5:
		plant_grown = true
		plant_growing = false

func _on_strawberry_timer_timeout() -> void:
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
