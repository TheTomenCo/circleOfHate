extends Area2D

var speed := 400.0
var lifetime := 4.0
var damage := 10

var direction: Vector2
var shooter: Node = null

func _ready():
	body_entered.connect(_on_body_entered)

	rotation = direction.angle()

	await get_tree().create_timer(lifetime).timeout
	

func _physics_process(delta):
	global_position += direction * speed * delta

func _on_body_entered(body):

	if body == shooter:
		return

	if body.has_method("take_damage"):
		body.take_damage()

	queue_free()

	queue_free()
