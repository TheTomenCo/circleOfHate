extends Sprite2D

# finds the child named "Hitbox"
@onready var hitbox = $Hitbox
@onready var timer = $"../../I-Frames Timer"
@onready var swordsman = owner.owner.get_child(3)
var damage = 2

func _physics_process(_delta: float) -> void:
	# ask the Hitbox for a list of every area it's touching and go through them. store the current-
	# - one in area.
	for area in hitbox.get_overlapping_areas():
		
		# get the get the parent of the area its touching, for instance player or even swordsman.
		var target = area.get_parent()
		
		# use the take_damage method
		if target.has_method("take_damage") && timer.time_left < 0.5:
			
			swordsman.health -= damage
			print(swordsman.health)
			print("Took Damage")
			timer.start()
			
