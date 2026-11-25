extends Area2D

@export var speed := 400.0
@export var lifetime := 4.0

var direction: Vector2

func _ready():
	body_entered.connect(_on_body_entered)

	# Face the direction of travel once
	rotation = direction.angle()

	await get_tree().create_timer(lifetime).timeout
	queue_free()

func _physics_process(delta):
	global_position += direction * speed * delta

func _on_body_entered(body):
	if body.name == "King":
		print("Player hit!")

	queue_free()
