extends TextEdit

@export var playerNode : Node2D

@export var textArr : Array[String] = []

@export var lastTextCount : int = 0
@export var textCount : int = 0

@export var textTimeLimit : float = 2.5
@export var textTimeCumulative : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	textTimeCumulative += _delta
	
	if textTimeCumulative >= textTimeLimit:
		textTimeCumulative = 0.0
		text = ""
	
	if textArr.size() == playerNode.stackLimit:
		return

	for k in textArr:
		text += k + "\n"

	for j in textArr.size():
		textArr.remove_at(j)
