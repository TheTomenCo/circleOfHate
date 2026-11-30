extends State

func enter() -> void:
	print_debug("Switched to Default")
	# once entered we need to set the vector to 0 because otherwise it keeps moving
	$"../..".velocity = Vector2.ZERO

func physics_update(_delta: float) -> void:

	# here we reference the global position of player through the GlobalBoard
	var distance = $"../..".global_position.distance_to(GlobalBoard.player.global_position)
		
	if $"../..".health <= 0:
		transitioned.emit(self, "Death")

	if distance < 200:
		transitioned.emit(self, "Chase")
	
	if distance < 50:
		transitioned.emit(self, "BackUp")
    