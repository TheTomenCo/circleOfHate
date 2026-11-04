extends Area2D

var speed = 600
func _ready() -> void:
	Sprite2D.visible = false
func _physics_process(delta):
	position += transform.x * speed * delta

func _on_arrow_body_entered(body):
	if body.is_in_group("mobs"): #Temp code
		body.queue_free()
	queue_free()
