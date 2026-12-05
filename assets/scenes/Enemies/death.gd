extends State
@onready var swordsman = $"../.."

func enter() -> void:
	print_debug("Switched to Death")
	swordsman.velocity = Vector2.ZERO
	swordsman.queue_free()
