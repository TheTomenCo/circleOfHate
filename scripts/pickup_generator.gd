class_name pickupGen extends Node2D

@export var pickupGenerator: Node2D
@export var player: CharacterBody2D
@export var closestEnemy: CharacterBody2D

#GOAL:
#create an AI that creats pickup nodes inside of the area2D range-
#-based on a list of conditions, and disapearing with different ones

#switched to node based FSM
#enum States {idle, contestedSpawning, closeSpawning, safeSpawning}
#var state: States = States.idle

var recentWeaponChangeTime = 200
var swordAdded = false
var bowAdded = false
var maceAdded = false
@onready var spawnPoint
@onready var bow = preload("res://assets/scenes/weapons/pickup-version/bowPickup.tscn")
@onready var mace = preload("res://assets/scenes/weapons/pickup-version/macePickup.tscn")
@onready var sword = preload("res://assets/scenes/weapons/pickup-version/swordPickup.tscn") 
@onready var sPickup = sword.instantiate()
@onready var mPickup = mace.instantiate()
@onready var bPickup = bow.instantiate()

func _process(delta: float) -> void:
	pass
	#logic chaged to fit inside of node based FSM
	#GlobalBoard.contestedPoint = (GlobalBoard.playerPos + GlobalBoard.closestEnemyPos) / 2
	#
	#if GlobalBoard.recentPickUp == true:
		#if GlobalBoard.i < recentWeaponChangeTime:
			#GlobalBoard.i += 1
		#if GlobalBoard.i >= recentWeaponChangeTime:
			#GlobalBoard.i = 0
			#GlobalBoard.recentPickUp = false
	
	#if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and GlobalBoard.playerSafe and !swordAdded:
		#addSword()
		#print_debug("sword spawned")
	#if $spawnTimer.time_left == 0 and GlobalBoard.playerVerySafe and !bowAdded:
		#addBow()
		#print_debug("bow spawned")
	#if $spawnTimer.time_left == 0 and !GlobalBoard.recentPickUp and !GlobalBoard.playerSafe and !maceAdded:
		#addMace()
		#print_debug("mace spawned")
	#GlobalBoard.contestedPoint = (GlobalBoard.player_pos + GlobalBoard.closestEnemyPos) / 2

  
#changed to node based FSM
  #state set
	#if GlobalBoard.enemyClose:# and (noWeaponsEQ):
		#state = States.contestedSpawning
	##states
	#if state == States.contestedSpawning:
		#GlobalBoard.pickupGenPos = GlobalBoard.contestedPoint

	#TEST list - un-comment to verify outputs
	#print_debug(GlobalBoard.recentPickUp)
	#print_debug($spawnTimer.time_left)
	#print_debug(GlobalBoard.i)
	#print_debug(state)
	#print_debug(contestedPoint)




#semi-far spawn
func addSword():
		add_child(sPickup)
		sPickup.global_position = spawnPoint
		swordAdded = true
		$spawnTimer.start()
#far-out spawn
func addBow():
		add_child(bPickup)
		bPickup.global_position = spawnPoint
		bowAdded = true
		$spawnTimer.start()
#close range panic spawn
func addMace():
		add_child(mPickup)
		mPickup.global_position = spawnPoint
		maceAdded = true
		$spawnTimer.start()


func _on_spawn_timer_timeout() -> void:
	spawnPoint = $".".global_position
	print_debug(spawnPoint)
	$spawnCooldown.start()


func _on_spawn_cooldown_timeout() -> void:
	$spawnTimer.start()
