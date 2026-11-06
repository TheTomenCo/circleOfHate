extends CharacterBody2D
const speed = 100

func _ready() -> void:
	GlobalBoard.closestEnemyPos = $".".global_position

func _physics_process(delta: float) -> void:
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()
	GlobalBoard.closestEnemyDistance = $".".global_position.distance_to(player_pos)
	GlobalBoard.closestEnemyPos = $".".global_position

	if global_position.distance_to(player_pos) > 1:
		velocity = direction * speed
<<<<<<< Updated upstream
<<<<<<< Updated upstream
		if global_position.distance_to(player_pos) < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = true
		else:
			GlobalBoard.playerSafe = false
=======
		if GlobalBoard.closestEnemyDistance < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
=======
		if GlobalBoard.closestEnemyDistance < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
>>>>>>> Stashed changes
		elif (GlobalBoard.closestEnemyDistance > GlobalBoard.playerSafeDistance) and (GlobalBoard.closestEnemyDistance < GlobalBoard.enemyCloseDistance):
			GlobalBoard.enemyClose = true
		else:
			GlobalBoard.playerSafe = true
			GlobalBoard.enemyClose = false
		if GlobalBoard.closestEnemyDistance > GlobalBoard.playerVerySafeDistance:
			GlobalBoard.playerVerySafe = true
		else:
			GlobalBoard.playerVerySafe = false
	
<<<<<<< Updated upstream
>>>>>>> Stashed changes
=======
>>>>>>> Stashed changes
	#TEST
	#un-comment to see when player is safe
	#print_debug(GlobalBoard.playerVerySafe)
	#print_debug(GlobalBoard.closestEnemyDistance)

	move_and_slide()

# Here we have a function called hurtbox and whatever enters it is called kingBox. The way this-
# works is that we connect this function to a signal in the node section of the Hurtbox node. This-
# gives it functionality of that signal which gets the object that collided with this object.
func hurtbox_body_entered(kingBox):
	# Once we have the object we can ask if it has the following method. If we didn't do this the-
	# application would crash because the swordsman would meet some hitbox that does not have that-
	# method and not know what to do.
	if kingBox.has_method("take_damage"):
		kingBox.take_damage()
