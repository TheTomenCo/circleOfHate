extends Sprite2D

var swordPickedUp = false
var swordEQ = false
var i = 0
var bobRange = 100
var atTop = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (i < bobRange) and !atTop:
		position.y += 0.1
		i += 1
	if i >= bobRange:
		atTop = true
	if (i > 0) and atTop:
		position.y -= 0.1
		i -= 1
	if i <= 1:
		atTop = false


func _on_pickup_range_body_entered(body: Node2D) -> void:
	SwordPickup.swordPickedUp = true
	GlobalBoard.recentPickUp = true
	$".".queue_free()
	print_debug("sword pickup triggered")
