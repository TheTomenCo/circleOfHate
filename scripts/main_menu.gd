extends Node3D


func _ready() -> void:
	$menuMusic.play()


func _process(delta: float) -> void:
	$sword.rotation.y += 1 * delta
