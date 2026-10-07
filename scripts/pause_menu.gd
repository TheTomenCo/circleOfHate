extends CanvasLayer

#func _pause():
	#if Input.is_action_just_pressed("pause") and get_tree().paused == false:
		#$".".visible = true
		#get_tree().paused = true
	#if Input.is_action_just_pressed("pause") and get_tree().paused == true:
		#$".".visible = false
		#get_tree().paused = false
#
#
#func _on_resume_pressed() -> void:
	#pass # Replace with function body.
#
#func _on_quit_pressed() -> void:
	#pass # Replace with function body.

func _ready() -> void:
	visible = false
	get_tree().paused = false


func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().quit()

func _on_resume_pressed() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	visible = false
	get_tree().paused = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			visible = false
			get_tree().paused = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		else:
			visible = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			get_tree().paused = true
