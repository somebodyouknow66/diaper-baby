extends CanvasLayer

@onready var timer: Timer = $time/Timer
@onready var timeLabel: Label = $time/Label
@onready var scoreLabel: Label = $score/Label
@onready var scoreTimer: Timer = $score/scoreTimer


func _ready() -> void:
	timer.start()
	scoreTimer.start()

func time_left():
	var remaining_time = timer.time_left
	var minute = int(remaining_time / 60)
	var second = int(remaining_time) % 60
	return [minute, second]

func _process(delta):
	timeLabel.text = "%02d:%02d" % time_left()
	scoreLabel.text = "Score: %d" % Score.score
	
	
func _on_timer_timeout() -> void:
	scoreTimer.stop()
	get_tree().change_scene_to_file("res://scenes/try_again.tscn")

func _on_score_timer_timeout() -> void:
	Score.score += 1
