extends Node2D

var spawnCounter = 0


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if SwordPickup.swordPickedUp and !SwordPickup.swordEQ:
		$swordDraw.play()
		SwordPickup.swordEQ = true
