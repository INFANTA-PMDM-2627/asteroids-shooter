class_name Player

extends CharacterBody2D

@export var laser_scene: PackedScene
@export var speed: float


func _physics_process(_delta):
	if GameManager.is_game_over:
		return
	
	if Input.is_action_just_pressed("shoot"):
		create_laser()
	
	process_inputs()
	move_and_slide()


func process_inputs():
	var y_input = Input.get_axis("up", "down")
	var x_input = Input.get_axis("left", "right")
	velocity = Vector2(x_input, y_input) * speed


func create_laser():
	var laser_instance = laser_scene.instantiate()
	get_parent().add_child(laser_instance)
	laser_instance.position = position


func _on_detection_area_area_entered(area):
	if area.is_in_group("asteroids"):
		GameManager.set_is_game_over(true)
		queue_free()
		
