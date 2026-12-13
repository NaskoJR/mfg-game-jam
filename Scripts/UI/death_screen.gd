extends Control

@export var try_again: Button
@export var exit_game: Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	try_again.button_down.connect(self.restart)
	exit_game.button_down.connect(get_tree().quit)
	


func spawn_death_screen(pos):
	global_position = pos
	visible = true

func restart():
	print("Restart game!")
	get_tree().paused = false
	Engine.time_scale = 1.0
	get_tree().reload_current_scene.call_deferred()
