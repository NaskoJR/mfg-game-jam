extends State
class_name PlayerTurnState

@export var hit_button: Button
@export var stand_button: Button
@export var card_spawner: Node2D

@export var enemy_score: Label
@export var player_score: Label
@export var timeout_timer: Timer

func _ready() -> void:
	await %StateMachine.ready
	timeout_timer.timeout.connect(go_to_lose)
	enter()

#Start of the game. just sets up
func enter():
	hit_button.button_down.connect(handle_hit)
	stand_button.button_down.connect(handle_stand)
	
	data.upcard = data.pick_card(data.deck)
	enemy_score.text = "Enemy Score: " + str(data.calculate_value([data.upcard])) + " + ?"
	card_spawner.spawn_card("enemy", data.upcard)
	
	data.hole_card = data.pick_card(data.deck)
	card_spawner.spawn_card("enemy", data.hole_card)
	
	data.enemy_cards = [data.upcard, data.hole_card]
	data.enemy_value = data.calculate_value(data.enemy_cards)
	
	
	data.player_cards = [data.pick_card(data.deck), data.pick_card(data.deck)]
	card_spawner.spawn_card("player", data.player_cards[0])
	card_spawner.spawn_card("player", data.player_cards[1])
	data.player_value = data.calculate_value(data.player_cards)
	
	player_score.text = "Player Score: " + str(data.player_value)
	
	print("player value: " + str(data.player_value))
	
	timeout_timer.start(12)
	
	

func handle_hit():
	data.player_cards.append(data.pick_card(data.deck))
	card_spawner.spawn_card("player", data.player_cards[-1])
	data.player_value = data.calculate_value(data.player_cards)
	
	player_score.text = "Player Score: " + str(data.player_value)
	
	if len(data.player_cards) >= 5 and data.player_value <= 21:
		state_machine.change_state(%EnemyTurnState)
		
	if data.player_value >= 21:
		state_machine.change_state(%EnemyTurnState)
		
	print("player value: " + str(data.player_value))
	
	
func go_to_lose():
	state_machine.change_state(%PlayerLostState)
	
func handle_stand():
	state_machine.change_state(%EnemyTurnState)
	
func exit():
	hit_button.button_down.disconnect(handle_hit)
	stand_button.button_down.disconnect(handle_stand)
	timeout_timer.stop()
