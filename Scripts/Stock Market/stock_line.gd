extends Line2D

signal update


@onready var timer := %Timer
const start_x_pos := 974
var start_y_pos := 245

var pos_y_difference := 0
var pos_x_difference := 61


#func _ready() -> void:
#	timer.start(1)
#	timer.timeout.connect(update_stock_line)

func update_stock_line(stock_price: float):
	
	#var rand_num = randi() % 100
	#
	#if rand_num >= 50:
	#	pos_y_difference = 20
	#else:
	#	pos_y_difference = -20
	#
	#
	#timer.start(1)
	
	
	add_point(Vector2(start_x_pos, (-2*stock_price + 345)))
	start_y_pos += pos_y_difference
	
	var temp_points = self.points.duplicate()
	for point in range(len(self.points) - 1):
		
		temp_points[point].x -= pos_x_difference
		
	self.points = temp_points
	if len(self.points) == 11:
		temp_points.remove_at(0)
		self.points = temp_points
	
	
	
