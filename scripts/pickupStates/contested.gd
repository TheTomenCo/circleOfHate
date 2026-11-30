extends pickupState

#set midpoint to the midpoint of the player's
#- distance to the closest enemy
func enter(previous_state_path: String, data := {}) -> void:
	print_debug("contested state")


#keep the position of where a weapon will spawn
#- on the midpoint
func physics_update(delta: float) -> void:
	if (!$"../..".maceAdded) and $"../../spawnTimer".time_left == 0:
		owner.pickupGenerator.global_position = ((owner.closestEnemy.global_position + owner.player.global_position) * 0.5)
		$"../..".addMace()


	#move state
	if GlobalBoard.playerSafe and (GlobalBoard.playerHP <= 2):
		finished.emit(CLOSE)
	if GlobalBoard.playerVerySafe:
		finished.emit(SAFE)
