extends Node2D

@export var wallCollectionNode : Node2D
@export var playerNode : Node2D

@export var deltaPos : float = 20

@export var xLower : bool = false
@export var xUpper : bool = false
@export var yLower : bool = false
@export var yUpper : bool = false

@export var wallTouched : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_player_to_wall()

func _player_to_wall() -> void:

	if playerNode.dashInProgress == true:
		return

	var xWallLower : bool = false
	var xWallUpper : bool = false
	var yWallLower : bool = false
	var yWallUpper : bool = false

	for i in wallCollectionNode.wallNodes.size():
		if (playerNode.position.x >= (wallCollectionNode.wallNodes[i].position.x - deltaPos)):
			xWallLower = true
		else:
			xWallLower = false

		if (playerNode.position.x <= (wallCollectionNode.wallNodes[i].position.x + deltaPos)):
			xWallUpper = true
		else:
			xWallUpper = false

		if (playerNode.position.y >= (wallCollectionNode.wallNodes[i].position.y - deltaPos)):
			yWallLower = true
		else:
			yWallLower = false

		if (playerNode.position.y <= (wallCollectionNode.wallNodes[i].position.y + deltaPos)):
			yWallUpper = true
		else:
			yWallUpper = false

		if xWallLower == true && xWallUpper == true && yWallLower == true && yWallUpper == true:
			playerNode._player_reset()
			wallCollectionNode._wall_reset()
			break
