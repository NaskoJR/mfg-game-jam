extends State
class_name EnemyTurnState

@export var card_spawner: Node
@export var card_container: Node
@export var timer: Timer

@export var enemy_score: Label

var decision_time = 1.0


func _ready() -> void:
	timer.timeout.connect(play)

func enter():
	timer.start(decision_time)
	for card in card_container.get_children():
		if card.is_hole:
			card.get_children()[0].texture = load("res://Textures/Cards/" + card.type + ".png")
			enemy_score.text = "Enemy Score: " + str(data.enemy_value)

func play():	
	if len(data.player_cards) >= 5 and data.player_value <= 21:
		state_machine.change_state(%PlayerWinState)
		return
	
	if data.enemy_value <= 17:
		data.enemy_cards.append(data.pick_card(data.deck))
		data.enemy_value = data.calculate_value(data.enemy_cards)
		card_spawner.spawn_card("enemy", data.enemy_cards[-1])
		
		enemy_score.text = "Enemy Score: " + str(data.enemy_value)
		
		timer.start(decision_time)
		return
	
	print("Enemy value: " + str(data.enemy_value))		
	
	if len(data.enemy_cards) >= 5 and data.enemy_value <= 21:
		state_machine.change_state(%PlayerLostState)
		timer.stop()
		return
		
	if data.enemy_value == data.player_value:
		state_machine.change_state(%PlayerWinState)
		return
	if data.enemy_value <= 21 and data.player_value <= 21:
		if data.enemy_value < data.player_value:
			state_machine.change_state(%PlayerWinState)
			return
		else:
			state_machine.change_state(%PlayerLostState)
			return
	elif data.enemy_value > 21 and data.player_value > 21:
		if data.enemy_value < data.player_value:
			state_machine.change_state(%PlayerLostState)
			return
		else:
			state_machine.change_state(%PlayerWinState)
			return
	elif data.enemy_value <= 21 and data.player_value > 21:
		state_machine.change_state(%PlayerLostState)
		return
	elif data.enemy_value > 21 and data.player_value <= 21:
		state_machine.change_state(%PlayerWinState)
		return
		
	
	timer.start(decision_time)
#		if bad_game:
#			game = good
#		jiggle_physics = True
#		good_graphics = True
