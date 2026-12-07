extends State
class_name PlayerTurnState

#Start of the game. just sets up
func enter():
	data.upcard = data.pick_card(data.deck)
	data.hole_card.pick_card(data.deck)
	
	data.enemy_cards = [data.upcard, data.hole_card]
	data.enemy_value = data.calculate_value(data.enemy_cards)
	
	
	data.player_cards = [data.pick_card(data.deck), data.pick_card(data.deck)]
	data.player_value = data.calculate_value(data.player_cards)
