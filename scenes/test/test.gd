extends Node2D

var count = 0
var dice_number = 0

func _ready():
	while dice_number != 6:
		dice_number = randi_range(1, 6)
		print(dice_number)
		
