extends Node2D
 
enum GameState { SETUP, SHUFFLING, GUESSING, FINISHED }
 
# so i was going to pass the area2d reference in the signal
# but connecting the signal directly also works
# so there are unused _area: Area2D references in every 'cup_clicked' method
# just don't worry about it
# good code is code that ships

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
var cup_timer: Timer
signal death(cause)
 
@onready var cups: Array[Node2D] = [$cup0, $cup1, $cup2]
@onready var cup_sprites: Array[Node2D] = [$cup0/cup0_render, $cup1/cup1_render, $cup2/cup2_render]

var home_positions: Array[Vector2] = [] # for moving each cup back after the game has been done
 
func _ready() -> void:
	for cup in cups:
		home_positions.append(cup.position)
	#start_game()

func start_game() -> void:
	ball_cup = randi_range(0, 2)
 
	# TODO: tween the ball into the cup sprite
	cup_sprites[ball_cup].play("PLACE_BALL")
	
	await get_tree().create_timer(1.0).timeout
 
	game_state = GameState.SHUFFLING
	await shuffle_cups()
	game_state = GameState.GUESSING
	print("Choose a cup!")
 
 
func shuffle_cups() -> void:
	for i in swap_number:
		# Pick two different cups
		var a := randi_range(0, 2)
		var b := (a + randi_range(1, 2)) % 3
 
		# make them faster each time
		await swap_cups(a, b, base_speed + speed_increase * i)
 
 
## swap the cups but uses arcs to make it actually visible and trackable to the player
func swap_cups(a: int, b: int, speed: float) -> void:
	var cup_a := cups[a]
	var cup_b := cups[b]
	var pos_a := cup_a.position
	var pos_b := cup_b.position
 
	# duration of both is the same cause they move the same
	var duration := pos_a.distance_to(pos_b) / speed
 
	#negative y is UP.
	var tween := create_tween().set_parallel(true) # parallel because we want them run at same time
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_method(_move_along_arc.bind(cup_a, pos_a, pos_b, -arc_height), 0.0, 1.0, duration)
	tween.tween_method(_move_along_arc.bind(cup_b, pos_b, pos_a, arc_height), 0.0, 1.0, duration)
 
	await tween.finished
 
## Moves cup
## t is in [0,1] and describes the progression of the tween (t = 1 means it is done)
## `height` is how far the max displacement is from a straight lineee (negative = up)
func _move_along_arc(t: float, cup: Node2D, from: Vector2, to: Vector2, height: float) -> void:
	# A quadratic bezier only reaches half-way to its control point,
	# so double the offset to make `height` the real peak of the arc.
	var control := (from + to) / 2.0 + Vector2(0, height * 2.0)
 
	# Quadratic bezier: lerp between two lerps
	cup.position = from.lerp(control, t).lerp(control.lerp(to, t), t)

func _cup_0_clicked(_area: Area2D) -> void:
	# check that we can actually guess things now
	if (game_state == GameState.GUESSING):
		if(ball_cup == 0):
			cup_sprites[0].play("REVEAL_BALL")
		else:
			cup_sprites[0].play("REVEAL_EMPTY")
			death.emit("cup_game")
		
		reset_game()

func _cup_1_clicked(_area: Area2D) -> void:
	# check that we can actually guess things now
	if (game_state == GameState.GUESSING):
		if(ball_cup == 1):
			cup_sprites[1].play("REVEAL_BALL")
		else:
			cup_sprites[1].play("REVEAL_EMPTY")
			death.emit("cup_game")
		
		reset_game()

func _cup_2_clicked(_area: Area2D) -> void:
	# check that we can actually guess things now
	if (game_state == GameState.GUESSING):
		if(ball_cup == 2):
			cup_sprites[2].play("REVEAL_BALL")
		else:
			cup_sprites[2].play("REVEAL_EMPTY")
			death.emit("cup_game")
		
		reset_game()

func reset_game():
	
	cup_timer.start(10 + (randi() % 4))
	game_state = GameState.FINISHED
	
	# move to home positions
	for i in range(3):
		cups[i].position = home_positions[i]
	
	
	
	
