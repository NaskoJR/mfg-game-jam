extends Node2D

var type: String
var texture
var is_hole: bool

var tween: Tween

func _ready() -> void:
	if is_hole:
		texture = load("res://Textures/Cards/" + "hole" + ".png")
	else:
		texture = load("res://Textures/Cards/" + type + ".png")
	%Sprite2D.texture = texture
