extends Node
var states = {}

# this is for the current state we have.
var current_state: State

func _ready() -> void:
	
	# here we just set the current state to default by accessing the states dictionary
	current_state = states["Default"]
	
	# and here we enter the current_state which will always be "Default"
	current_state.enter()
	
	# here we just go through a for loop for each child node and store them in child.
	for child in get_children():
		
		# this is just "if child extends State", which all states will.
		if child is State:
			
			# here we just access the dictionary and add the nodes name and put it in that slot.
			states[child.name] = child
			
			# this just says that when this child runs transitioned, run the on_transition method.
			child.transitioned.connect(on_transitioned)

# this matches our state.gd where we pass a parameter called state and new_state. Whatever is in-
# - this method will get run when the state calls it
func on_transitioned(state: State, new_state: String) -> void:
	pass
