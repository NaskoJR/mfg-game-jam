extends Node2D

@export var win_state: State
@export var lose_state: State
@export var win_lose_label: Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	win_state.win.connect(display_win)
	lose_state.lose.connect(display_loss)
	win_lose_label.get_children()[0].timeout.connect(reset_text)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func display_win():
	win_lose_label.text = "You Won!"
	win_lose_label.get_children()[0].start(1)
	
func display_loss():
	win_lose_label.text = "You Lost!"
	win_lose_label.get_children()[0].start(1)

func reset_text():
	win_lose_label.text = ""
