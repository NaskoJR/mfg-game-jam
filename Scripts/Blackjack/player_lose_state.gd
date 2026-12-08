extends State
class_name PlayerLoseState
signal lose

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await %StateMachine.ready
	lose.connect(data.reset)
	#lose.connect(card_spawner.reset())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
