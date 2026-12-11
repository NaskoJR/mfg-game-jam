extends Node2D

@export var blackjack_monster: Node2D
@export var stock_market: Node2D
@export var sm_spawner: Node2D


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	sm_spawner.spawn_object = stock_market
	
	blackjack_monster.death.connect(handle_death)
	stock_market.death.connect(handle_death)


func handle_death(cause: String):
	match cause:
		"monster":
			print("Youd be slimed rn")
		"stock":
			print("yep shouldve died by stock monster")
			#play animation player jumpscare
