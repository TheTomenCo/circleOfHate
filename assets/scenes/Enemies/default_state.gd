extends Node

# Allows us to use things such as velocity for CharacterBody2D while extending node above.
@onready var swordsman: CharacterBody2D = $"../.."

# Sends out a signal when called finished. The signal data is "next_state" which is a string.
signal finished(next_state: String)

# This just runs every tick (delta frame).
func update(delta: float) -> void:
	pass

# This runs the physics engine every tick (delta frame).
func physics_update(delta: float) -> void:
	pass
# Here we create an enter function which takes a String variable called "previous_state_path"
func enter(previous_state_path: String) -> void:
	pass

func exit() -> void:
	pass
