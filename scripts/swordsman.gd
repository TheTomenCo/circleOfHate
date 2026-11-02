extends CharacterBody2D
const speed = 100

func _physics_process(delta: float) -> void:
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()

	if global_position.distance_to(player_pos) > 1:
		velocity = direction * speed
		if $".".global_position.distance_to(player_pos) < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
		else:
			GlobalBoard.playerSafe = true
	#TEST
	#un-comment to see when player is safe
	#print_debug(GlobalBoard.playerSafe)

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
