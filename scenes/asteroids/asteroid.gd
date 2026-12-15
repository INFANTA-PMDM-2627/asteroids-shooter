extends Area2D

@export var min_speed: float
@export var max_speed: float
@export var min_rotation_speed: float
@export var max_rotation_speed: float
@export var points: int
@export var explosion_scene: PackedScene

var random_speed
var random_rotation_speed


func _ready():
	random_speed = randf_range(min_speed, max_speed)
	random_rotation_speed = randf_range(min_rotation_speed, max_rotation_speed)


func _process(delta):
	position.x -= random_speed * delta
	rotation_degrees += random_rotation_speed * delta


func _on_area_entered(area):
	var is_laser = area.is_in_group("laser")
	var is_player =  area.is_in_group("player")
	
	if is_laser:
		GameManager.add_score(points)
	
	if is_laser or is_player:
		destroy()


func destroy():
	var explosion_instance = explosion_scene.instantiate()
	add_sibling(explosion_instance)
	explosion_instance.position = position
	queue_free()
