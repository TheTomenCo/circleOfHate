extends CharacterBody2D
const speed = 100
@onready var health = 3

func _ready() -> void:
	GlobalBoard.closestEnemyPos = $".".global_position
	self.visible = true

func _physics_process(delta: float) -> void:
	move_and_slide()

func take_damage(amount: int = 1) -> void:
	print("Swordsman Took Damage")
