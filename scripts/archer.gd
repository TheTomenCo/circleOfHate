extends CharacterBody2D

const speed = 100
const min_range = 100

@export var cooldown := 1.5
@export var Goal: Node = null

var player: Node2D = null
var can_shoot := false

@onready var nav_agent = $NavigationAgent2D

func _ready():
	player = $"../King"


func _physics_process(_delta):
	var distance = global_position.distance_to(player.global_position)
	if distance < min_range:
		velocity = (global_position - player.global_position).normalized() * speed
	elif distance > min_range:
		velocity = (global_position + player.global_position).normalized() * speed
		

	move_and_slide()


func find_bow():
	for node in get_tree().get_nodes_in_group("pickup_items"):
		if node.get_script() != null:
			var script_path = node.get_script().resource_path

			if script_path.ends_with("bow.gd"):
				return node

	return null
