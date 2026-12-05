class_name pickupState extends State

const IDLE = "idle"
const CONTESTED = "contested"
const CLOSE = "close"
const SAFE = "safe"

var PickupGen: pickupGen

func _ready() -> void:
	await owner.ready
	PickupGen = owner as pickupGen
	assert(PickupGen != null, "state can only be used if owned by pickupGen.")
	#CS4004 software testing flashbacks
