extends Control

@onready var final_score_label = %FinalScoreLabel


func _process(_delta):
	if GameManager.is_game_over:
		visible = true
		final_score_label.text = "Your score: " + str(GameManager.score)
