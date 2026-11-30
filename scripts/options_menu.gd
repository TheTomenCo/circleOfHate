extends CanvasLayer


func _on_back_pressed() -> void:
	$".".visible = false
	$"../pauseMenu".visible = true


func _on_master_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(0, value)
	if value == -30:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), true)
	else:
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Master"), false)
