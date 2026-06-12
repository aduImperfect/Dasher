extends Node2D

@export var textEdit : TextEdit

@export var stackLimit = 3

@export var startDashPosX : float = 0.0
@export var startDashPosY : float = 0.0
@export var finalDashPosX : float = 0.0
@export var finalDashPosY : float = 0.0

@export var lerpT : float = 0.0

@export var dashesStack : Array[int] = []

@export var closenessVal : float = 2.0

@export var lerpSpeed : float = 0.5
@export var positionOffset: float = 10.0

@export var startingPosX : float = 550.0
@export var startingPosY : float = 350.0

@export var playerDied : bool = false

@export var dashComplete : bool = true
@export var dashInProgress : bool = false

@export var leftActionPressed : bool = false
@export var rightActionPressed : bool = false
@export var upActionPressed : bool = false
@export var downActionPressed : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(1, 1, 1, 1)

	position.x = startingPosX
	position.y = startingPosY
	startDashPosX = startingPosX
	startDashPosY = startingPosY
	finalDashPosX = startingPosX
	finalDashPosY = startingPosY
	dashComplete = true
	dashInProgress = false
	leftActionPressed = false
	rightActionPressed = false
	upActionPressed = false
	downActionPressed = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	_dash_player_input_check()
	_dash_final_position_set()
	_dash_player_action(_delta)

func _dash_player_input_check() -> void:

	leftActionPressed = false
	rightActionPressed = false
	upActionPressed = false
	downActionPressed = false

	if dashesStack.size() == stackLimit:
		return

	if Input.is_action_just_pressed("ui_left"):
		leftActionPressed = true
		dashesStack.append(0)
		textEdit.textArr.append("Left")

	elif Input.is_action_just_pressed("ui_right"):
		rightActionPressed = true
		dashesStack.append(1)
		textEdit.textArr.append("Right")

	elif Input.is_action_just_pressed("ui_up"):
		upActionPressed = true
		dashesStack.append(2)
		textEdit.textArr.append("Up")

	elif Input.is_action_just_pressed("ui_down"):
		downActionPressed = true
		dashesStack.append(3)
		textEdit.textArr.append("Down")

func _dash_physics(_delta : float, _startPos : float, _endPos : float) -> float:
	lerpT += _delta * lerpSpeed
	var lerpVal : float = _startPos * (1 - lerpT) + _endPos * lerpT
	return lerpVal

func _dash_final_position_set() -> void:
	if dashesStack.size() == 0:
		return

	if dashComplete == false && dashInProgress == false:
		return

	if dashesStack[0] == 0:
		startDashPosX = position.x
		startDashPosY = position.y
		finalDashPosX = position.x - positionOffset
		finalDashPosY = position.y
		dashComplete = false
		dashInProgress = true
	elif dashesStack[0] == 1:
		startDashPosX = position.x
		startDashPosY = position.y
		finalDashPosX = position.x + positionOffset
		finalDashPosY = position.y
		dashComplete = false
		dashInProgress = true
	elif dashesStack[0] == 2:
		startDashPosX = position.x
		startDashPosY = position.y
		finalDashPosX = position.x
		finalDashPosY = position.y- positionOffset
		dashComplete = false
		dashInProgress = true
	elif dashesStack[0] == 3:
		startDashPosX = position.x
		startDashPosY = position.y
		finalDashPosX = position.x
		finalDashPosY = position.y + positionOffset
		dashComplete = false
		dashInProgress = true

func _dash_player_action(_delta: float) -> void:

	if dashComplete == true:
		return
	
	position.x = _dash_physics(_delta, startDashPosX, finalDashPosX)
	position.y = _dash_physics(_delta, startDashPosY, finalDashPosY)

	if (_dash_completion_check(position.x, finalDashPosX) == true) && (_dash_completion_check(position.y, finalDashPosY) == true):
		dashComplete = true
		dashInProgress = false
		lerpT = 0.0
		dashesStack.remove_at(0)
	else:
		dashComplete = false
		dashInProgress = true

func _dash_completion_check(_valStart : float, _valEnd : float) -> bool:
	if abs(_valStart - _valEnd) <= closenessVal :
		return true
	return false

func _player_reset() -> void:
	position.x = startingPosX
	position.y = startingPosY
	startDashPosX = startingPosX
	startDashPosY = startingPosY
	finalDashPosX = startingPosX
	finalDashPosY = startingPosY
	leftActionPressed = false
	rightActionPressed = false
	upActionPressed = false
	downActionPressed = false
