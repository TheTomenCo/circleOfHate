extends Node2D

#GOAL:
#create an AI that creats pickup nodes inside of the area2D range-
#-based on a list of conditions, and disapearing with different ones
enum States {idle, contestedSpawning, closeSpawning, safeSpawning}
var state: States = States.idle
var recentWeaponChangeTime = 200
<<<<<<< Updated upstream
=======
var swordAdded = false
var bowAdded = false
var maceAdded = false
<<<<<<< Updated upstream
>>>>>>> Stashed changes
=======
>>>>>>> Stashed changes
@onready var bow = preload("res://assets/scenes/weapons/pickup-version/bowPickup.tscn")
@onready var mace = preload("res://assets/scenes/weapons/pickup-version/macePickup.tscn")
@onready var sword = preload("res://assets/scenes/weapons/pickup-version/swordPickup.tscn") 
@onready var sPickup = sword.instantiate()
@onready var mPickup = mace.instantiate()
@onready var bPickup = bow.instantiate()

func _process(delta: float) -> void:
	GlobalBoard.contestedPoint = (GlobalBoard.playerPos + GlobalBoard.closestEnemyPos) / 2
	
	if GlobalBoard.recentPickUp == true:
		if GlobalBoard.i < recentWeaponChangeTime:
			GlobalBoard.i += 1
		if GlobalBoard.i >= recentWeaponChangeTime:
			GlobalBoard.i = 0
			GlobalBoard.recentPickUp = false
<<<<<<< Updated upstream
<<<<<<< Updated upstream
	if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and GlobalBoard.playerSafe and !SwordPickup.swordPickedUp:
		SwordPickup.swordPickedUp = true
		add_child(sPickup)
=======
=======
>>>>>>> Stashed changes

	if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and GlobalBoard.playerSafe and !swordAdded:
		addSword()
		print_debug("sword spawned")
	if $spawnTimer.time_left == 0 and GlobalBoard.playerVerySafe and !bowAdded:
		addBow()
		print_debug("bow spawned")
	if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and !GlobalBoard.playerSafe and !maceAdded:
		addMace()
		print_debug("mace spawned")
	#state set
	if GlobalBoard.enemyClose:# and (noWeaponsEQ):
		state = States.contestedSpawning
	#states
	if state == States.contestedSpawning:
		GlobalBoard.pickupGenPos = GlobalBoard.contestedPoint
<<<<<<< Updated upstream
>>>>>>> Stashed changes
=======
>>>>>>> Stashed changes
	
	#TEST list - un-comment to verify outputs
	#print_debug(GlobalBoard.recentPickUp)
	#print_debug($spawnTimer.time_left)
	#print_debug(GlobalBoard.i)
	#print_debug(state)
	#print_debug(contestedPoint)

#func set_state(new_state: int) -> void:
	#var previous_state := state
	#state = new_state
	## You can check both the previous and the new state to determine what to do when the state changes. This checks the previous state.
	#if previous_state == States.idle:
		#pass
	#if GlobalBoard.enemyClose:# and (noWeaponsEQ):
		#state = States.contestedSpawning
	##new state check
	#if state == States.contestedSpawning:
		#$".".global_position = GlobalBoard.contestedPoint
	#if state == States.closeSpawning:
		#pass
	#if state == States.safeSpawning:
		#pass

#states
#semi-far spawn
func addSword():
		add_child(sPickup)
		swordAdded = true
#far-out spawn
func addBow():
		add_child(bPickup)
		bowAdded = true
#close range panic spawn
func addMace():
		add_child(mPickup)
		maceAdded = true
