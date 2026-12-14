extends Button



func _ready() -> void:
	button_down.connect(start_game)
	
func start_game():
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
	$"../FuckingNaskoGameMenuMusic".stop()
