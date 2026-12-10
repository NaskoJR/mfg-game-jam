extends Node2D

@export var blackjack_monster: Node2D

func _ready() -> void:
	blackjack_monster.death.connect(handle_death)


func handle_death(cause: String):
	match cause:
		"monster":
			print("Youd be slimed rn")
			pass
			#play animation player jumpscare
