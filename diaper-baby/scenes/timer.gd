extends Node
@onready var timer: Timer = $Panel/Timer

@onready var label: Label = $Panel/Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()

func time_left():
	var remaining_time = timer.time_left
	var minute = int(remaining_time / 60)
	var second = int(remaining_time) % 60
	return [minute, second]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	label.text = "%02d:%02d" % time_left()
