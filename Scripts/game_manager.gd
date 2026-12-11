extends Node2D

@export var blackjack_monster: Node2D
@export var stock_market: Node2D


func _ready() -> void:
	blackjack_monster.death.connect(handle_death)
	stock_market.death.connect(handle_death)


func handle_death(cause: String):
	match cause:
		"monster":
			print("Youd be slimed rn")
		"stock":
			print("yep shouldve died by stock monster")
			#play animation player jumpscare
