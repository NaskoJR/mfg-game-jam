extends Node2D

# so the game like what the game doing right now
enum GameState {
	SETUP,
	SHUFFLING,
	GUESSING,
	FINISHED
}

# we want the swaps to get faster as they keep going,
# and also be able to change the number of swaps that happen even
@export var time_between_swaps: int
@export var swap_number: int

# we fin setting bro up rn
var game_state = GameState.SETUP

# so which cup got dat boi in bro
var ball_cup: int

# the cups
@onready var cups = [$cup0,$cup1,$cup2]

# we wan fin start the game
func _ready():
	start_game()

func start_game():
	# which cup got dat boi in bro
	ball_cup = randi_range(0, 2)

	# TODO: make animation to put ball in bro (i need to draw this)

	# we are now shuffling the cups
	game_state = GameState.SHUFFLING

	shuffle_cups()

func shuffle_cups():
	# Shuffle n times
	for i in range(swap_number):
		var a = 0
		var b = 0

		while a == b:
			a = randi_range(0, 2)
			b = randi_range(0, 2)

		await swap_cups(a, b, 400*i) # the swaps accelerate with the number of them you do

	game_state = GameState.GUESSING
	print("Choose a cup!")

func swap_cups(a: int, b: int, speed: int):

	var pos_a = cups[a].position
	var pos_b = cups[b].position
	
	# move bro
	var tween_a = move_cup_arc(cups[a],pos_a,pos_b,200,speed)

	# move bro
	var tween_b = move_cup_arc(cups[b],pos_b,pos_a,-200,speed)

	# cause they are the same thing we only need to wait for one
	await tween_a.finished


# so to actually make the cups move (one moves in an upwards arc, one moves downwards), we fin gon use
# bezier curves (just look bro up but it's a degree 3 -> three control points) 

func move_cup_arc(cup: Node2D, start: Vector2, end: Vector2, height: float, speed: float):
	
	# calculate the point in the middle (the top / bottom of the arc)
	var midpoint = (start-end) / 2 + Vector2(0,height)
	
	# we wan fin get distance and duration in seconds for bro splish
	var distance = start.distance_to(end)
	var duration = distance / speed
	
	var tween = create_tween()

	tween.tween_method(
		func(t: float):
			var pos = (
				pow(1 - t, 2) * start
				+ 2 * (1 - t) * t * midpoint
				+ pow(t, 2) * end
			) # this is just the bezier curve formula

			cup.position = pos,
		0.0,
		1.0, # again, the bezier curve formula, the parameter is in [0,1]
		duration
	)
	return tween
