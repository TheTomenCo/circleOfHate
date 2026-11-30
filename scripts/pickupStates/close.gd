extends pickupState

#midpoint and then closer to the player
func enter(previous_state_path: String, data := {}) -> void:
	print_debug("close state")


#keep it at the same position
func physics_update(_delta: float) -> void:
	if (!$"../..".swordAdded) and $"../../spawnTimer".time_left == 0:
		owner.pickupGenerator.global_position = ((owner.closestEnemy.global_position + owner.player.global_position) * 0.75)
		$"../..".addSword()

	#move state
	if GlobalBoard.playerVerySafe:
		finished.emit(SAFE)
