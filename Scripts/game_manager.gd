extends Node2D



@export var blackjack_monster: Node2D
@export var stock_market: Node2D
@export var sm_spawner: Node2D
@export var cam: Camera2D
@export var death_ui: Control
@export var to_cup: Node2D
@export var to_blackjack: Node2D

@export var cup_timer: Timer
@export var cup_mercy_timer: Timer
@export var cup_game: Node2D
@export var death_text: Label
@export var game_end_timer: Timer

@export var win_ui: Control

func _ready() -> void:
	
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	sm_spawner.spawn_object = stock_market
	
	game_end_timer.timeout.connect(win_game)
	blackjack_monster.death.connect(handle_death)
	stock_market.death.connect(handle_death)
	cup_game.death.connect(handle_death)
	
	to_cup.switch_room_signal.connect(switch_room)
	to_blackjack.switch_room_signal.connect(switch_room)
	
	cup_game.cup_timer = cup_timer
	cup_timer.start(10 + (randi() % 8))
	cup_timer.timeout.connect(start_cup_game)
	cup_mercy_timer.timeout.connect(on_cup_timeout)
	
	game_end_timer.start(104)

func win_game():
	win_ui.spawn_win_screen(cam.global_position)
	sm_spawner.disable()
	get_tree().paused = true

func start_cup_game():
	$"ServiceBell(3a5ab72Msb)".play()
	cup_mercy_timer.start(3)
	
func on_cup_timeout():
	if sm_spawner.currrent_room == "cup_room":
		cup_game.start_game()
	else:
		handle_death("cup_game")
	


func handle_death(cause: String):
	var human_cause: String
	match cause:
		"monster":
			print("Youd be slimed rn")
			human_cause = "Blackjack"
		"stock":
			print("yep shouldve died by stock monster")
			human_cause = "Stock market"
			#play animation player jumpscare
		"cup_game":
			human_cause = "Cup Game"
			print("Cup game loss")
	death_ui.spawn_death_screen(cam.global_position)
	death_text.text = "Cause: " + human_cause
	sm_spawner.disable()
	get_tree().paused = true

func switch_room(new_room: String):
	sm_spawner.switch_room(new_room)
	match new_room:
		"cup_room":
			to_blackjack.area.input_pickable = false
			cam.create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC).tween_property(cam, "global_position", Vector2(-576.0, cam.global_position.y), 0.3).finished.connect(turn_blackjack_area_on)
			
			
		"blackjack":
			to_cup.area.input_pickable = false
			cam.create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC).tween_property(cam, "global_position", Vector2(576.0, cam.global_position.y), 0.3).finished.connect(turn_cup_area_on)
			
func turn_cup_area_on():
	to_cup.area.input_pickable = true

func turn_blackjack_area_on():
	to_blackjack.area.input_pickable = true
