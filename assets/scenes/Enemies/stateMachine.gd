extends Node
var states = {}
var current_state: State

func _ready() -> void:
	
	for child in get_children():
		
		if child is State:
			
			states[child.name] = child
			
			child.transitioned.connect(on_transitioned)
	
	current_state = states["Default"]
	
	current_state.enter()

func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)

func on_transitioned(state: State, new_state: String) -> void:
	
	if state != current_state:
		return
		
	var target_state = states[new_state]
	
	current_state.exit()
	current_state = target_state
	current_state.enter()
