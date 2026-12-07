extends Node2D






func pick_card(current_deck: Array) -> String:
	var temp = current_deck.pick_random()
	current_deck.erase(temp)
	return temp

func get_card_value(card: String):
	var value: int
	match card:
		"Q", "K", "J":
			value = 10
		"A":
			value = -1
		_:
			value = int(card)
	return value

	
