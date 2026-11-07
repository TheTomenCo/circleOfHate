extends CharacterBody2D

const speed = 80
const attack_range = 200
const min_range = 120

@export var cooldown := 1.5
@export var Goal: Node = null

var player: Node2D = null
var can_shoot := false

@onready var nav_agent = $NavigationAgent2D

func _ready():
	player = $"../King"


func _physics_process(_delta):
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()

	if global_position.distance_to(player_pos) > 4:
		velocity = direction * speed
		if $".".global_position.distance_to(player_pos) < GlobalBoard.playerSafeDistance:
			GlobalBoard.playerSafe = false
		else:
			GlobalBoard.playerSafe = true
	#TEST
	#un-comment to see when player is safe
	#print_debug(GlobalBoard.playerSafe)

	move_and_slide()


func find_bow():
	for node in get_tree().get_nodes_in_group("pickup_items"):
		if node.get_script() != null:
			var script_path = node.get_script().resource_path

			if script_path.ends_with("bow.gd"):
				return node

	return null
