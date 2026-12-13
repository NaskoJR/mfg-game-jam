extends Node2D


@export var area: Area2D
var currrent_room := "blackjack"
var conditional_room := "blackjack"
var spawn_object: Node2D
var is_onscreen := false

func _ready() -> void:
	area.mouse_entered.connect(switch_screen)
	#game_manager.on_switch_rooms.connect(switch_room)
	
func switch_screen():
	if currrent_room == conditional_room:
		pass
	else:
		return
	if not is_onscreen:
		spawn_object.create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC).tween_property(spawn_object, "global_position", Vector2(576, 370), 0.3)
		is_onscreen = true
	else:
		spawn_object.create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC).tween_property(spawn_object, "global_position", Vector2(576, -300), 0.3)
		is_onscreen = false
		
		
func switch_room(new_room: String):
	currrent_room = new_room

func disable():
	visible = false
