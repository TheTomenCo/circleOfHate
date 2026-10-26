extends Node2D

var swordEQ = false

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if SwordPickup.swordPickedUp and !swordEQ:
		$swordDraw.play()
		swordEQ = true
