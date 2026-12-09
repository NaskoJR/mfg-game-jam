extends State
class_name PlayerWinState

signal win
@export var card_spawner: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await %StateMachine.ready
	win.connect(data.reset)
	win.connect(card_spawner.reset)

	

func enter():
	print("I won!")
	win.emit()

func update(_delta):
	state_machine.change_state(%PlayerTurnState)
