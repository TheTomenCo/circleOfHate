extends CharacterBody2D
const speed = 85
const attack_range = 200
const min_range = 120
@export var cooldown = 1.5
@export var Goal: Node = null

var player: Node2D
var can_shoot := true


@onready var nav_agent = $NavigationAgent2D #Set up navigation agent

func _ready():
	player = get_tree().get_nodes_in_group("Player")[0] #locates the player

func _physics_process(_delta):
	var player_pos = $"../King".global_position
	var direction = (player_pos - global_position).normalized()
