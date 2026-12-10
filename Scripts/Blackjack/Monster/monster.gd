extends Node2D

signal death(cause)
var stage := 0
@export var lose_state: Node
@export var win_state: Node

func _ready() -> void:
	lose_state.lose.connect(advance)
	win_state.win.connect(regress)

func regress():
	stage = 0
	
func advance():
	stage += 1
	if stage >= 4:
		death.emit("monster")
		return
	else:
		%Sprite2D.texture = load("res://Textures/Monster/Stage" + str(stage) + ".png")
