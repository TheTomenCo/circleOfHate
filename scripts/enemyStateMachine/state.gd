class_name State 
extends Node

signal transitioned(state: State, new_state: String)

func enter() -> void:
	pass

func exit() -> void:
	pass

func physics_update(_delta: float) -> void:
	print("Default Physics")
