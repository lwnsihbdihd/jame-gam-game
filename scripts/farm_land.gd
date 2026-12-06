extends StaticBody2D

var plant = Global.plant_selected
var plant_growing = false
var plant_grown = false

func _ready() -> void:
	$Plant.hide()

func _process(delta: float) -> void:
	if not plant_growing:
		plant = Global.plant_selected

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			_click_action()

#seperated click actios to make code more readable
func _click_action():
	if not plant_growing:
		if plant != 0:
			plant_growing = true
			$Plant.show()
		if plant == 1:
			$LeekTimer.start()
			$Plant.animation = "leek"
			$Plant.frame = 0
		if plant == 2:
			$OnionTimer.start()
			$Plant.animation = "onion"
			$Plant.frame = 0
		if plant == 3:
			$StrawberryTimer.start()
			$Plant.animation = "strawberry"
			$Plant.frame = 0
	else:
		print("Plot is occupied")


func _on_leek_timer_timeout() -> void:
	print("Leek timeout")
	var leek_plant = $Plant
	if leek_plant.frame <= 5:
		leek_plant.frame += 1
		$LeekTimer.start()
	elif leek_plant == 6:
		plant_grown = true
		plant_growing = false


func _on_onion_timer_timeout() -> void:
	print("Leek timeout")
	var onion_plant = $Plant
	if onion_plant.frame <= 5:
		onion_plant.frame += 1
		$OnionTimer.start()
	elif onion_plant == 6:
		plant_grown = true
		plant_growing = false

func _on_strawberry_timer_timeout() -> void:
	print("Leek timeout")
	var strawberry_plant = $Plant
	if strawberry_plant.frame <= 5:
		strawberry_plant.frame += 1
		$StrawberryTimer.start()
	elif strawberry_plant == 6:
		plant_grown = true
		plant_growing = false
