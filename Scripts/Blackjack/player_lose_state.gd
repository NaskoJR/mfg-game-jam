extends State
class_name PlayerLoseState
signal lose


@export var card_spawner: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await %StateMachine.ready
	lose.connect(data.reset)
	lose.connect(card_spawner.reset)


func enter():
	print("I lost!")
	lose.emit()

func update(_delta):
	state_machine.change_state(%PlayerTurnState)
