extends CharacterBody2D
const speed = 100
const attack_range = 200
const min_range = 120
@export var cooldown = 1.5
@export var Goal: Node = null
var player: Node2D
var can_shoot := false
var distance = global_position.distance_to(player.global_position)


@onready var nav_agent = $NavigationAgent2D #Set up navigation agent

func _ready():
	var player_pos = $"../King".global_position #locates the player

func _physics_process(_delta):
	var direction = (player_pos - global_position).normalized()
	
	if global_position.distance_to(player_pos) > 1:
		velocity = (player.position - position).normalized() * speed 
	move_and_slide()
func find_bow():
