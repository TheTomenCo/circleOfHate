extends Node

# Allows us to use things such as velocity for CharacterBody2D while extending node above. Also-
# - good for creating unique swordsman reference per enemy. GlobalBoard would make it one swordsman
@onready var swordsman: CharacterBody2D = $"../.."

# Sends out a signal when called finished. The signal data is "next_state" which is a string.
signal finished(next_state: String)

# This just runs every tick (delta frame).
func update(delta: float) -> void:
	pass

# This runs the physics engine every tick (delta frame).
func physics_update(delta: float) -> void:
	
	# Creates a target for the enemy 
	var target = GlobalBoard.player.global_position
	
	# If the distance to target is greater than 1
	if swordsman.global_position.distance_to(target) > 1:
		
		# Creates a variable called "direction" which gets the location of target in reference to-
		# - the swordsman. We put this variable here to only get it when its needed.
		var direction = swordsman.global_position.direction_to(target)
		
		# Now we set the velocity to direction multiplied by speed
		swordsman.velocity = direction * GlobalBoard.speed
		
		# This just moves the CharacterBody2D with velocity.
		swordsman.move_and_slide()
		
		# PICKUP SAFE LOGIC FOR JOAN
		if swordsman.global_position.distance_to(GlobalBoard.player_pos) < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
			
		if GlobalBoard.closestEnemyDistance < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
			
		if GlobalBoard.closestEnemyDistance < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
		elif (GlobalBoard.closestEnemyDistance > GlobalBoard.playerSafeDistance) and (GlobalBoard.closestEnemyDistance < GlobalBoard.enemyCloseDistance):
			GlobalBoard.enemyClose = true
		else:
			GlobalBoard.playerSafe = true
			GlobalBoard.enemyClose = false
			
		if GlobalBoard.closestEnemyDistance > GlobalBoard.playerVerySafeDistance:
			GlobalBoard.playerVerySafe = true
		else:
			GlobalBoard.playerVerySafe = false
	
# Here we create an enter function which takes a String variable called "previous_state_path"
func enter(previous_state_path: String) -> void:
	pass

func exit() -> void:
	pass
