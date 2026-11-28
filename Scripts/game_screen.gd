extends Node2D

var score = 0
var time_left = 60.0
var carrying_mail: bool = false

#@onready var boat: Node2D = $"boat"

@onready var score_label = $"UI/score label"
@onready var timer_label = $"UI/timer label"

func _process(delta: float) -> void:
	time_left -= delta
	timer_label.text = "Time Left to Deliver Mail: " + str(int(time_left))
	
	if time_left <= 0:
		get_tree().change_scene_to_file("res://Scenes/opening.tscn")
	
func _on_dock_a_body_entered(body: CharacterBody2D) -> void:
	if body.name == "boat" and carrying_mail:
		carrying_mail = false
		score += 1
		time_left += 10
		score_label.text = "Deliveries: " + str(score)
