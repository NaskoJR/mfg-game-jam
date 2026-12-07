extends Node2D


const CARDS = [
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K"
];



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

	
