extends CharacterBody2D
const speed = 180

func _physics_process(delta: float) -> void:
	
	var player_pos = $"../King".global_position
	var target_pos = (player_pos - position).normalized()
	
	print_debug($"../King".global_position)
	
	if position.distance_to(player_pos) > 1:
		position += target_pos * speed * delta
