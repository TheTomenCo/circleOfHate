extends Node2D

#GOAL:
#create an AI that creats pickup nodes inside of the area2D range-
#-based on a list of conditions, and disapearing with different ones

@onready var bow = preload("res://assets/scenes/weapons/pickup-version/bowPickup.tscn")
@onready var mace = preload("res://assets/scenes/weapons/pickup-version/macePickup.tscn")
@onready var sword = preload("res://assets/scenes/weapons/pickup-version/swordPickup.tscn") 
@onready var sPickup = sword.instantiate()
@onready var mPickup = mace.instantiate()
@onready var bPickup = bow.instantiate()

func _process(delta: float) -> void:
	pass

#TEST for if the ting works
func _on_spawn_timer_timeout() -> void:
	add_child(sPickup)
	$QFTimer.start()

func _on_qf_timer_timeout() -> void:
	remove_child(sPickup)
