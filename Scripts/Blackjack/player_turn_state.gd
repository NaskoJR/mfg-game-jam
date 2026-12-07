extends State
class_name PlayerTurnState


func enter():
	data.upcard = data.pick_card(data.deck)
	data.hole_card.pick_card(data.deck)
	
	data.enemy_cards = [data.upcard, data.hole_card]
	
