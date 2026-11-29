extends State

func enter() -> void:	
	$"../..".velocity = Vector2.ZERO
	print("Switched to Default")
	print(GlobalBoard.player)

func physics_update(_delta: float) -> void:
	# here we reference the global position of player through the GlobalBoard
	var distance = $"../..".global_position.distance_to(GlobalBoard.player.global_position)
	
	# print(distance)
	
	if distance < 200:
		transitioned.emit(self, "Chase")
<<<<<<< Updated upstream
	
	if distance < 50:
		transitioned.emit(self, "BackUp")
=======
>>>>>>> Stashed changes
