extends Node2D

const WALL_SCENE = preload("res://TSCN/wall.tscn")

@export var playerNode : Node2D

@export var wallPosX : float = 0.0
@export var wallPosY : float = 0.0

@export var wallNodes : Array[Node2D] = []
@export var wallCount : int = 0

@export var wallOffset : float = 0.0
@export var wallSize : float = 20.0
@export var wallNumbers : int = 0
@export var wallRotation : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	wallPosX = 0.0
	wallPosY = 0.0
	wallCount = 0
	wallNumbers = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if (playerNode.dashesStack.size() == 0):
		return

	if (!playerNode.leftActionPressed == true) && (!playerNode.rightActionPressed == true) && (!playerNode.upActionPressed == true) && (!playerNode.downActionPressed == true):
		return

	if (playerNode.dashComplete == false && playerNode.dashInProgress == false):
		return

	_wall_positioning()
	_wall_spawn()

	print(playerNode.position)
	print(str(wallPosX) + " " + str(wallPosY))

func _wall_positioning() -> void:
	wallOffset = randf_range(240.0, 400.0)
	wallNumbers = randi_range(3, 7)
	wallRotation = randi_range(1, 8)

	wallPosX = playerNode.finalDashPosX
	wallPosY = playerNode.finalDashPosY

	#left
	if playerNode.dashesStack[0] == 0:
		wallPosX -= wallOffset
	#right
	elif playerNode.dashesStack[0] == 1:
		wallPosX += wallOffset
	#up
	elif playerNode.dashesStack[0] == 2:
		wallPosY -= wallOffset
	#down
	elif playerNode.dashesStack[0] == 3:
		wallPosY += wallOffset

func _wall_spawn() -> void:
	var wall_instance
	wallCount += wallNumbers

	var wallMedian : int = int(wallNumbers / 2.0)

	var xDiff : int = 0
	var yDiff : int = 0

	for c in wallNumbers:
		if wallRotation == 1:
			xDiff = (c  - wallMedian)
			yDiff = 0
		elif wallRotation == 2:
			xDiff = (c  - wallMedian)
			yDiff = (c  - wallMedian)
		elif wallRotation == 3:
			xDiff = 0
			yDiff = (c  - wallMedian)
		elif wallRotation == 4:
			xDiff = (wallMedian - c)
			yDiff = (c  - wallMedian)
		elif wallRotation == 5:
			xDiff = (wallMedian - c)
			yDiff = 0
		elif wallRotation == 6:
			xDiff = (wallMedian - c)
			yDiff = (wallMedian - c)
		elif wallRotation == 7:
			xDiff = 0
			yDiff = (wallMedian - c)
		elif wallRotation == 8:
			xDiff = (c  - wallMedian)
			yDiff = (wallMedian - c)

		wall_instance = WALL_SCENE.instantiate()
		wall_instance.global_position.x = wallPosX + (xDiff * wallSize)
		wall_instance.global_position.y = wallPosY + (yDiff * wallSize)
		add_child(wall_instance)
		wallNodes.append(wall_instance)

func _wall_reset() -> void:
	wallPosX = 0.0
	wallPosY = 0.0
	wallCount = 0
	wallNumbers = 0
	wallNodes.clear()

	for k in get_children():
		remove_child(k)
