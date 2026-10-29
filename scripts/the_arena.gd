extends Node2D

var spawnCounter = 0


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if SwordPickup.swordPickedUp and !SwordPickup.swordEQ:
		$swordDraw.play()
		SwordPickup.swordEQ = true
#WIP system for opening time passed check for spawning
	#if spawnCounter < 400:
		#spawnCounter += 1
	#if spawnCounter >= 400:
		#spawnCounter = 0
	#else:
		#pass
