extends CharacterBody2D

const speed = 80
const min_range = 500
const ARROW = preload("res://levels/arrow.tscn")

@export var cooldown := 1.5


var player: Node2D = null
var has_bow := false

@onready var nav_agent = $NavigationAgent2D

func _ready():
	player = $"../King" # define player node
	

func _physics_process(_delta):
	var distance = global_position.distance_to(player.global_position)

	if distance < min_range:
		velocity = (global_position - player.global_position).normalized() * speed # Move away from player
	elif distance > min_range:
		velocity = (player.global_position - global_position).normalized() * speed	#Move towards player
	else:
		velocity = Vector2.ZERO #Stay still
		shoot()
	
	move_and_slide()



func shoot():
	var arrow = ARROW.instantiate()

	get_parent().add_child(arrow)

	arrow.global_position = global_position

	# Direction is calculated ONCE when fired
	arrow.direction = (
		player.global_position - global_position
	).normalized()
