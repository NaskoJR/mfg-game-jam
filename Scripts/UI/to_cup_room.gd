extends Node2D

signal switch_room_signal
@export var area: Area2D

func _ready() -> void:
	area.mouse_entered.connect(emit_switch_room)
	
func emit_switch_room():
	
	switch_room_signal.emit("cup_room")
	
	
