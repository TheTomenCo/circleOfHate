extends Node2D

#GOAL:
#create an AI that creats pickup nodes inside of the area2D range-
#-based on a list of conditions, and disapearing with different ones
var recentWeaponChangeTime = 200
@onready var bow = preload("res://assets/scenes/weapons/pickup-version/bowPickup.tscn")
@onready var mace = preload("res://assets/scenes/weapons/pickup-version/macePickup.tscn")
@onready var sword = preload("res://assets/scenes/weapons/pickup-version/swordPickup.tscn") 
@onready var sPickup = sword.instantiate()
@onready var mPickup = mace.instantiate()
@onready var bPickup = bow.instantiate()

func _process(delta: float) -> void:
	if GlobalBoard.recentPickUp == true:
		if GlobalBoard.i < recentWeaponChangeTime:
			GlobalBoard.i += 1
		if GlobalBoard.i >= recentWeaponChangeTime:
			GlobalBoard.i = 0
			GlobalBoard.recentPickUp = false
	if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and GlobalBoard.playerSafe and !SwordPickup.swordPickedUp:
		SwordPickup.swordPickedUp = true
		add_child(sPickup)
	
	#TEST list - un-comment to verify outputs
	#print_debug(GlobalBoard.recentPickUp)
	#print_debug($spawnTimer.time_left)
	#print_debug(GlobalBoard.i)
