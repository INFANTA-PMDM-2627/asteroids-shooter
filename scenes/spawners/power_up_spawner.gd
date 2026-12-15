extends Node2D

@export var power_up_scene: PackedScene
@onready var timer = $Timer

var x_min = 0
var x_max 
var y_min = 0
var y_max 


func _ready():
	x_max = get_viewport().size.x / 2
	y_max = get_viewport().size.y
	

func _on_timer_timeout():
	create_power_up()


func create_power_up():
	if GameManager.is_game_over:
		timer.stop()
		return
	
	var power_up_instance = power_up_scene.instantiate()
	add_child(power_up_instance)
	var random_x = randf_range(x_min, x_max)
	var random_y = randf_range(y_min, y_max)
	power_up_instance.position = Vector2(random_x, random_y)
