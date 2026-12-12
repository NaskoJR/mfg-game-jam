extends Node2D
 
enum GameState { SETUP, SHUFFLING, GUESSING, FINISHED }
 
const CUP_COUNT := 3
 
## How many swaps the shuffle performs.
@export var swap_number: int = 6
## Speed (pixels/second) of the first swap.
@export var base_speed: float = 300.0
## Extra speed added for every swap after the first.
@export var speed_increase: float = 100.0
## How far (pixels) the cups arc above / below the straight line between them.
@export var arc_height: float = 100.0
 
var game_state := GameState.SETUP
var ball_cup: int
 
@onready var cups: Array[Node2D] = [$cup0, $cup1, $cup2]
 
 
func _ready() -> void:
	start_game()
 
 
func start_game() -> void:
	ball_cup = randi_range(0, CUP_COUNT - 1)
 
	# TODO: replace with a proper "put the ball under the cup" animation.
	# For now we just tint the ball cup red.
	cups[ball_cup].get_node("Sprite2D").modulate = Color.RED
 
	game_state = GameState.SHUFFLING
	await shuffle_cups()
 
	game_state = GameState.GUESSING
	print("Choose a cup!")
	
	await guess_cups()
 
 
func shuffle_cups() -> void:
	for i in swap_number:
		# Pick two different cups.
		var a := randi_range(0, CUP_COUNT - 1)
		var b := (a + randi_range(1, CUP_COUNT - 1)) % CUP_COUNT
 
		# Each swap is faster than the last.
		await swap_cups(a, b, base_speed + speed_increase * i)
 
 
## Swaps two cups: one arcs up, the other arcs down. Finishes when both have arrived.
func swap_cups(a: int, b: int, speed: float) -> void:
	var cup_a := cups[a]
	var cup_b := cups[b]
	var pos_a := cup_a.position
	var pos_b := cup_b.position
 
	# Both cups travel the same distance at the same speed, so they share a duration.
	var duration := pos_a.distance_to(pos_b) / speed
 
	# In Godot's 2D space, negative y is UP.
	var tween := create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_method(_move_along_arc.bind(cup_a, pos_a, pos_b, -arc_height), 0.0, 1.0, duration)
	tween.tween_method(_move_along_arc.bind(cup_b, pos_b, pos_a, arc_height), 0.0, 1.0, duration)
 
	await tween.finished
 
 
## Moves `cup` along a curved path from `from` to `to`.
## `t` goes from 0 to 1 and is supplied by the tween (bound arguments come after it).
## `height` is how far the curve bulges away from the straight line (negative = up).
func _move_along_arc(t: float, cup: Node2D, from: Vector2, to: Vector2, height: float) -> void:
	# A quadratic bezier only reaches half-way to its control point,
	# so double the offset to make `height` the real peak of the arc.
	var control := (from + to) / 2.0 + Vector2(0, height * 2.0)
 
	# Quadratic bezier: lerp between two lerps
	cup.position = from.lerp(control, t).lerp(control.lerp(to, t), t)
	
func guess_cups():
	print()
