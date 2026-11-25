extends State

func enter() -> void:	
	print("Switched to Attack")

func physics_update(_delta: float) -> void:
	# here we reference the global position of player through the GlobalBoard
	var distance = $"../..".global_position.distance_to(GlobalBoard.player.global_position)
	
	# print(distance)
	
	if distance < 300:
		transitioned.emit(self, "Chase")
