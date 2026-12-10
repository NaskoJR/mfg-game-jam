extends Node

const CARDS = [
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K",
  "A", "2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K"
]

var deck = CARDS.duplicate()

var upcard: String
var hole_card: String
var enemy_cards: Array
var enemy_value: int

var player_cards: Array
var player_value: int


#picks a card from the deck and removes it
func pick_card(current_deck: Array) -> String:
	var temp = current_deck.pick_random()
	current_deck.erase(temp)
	return temp

#gets individual card value. if ace return -1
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

#gets value of total hand
func calculate_value(cards: Array) -> int: #im so fucking sorry for the nesting
	var total := 0
	var aces = 0
	for card in cards:
		var card_value = get_card_value(card)
		if card_value == -1: #card is an ace
			aces += 1
		else:
			total += card_value
	for i in range(aces):
		if (21 - (total + 11)) >= 0:
			total += 11
		else:
			total += 1			
	return total
		
func reset():
	deck = CARDS.duplicate()
	upcard = ""
	hole_card = ""
	enemy_cards = []
	enemy_value = 0
	player_cards = []
	player_value = 0
