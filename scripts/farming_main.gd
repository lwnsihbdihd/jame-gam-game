extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.money = 300


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_passive_gain_timeout() -> void:
	Global.add_money(20)
	$PassiveGain.start()
