extends Area2D

@export var speed := 400.0
@export var lifetime := 5.0

var direction := Vector2.ZERO

func _ready():
	body_entered.connect(_on_body_entered)

	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _process(delta):
	position += direction * speed * delta

	if direction != Vector2.ZERO:
		rotation = direction.angle()

func _on_body_entered(body):
	if body.name == "King":
		print("Player hit!")
