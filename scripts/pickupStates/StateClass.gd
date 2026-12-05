class_name State extends Node

signal finished(next_state_path: String, data: Dictionary)

func enter(previous_state_path: String, data := {}) -> void:
	pass

func update(_delta: float) -> void:
	pass

func physicsUpdate(_delta: float) -> void:
	pass

func handelInput(_event: InputEvent) -> void:
	pass

func exit() -> void:
	pass
