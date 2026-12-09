extends Node2D

var type: String
var texture


func _ready() -> void:
	texture = load("res://Textures/Cards/" + type + ".png")
	%Sprite2D.texture = texture
