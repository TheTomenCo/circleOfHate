extends Node

var pickupGenPos
var closestEnemyDistance
var closestEnemyPos
var playerPos
var contestedPoint
var recentPickUp = false
var i = 0
var playerSafeDistance = 550
var playerVerySafeDistance = (playerSafeDistance) * 2
var playerSafe = false
var playerVerySafe = false
var enemyClose = false
var enemyCloseDistance = playerSafeDistance * 1.5 #the names make no sense I know
