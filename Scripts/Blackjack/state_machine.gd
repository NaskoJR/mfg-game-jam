extends Node
class_name StateMachine

@export var default_state: State

@onready var current_state = default_state

func _ready() -> void:
	for child in get_children():
		child.data = %Data
		child.state_machine = self

			

#Processing the virtual functions:
func _process(delta: float) -> void:
	current_state.update(delta)
	
func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)
	
func change_state(new_state: State):
	current_state.exit()
	current_state = new_state
	current_state.enter()
	
func _unhandled_input(event: InputEvent) -> void:
	current_state.handle_input(event)
