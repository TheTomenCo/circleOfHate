extends Node2D

var spawnCounter = 0


func _ready() -> void:
	GlobalBoard.pickupGenPos = $pickupGenerator.global_position


func _process(delta: float) -> void:
	if SwordPickup.swordPickedUp and !SwordPickup.swordEQ:
		$swordDraw.play()
		SwordPickup.swordEQ = true
