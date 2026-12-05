extends State

func enter() -> void:	
	print("Switched to Chase")
	print(GlobalBoard.player)

func physics_update(_delta: float) -> void:
	# here we reference the global position of player through the GlobalBoard
	var distance = $"../..".global_position.distance_to(GlobalBoard.player.global_position)
	var direction = (GlobalBoard.player_pos - $"../..".global_position).normalized()
	
	if distance < 200:
		$"../..".velocity = direction * GlobalBoard.speed
		
	if $"../..".health <= 0:
		transitioned.emit(self, "Death")
	
	if distance > 200:
		transitioned.emit(self, "Default")
		
	if distance < 100:
		transitioned.emit(self, "Attack")
		
