extends Node

var player: Node2D
var pickupGenPos
var closestEnemyDistance
var closestEnemyPos
var player_pos
var contestedPoint
var recentPickUp = false
var i = 0
var speed = 100
var playerSafeDistance = 550
var playerVerySafeDistance = (playerSafeDistance) * 2
var playerSafe = false
var playerVerySafe = false
var enemyClose = false
var enemyCloseDistance = playerSafeDistance * 1.5 #the names make no sense I know

func _process(_delta: float) -> void:
	if player:
		player_pos = player.global_position
