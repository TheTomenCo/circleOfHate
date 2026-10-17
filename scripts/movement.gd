extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	$animationSprite.play()

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "forward", "backward")
	if direction:
		velocity = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)

#func rotateWeaponOnMouse():
	#var mouseNormal = get_local_mouse_position().normalized()
	##rotating requires weapons to reference
	#pass

	move_and_slide()
