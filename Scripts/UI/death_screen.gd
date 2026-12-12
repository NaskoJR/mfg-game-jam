extends Control

@export var try_again: Button
@export var exit_game: Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	try_again.button_down.connect(get_tree().reload_current_scene)
	exit_game.button_down.connect(get_tree().quit)
	


func spawn_death_screen(pos):
	global_position = pos
	visible = true
	%ColorRect.global_position = pos
