class_name State 
extends Node

# this is a signal called "transitioned". When it is activated, it communicates the state and the- 
# - new state name. I called them state and new_state (variable names).
signal transitioned(state: State, new_state: String)

func enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update(_delta: float) -> void:
	print("Default Physics")
