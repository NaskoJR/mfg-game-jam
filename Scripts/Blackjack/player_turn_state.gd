extends State
class_name PlayerTurnState

@export var hit_button: Button
@export var stand_button: Button


func _ready() -> void:
	hit_button.button_down.connect(handle_hit)
	stand_button.button_down.connect(handle_stand)

#Start of the game. just sets up
func enter():
	data.upcard = data.pick_card(data.deck)
	data.hole_card.pick_card(data.deck)
	
	data.enemy_cards = [data.upcard, data.hole_card]
	data.enemy_value = data.calculate_value(data.enemy_cards)
	
	
	data.player_cards = [data.pick_card(data.deck), data.pick_card(data.deck)]
	data.player_value = data.calculate_value(data.player_cards)
	
	hit_button.button_down.connect(handle_hit)
	stand_button.button_down.connect(handle_stand)
	
	

func handle_hit():
	data.player_cards.append(data.pick_card(data.deck))
	data.player_value = data.calculate_value(data.player_cards)
	
	if len(data.player_cards) >= 5 and data.player_value <= 21:
		state_machine.change_state(%PlayerLoseState)
	pass
	
func handle_stand():
	state_machine.change_state(%EnemyTurnState)
	
