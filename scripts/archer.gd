extends CharacterBody2D

const SPEED = 80
const MIN_RANGE = 450
const MAX_RANGE = 550

const ARROW = preload("res://levels/arrow.tscn")

@export var cooldown := 1.5

var player: Node2D
var shoot_timer := 0.0

func _ready():
	player = $"../King"

func _physics_process(delta):

	if player == null:
		return

	shoot_timer -= delta

	var distance = global_position.distance_to(player.global_position)

	if distance < MIN_RANGE:
		velocity = (global_position - player.global_position).normalized() * SPEED

	elif distance > MAX_RANGE:
		velocity = (player.global_position - global_position).normalized() * SPEED

	else:
		velocity = Vector2.ZERO

		if shoot_timer <= 0:
			shoot()
			shoot_timer = cooldown

	move_and_slide()

func shoot():
	var arrow = ARROW.instantiate()

	get_parent().add_child(arrow)

	arrow.shooter = self
	arrow.global_position = $ArrowOrigin.global_position

	arrow.direction = (
		player.global_position - global_position
	).normalized()
