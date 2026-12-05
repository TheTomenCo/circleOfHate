extends Area2D

#Initiate variables
var speed := 400.0
var lifetime := 4.0
var damage := 10

var direction: Vector2
var shooter: Node = null #added so that arrow does not register as shooting archer

func _ready():
	body_entered.connect(_on_body_entered)   #Checks if the arrow has entered a characterbody2d
	rotation = direction.angle()
	await get_tree().create_timer(lifetime).timeout
	

func _physics_process(delta):
	global_position += direction * speed * delta #moves the arrow when its called for

func _on_body_entered(body):

	if body == shooter: #Ensures arrow is not shot at archer
		return

	if body.has_method("take_damage"): #Damages player once arrow reaches the characterbody2d
		body.take_damage()

	queue_free()
