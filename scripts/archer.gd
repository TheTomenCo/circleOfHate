extends CharacterBody2D
const speed = 100
const attack_range = 200
const min_range = 120
@export var cooldown = 1.5
@export var Goal: Node = null
var player: Node2D
var can_shoot := true
var distance = global_position.distance_to(player.global_position)


@onready var nav_agent = $NavigationAgent2D #Set up navigation agent

func _ready():
	player = get_tree().get_nodes_in_group("Player")[0] #locates the player

func _physics_process(_delta):
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()
	
	if global_position.distance_to(player_pos) > 1:
		velocity = (player.position - position).normalized() * speed 
			
		if global_position.distance_to(player_pos) >  min_range and global_position.distance_to(player_pos) < attack_range:
			shoot()
