extends Area2D

var speed = 600
func _ready() -> void:
	pass
func _physics_process(delta):
		position += transform.x * speed * delta

func hurtbox_body_entered(kingBox):
	if kingBox.has_method("take_damage"):
		kingBox.take_damage()
