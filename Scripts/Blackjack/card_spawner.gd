extends Node2D

@export var card_container: Node

var e_card_spawns: Array
var p_card_spawns: Array
var card := preload("res://Scenes/card.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	e_card_spawns = $EnemyCardLocations.get_children()
	p_card_spawns = $PlayerCardLocations.get_children()



func reset():
	print("reset!")
	
	for child in card_container.get_children():
		child.queue_free()
	e_card_spawns = $EnemyCardLocations.get_children()
	p_card_spawns = $PlayerCardLocations.get_children()
	

func spawn_card(side, value):
	var new_card := card.instantiate()
	if side == "player":
		new_card.type = value
		new_card.position = p_card_spawns[0].position
		p_card_spawns.remove_at(0)
		
	elif side == "enemy":
		if len(e_card_spawns) == 4:
			new_card.type = "hole"
		else:
			new_card.type = value
		new_card.position = e_card_spawns[0].position
		e_card_spawns.remove_at(0)
	
	card_container.add_child(new_card)
	
