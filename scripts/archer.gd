extends CharacterBody2D
#Initiate variables
const speed = 80
const min_range = 450
const max_range = 550

const arrow = preload("res://levels/arrow.tscn") #Loads arrow scene

var cooldown := 1.5 #prevents shooting infinitely
var player: Node2D
var shoot_timer := 0.0

func _ready():
	player = $"../King" #Sets king node as player variable

func _physics_process(delta):

	if player == null:		#if no player, exit node
		return

	shoot_timer -= delta

	var distance = global_position.distance_to(player.global_position)  #Finds distance between player and archer

	if distance < min_range:
		velocity = (global_position - player.global_position).normalized() * speed #Moves Archer further from player if outside the minimum range

	elif distance > max_range:
		velocity = (player.global_position - global_position).normalized() * speed #Moves Archer closer to player if too far

	else:
		velocity = Vector2.ZERO #Keeps Archer still

		if shoot_timer <= 0:
			shoot()
			shoot_timer = cooldown #Checks if countdown is 0 and then uses shoot function

	move_and_slide() #moves Archer

func shoot():
	var arrow = arrow.instantiate()  #Instantiates arrow scene

	get_parent().add_child(arrow)

	arrow.shooter = self #Sets archer to shooter in arrow.gd
	arrow.global_position = $ArrowOrigin.global_position #Shows where the arrows origin should be

	arrow.direction = (player.global_position - global_position).normalized() #Shoots arrow in direction of the player
