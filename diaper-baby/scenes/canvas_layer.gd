extends CanvasLayer


@onready var scoreLabel: Label = $score/Label
@onready var scoreTimer: Timer = $score/scoreTimer


func _ready() -> void:
	scoreTimer.start()


func _process(delta):
	scoreLabel.text = "Score: %d" % Score.score
	
	
func _on_timer_timeout() -> void:
	scoreTimer.stop()
	get_tree().change_scene_to_file("res://scenes/try_again.tscn")

func _on_score_timer_timeout() -> void:
	Score.score += 1
