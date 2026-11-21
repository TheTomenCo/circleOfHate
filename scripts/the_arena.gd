extends Node2D

var spawnCounter = 0


func _ready() -> void:
	GlobalBoard.pickupGenPos = $pickupGenerator.global_position
	$in_game_options_menu.visible = false
	$King/iAmAllOfMe.play()


func _process(delta: float) -> void:
	if SwordPickup.swordPickedUp and !SwordPickup.swordEQ:
		$swordDraw.play()
		SwordPickup.swordEQ = true


func _on_i_am_all_of_me_finished() -> void:
	$musicReplay.start()

func _on_music_replay_timeout() -> void:
	$King/iAmAllOfMe.play()
