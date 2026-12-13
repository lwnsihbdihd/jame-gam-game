extends Node2D


func _ready() -> void:
	#I was hoping this would trigger effects from the signal, but it doesnt -_-
	Global.money = 0
	Global.add_money(300)

func _on_passive_gain_timeout() -> void:
	Global.add_money(20)
	$PassiveGain.start()
