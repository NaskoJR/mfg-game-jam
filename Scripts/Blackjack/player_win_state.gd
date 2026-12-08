extends State
class_name PlayerWinState

signal win

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await %StateMachine.ready
	win.connect(data.reset)
	#win.connect(card_spawner.reset())

func enter():
	win.emit()
