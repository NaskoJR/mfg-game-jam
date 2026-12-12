extends Area2D
signal cup_click_signal(area: Area2D)

func _input_event(_viewport: Viewport, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		cup_click_signal.emit(self) # emit a reference to this area2d when it is clicked
