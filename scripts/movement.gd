extends CharacterBody2D

const SPEED = 300.0

# Sets health to 4
var health = 4
# Creates an array called "hearts" and grabs the heart textures in the HBoxContainer
# @onready simply means "only do this when the scene is ready" (this is really cool)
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
	# Here we get the global mouse position and store it in a var called mouse_pos
	var mouse_pos = get_global_mouse_position()
	# Now we get the active weapons rotation and equate it with the angle of the sum of-
	# global_mouse_position and the nodes global_position
	$activeWeapon.rotation = (mouse_pos - global_position).angle()


# Here we create a new function called "take_damage" which has a parameter called "amount" that is-
# an int equal to 1. It also returns nothing.
func take_damage(amount: int = 1) -> void:
	# Now we set how much the health will be reduced by (amount = 1) and the minimum it can be-
	# -which is 0.
	health = max(health - amount, 0)
	
	# Then we call the update hearts function to actually edit the visuals
	update_hearts()
	
	# Then we ask if health is equal to 0 (double equals so we make sure health is an int-
	# probably not needed)
	if health == 0:
		# And finally some result, to be replaced with functionality later
		print("player died") 

# Creates a function called update_hearts which returns no value
func update_hearts() -> void:
	
	# Here we loop once per heart (size being 4, so 4 times). "place" is 0 on the first pass, 1 on-
	# the next, and so on. Essentially "loop for as long as place can fit into hearts array size-
	# while being incremented"
	for place in hearts.size():
		
		# Now we show the heart at this position in the array if place < health is true, hide it-
		# if false.
		hearts[place].visible = place < health
