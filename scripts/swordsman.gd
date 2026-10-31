extends CharacterBody2D
const speed = 100

func _physics_process(delta: float) -> void:
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()

	#print(name, " me: ", global_position, " king: ", $"../King".global_position)

	if global_position.distance_to(player_pos) > 1:
		velocity = direction * speed
		if global_position.distance_to(player_pos) < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = true
		else:
			GlobalBoard.playerSafe = false
	#TEST
	#un-comment to see when player is safe
	#print_debug(GlobalBoard.playerSafe)

	move_and_slide()
