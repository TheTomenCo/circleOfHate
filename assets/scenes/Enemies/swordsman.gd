extends CharacterBody2D
const speed = 100

func _ready() -> void:
	GlobalBoard.closestEnemyPos = $".".global_position

func _physics_process(delta: float) -> void:
	move_and_slide()

func hurtbox_body_entered(kingBox):
	if kingBox.has_method("take_damage"):
		kingBox.take_damage()
