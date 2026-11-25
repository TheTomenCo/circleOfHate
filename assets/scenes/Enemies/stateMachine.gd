extends Node
var states = {}

# this is for the current state we have.
var current_state: State

func _ready() -> void:
	
	# here we just go through a for loop for each child node and store them in child.
	for child in get_children():
		
		# this is just "if child extends State", which all states will.
		if child is State:
			
			# here we just access the dictionary and add the nodes name and put it in that slot.
			states[child.name] = child
			
			# this just says that when this child runs transitioned, run the on_transition method.
			child.transitioned.connect(on_transitioned)
	
	# here we just set the current state to default by accessing the states dictionary.
	current_state = states["Default"]
	
	# and here we enter the current_state which will always be "Default"
	current_state.enter()

# here we just execute the physics engine of the current state.
func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)

# this matches our state.gd where we pass a parameter called state and new_state. Whatever is in-
# - this method will get run when the state calls it.
func on_transitioned(state: State, new_state: String) -> void:
	
	# we only want the current state to do anything so if any other signal is given, ignore it.
	if state != current_state:
		return

	# here we just say that the target state is the state passed by the parameter when we call the-
	# - function.
	var target_state = states[new_state]
	
	# this block is where the magic happens. we exit the current state, make the current state-
	# - equal the state we passed into the method and then enter it. THIS is the state machine!
	current_state.exit()
	current_state = target_state
	current_state.enter()
