extends CharacterBody2D

const SPEED = 300.0

var health = 4

@onready var hearts = [
	$healthbar/HBoxContainer/heart1,
	$healthbar/HBoxContainer/heart2,
	$healthbar/HBoxContainer/heart3,
	$healthbar/HBoxContainer/heart4,
]

func _ready() -> void:
	# needed to set itself as player when it spawns for other objects to get its global position
	GlobalBoard.player = self
	# Modulate is how you access color tint for rgb or a for alpha, which we use here for opacity.
	$activeWeapon/indicator.modulate.a = 0.5
	$playerAnimation.play()
	GlobalBoard.playerHP = health
	
	# Hides mouse for more visual engagement.
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _physics_process(delta: float) -> void:
	GlobalBoard.playerPos = $".".global_position
	GlobalBoard.playerHP = health
	#variables read from the global script [weapon]_pickup.gd
	#could be better done with a switch case and default of all !visible
	if MacePickup.macePickedUp:
		$activeWeapon/mace.visible = true
		$activeWeapon/bow.visible = false
		$activeWeapon/sword.visible = false
		$activeWeapon/indicator.visible = false
	if SwordPickup.swordPickedUp:
		$activeWeapon/sword.visible = true
		$activeWeapon/bow.visible = false
		$activeWeapon/mace.visible = false
		$activeWeapon/indicator.visible = false
	if BowPickup.bowPickedUp:
		$activeWeapon/bow.visible = true
		$activeWeapon/mace.visible = false
		$activeWeapon/sword.visible = false
		$activeWeapon/indicator.visible = false

	#get direction as a 2D vector (Vector2()) from project settings input names
	var direction := Input.get_vector("left", "right", "forward", "backward")
	#for each main direction, play the alt player animation for said direction
	#in GDscript, a switch case becomes a match case. syntax on the docs.
	match direction:
		Vector2(0,0):
			$playerAnimation.pause()
		Vector2(-1,0):
			$playerAnimation.animation = "leftWalk"
		Vector2(1,0):
			$playerAnimation.animation = "rightWalk"
		Vector2(0,-1):
			$playerAnimation.animation = "backWalk"
		Vector2(0,1):
			$playerAnimation.animation = "default"
		#_: #"_:" acts as a default value when no others are met.
			#$playerAnimation.animation = "default"
	if direction.x < -0.5 and direction.y < -0.5:
		$playerAnimation.animation = "leftWalk"   #Attempted bug fix
	if (direction > Vector2(0.5,-0.8) and direction < Vector2(1,-0.6)):
		$playerAnimation.animation = "rightWalk"
	#print_debug(direction)      ##test for viewing direction Vector for doing animations
	if direction:
		$playerAnimation.play()
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	#TEST
	#print_debug(GlobalBoard.playerPos)
	
	move_and_slide()


func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	# shows an indicator if you have no weapon.
	if $activeWeapon/bow.visible == false and $activeWeapon/sword.visible == false and $activeWeapon/mace.visible == false:
		$activeWeapon/indicator.rotation = (mouse_pos - global_position).angle()
		
	$activeWeapon.rotation = (mouse_pos - global_position).angle()
	
	# Option to reload scene when hp is 0.
	if health == 0 && Input.is_action_pressed("ui_accept"):
		BowPickup.bowPickedUp = false
		SwordPickup.swordPickedUp = false
		MacePickup.macePickedUp = false
		get_tree().change_scene_to_file("res://levels/the_arena.tscn")

func take_damage(amount: int = 1) -> void:
	health = max(health - amount, 0)
	update_hearts()
	if health == 0:
		$healthbar/respawnText.visible = true
		print("Press [Space] to restart")

func update_hearts() -> void:
	for place in hearts.size():
		hearts[place].visible = place < health
