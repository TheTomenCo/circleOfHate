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
	$playerAnimation.play()

func _physics_process(delta: float) -> void:
	#variables read from the global script [weapon]_pickup.gd
	#could be better done with a switch case and default of all !visible
	if MacePickup.macePickedUp:
		$activeWeapon/mace.visible = true
		$activeWeapon/bow.visible = false
		$activeWeapon/sword.visible = false
	if  SwordPickup.swordPickedUp:
		$activeWeapon/sword.visible = true
		$activeWeapon/bow.visible = false
		$activeWeapon/mace.visible = false
	if BowPickup.bowPickedUp:
		$activeWeapon/bow.visible = true
		$activeWeapon/mace.visible = false
		$activeWeapon/sword.visible = false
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
	if (direction < Vector2(-1,-1) and (direction > Vector2(-0.8,-0.8))): #bug: going from looking up to walking left and up; doesnt change animation to leftWalk
		$playerAnimation.animation = "leftWalk"
	if (direction > Vector2(0.5,-0.8) and direction < Vector2(1,-0.6)):
		$playerAnimation.animation = "rightWalk"
	#print_debug(direction)      ##test for viewing direction Vector for doing animations
	if direction:
		$playerAnimation.play()
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	move_and_slide()
	
func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	$activeWeapon.rotation = (mouse_pos - global_position).angle()

func take_damage(amount: int = 1) -> void:
	health = max(health - amount, 0)
	update_hearts()
	if health == 0:
		print("player died") 

func update_hearts() -> void:
	for place in hearts.size():
		hearts[place].visible = place < health
