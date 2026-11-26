extends CanvasLayer


func _process(delta: float) -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/the_arena.tscn")

func _on_options_pressed() -> void:
	$".".visible = false
	$"../options_menu".visible = true
