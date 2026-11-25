extends Area2D

@export var speed := 400.0
@export var lifetime := 5#4.0

var direction := Vector2.ZERO

func _ready():
	body_entered.connect(hurtbox_body_entered)

	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _process(delta):
	position += direction * speed * delta

	if direction != Vector2.ZERO:
		rotation = direction.angle()

func hurtbox_body_entered(kingBox):
	
	if kingBox.has_method("take_damage"):
		kingBox.take_damage()
