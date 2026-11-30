extends pickupState

@onready var randomSpawnPos

func enter(previous_state_path: String, data := {}) -> void:
	print_debug("safe state")
	owner.pickupGenerator.global_position = owner.player.global_position + Vector2(150,40)


#every few seconds if the player is still safe,
#- get new random point and make it that
func physics_update(delta: float) -> void:
	if (!$"../..".bowAdded) and $"../../spawnTimer".time_left == 0:
		owner.pickupGenerator.global_position = owner.player.global_position + Vector2(150,40)
		$"../..".addBow()
