extends Node

var playerHP
@onready var pickupGenPos = Vector2(0,0)
@onready var closestEnemyDistance
var closestEnemyPos
var playerPos
var contestedPoint
var recentPickUp = false
var i = 0
var playerSafeDistance = 201
var playerVerySafeDistance = (playerSafeDistance) * 3
var playerSafe = false
var playerVerySafe = false
var enemyClose = false
var enemyCloseDistance = playerSafeDistance * 1.5 #the names make no sense I know
