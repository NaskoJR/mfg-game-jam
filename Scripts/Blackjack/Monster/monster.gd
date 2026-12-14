extends Node2D

signal death(cause)
var stage := 0
@export var lose_state: Node
@export var win_state: Node

func _ready() -> void:
	lose_state.lose.connect(advance)
	win_state.win.connect(regress)
	$"Lives Image".texture = load("res://Textures/Monster/Stage1.png")

func regress():
	stage = 1
	
func advance():
	stage += 1
	if stage >= 6:
		death.emit("monster")
		return
	else:
		$"Lives Image".texture = load("res://Textures/Monster/Stage" + str(stage) + ".png")
