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
		if $".".global_position.distance_to(player_pos) < GlobalBoard.playerSafeDistance:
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
	
	#TEST
	#un-comment to see when player is safe
	#print_debug(GlobalBoard.playerVerySafe)
	#print_debug(GlobalBoard.closestEnemyDistance)

	move_and_slide()

func hurtbox_body_entered(kingBox):
	if kingBox.has_method("take_damage"):
		kingBox.take_damage()
