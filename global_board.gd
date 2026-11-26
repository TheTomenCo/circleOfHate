extends Node

@onready var player: Node2D = get_tree().get_first_node_in_group("player")
var pickupGenPos
var closestEnemyDistance
var closestEnemyPos
var playerPos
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
