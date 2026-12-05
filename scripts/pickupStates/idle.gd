extends pickupState


#make the gen pos equal to the players
func enter(previous_state_path: String, data := {}) -> void:
	print_debug("idle state")
	#GlobalBoard.pickupGenPos = GlobalBoard.playerPos

#basically do nothing other than keep the generator around
func physics_update(_delta: float) -> void:
	#GlobalBoard.pickupGenPos = GlobalBoard.playerPos
	
	#move state
	if GlobalBoard.playerSafe:
		finished.emit(CONTESTED)
	elif GlobalBoard.playerSafe and (GlobalBoard.playerHP <= 2):
		finished.emit(CLOSE)
	elif GlobalBoard.playerVerySafe:
		finished.emit(SAFE)
