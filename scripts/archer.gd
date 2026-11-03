extends CharacterBody2D
@export var speed = 100

var position_array: Array

@onready var leader: CharacterBody2D = $Leader
@onready var follower: CharacterBody2D = $Follower

func _ready():
	position_array.resize(100)
	position_array.fill(Vector2.ZERO)

func _process(delta):
	var input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	leader.velocity = input * speed
	leader.move_and_slide()

	
	if leader.velocity != Vector2.ZERO:
		position_array.push_front(leader.position)
		position_array.pop_back()
	
	follower.position = position_array[20]
