extends Node2D

signal death

var player_stock = 0
var player_money = 1000

var stock_value = 100.0
var stock_change = 0.0

@export var stock_value_label: Label
@export var stock_owned: Label
@export var money: Label


@export var stock_line: Line2D
@export var buy_button: Button
@export var sell_button: Button
@export var timer: Timer

@export var decay_rate: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buy_button.button_down.connect(buy)
	sell_button.button_down.connect(sell)
	
	timer.start(0.1)
	timer.timeout.connect(update_stock)
	
func update_stock():
	if player_money < 0:
		death.emit("stock")
	var random_chance = randi() % 100 
	player_money -= decay_rate / 10
	money.text = "Money: " + str(player_money)
	
	
	if random_chance > 40:
		stock_change = randi() % 10
	else:
		stock_change = -(randi() % 10)
		
	stock_value += stock_change
	
	if stock_value > 125:
		stock_value = 30
	elif stock_value < 10:
		stock_value = 60
		
	stock_line.update_stock_line(stock_value)
	stock_value_label.text = "Stock value: " + str(stock_value)
	
func buy():
	if (player_money - stock_value) >= 0 and player_stock < 5:
		player_money -= stock_value
		player_stock += 1
		
	else:
		print("You can't buy any stock right now!")
	stock_owned.text = "Stock Owned: " + str(player_stock)
	money.text = "Money: " + str(player_money)
	
	
func sell():
	if player_stock != 0:
		player_money += stock_value
		player_stock -= 1
	else:
		print("You have no stock to sell!")
		
	stock_owned.text = "Stock Owned: " + str(player_stock)
	money.text = "Money: " + str(player_money)
