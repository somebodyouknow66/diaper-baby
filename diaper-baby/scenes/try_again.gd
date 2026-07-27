extends Node

@onready var panel: Panel = $Panel
@onready var label: Label = $Panel/Label



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = "Score: %d" % Score.score


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_start_pressed():
	get_tree().change_scene_to_file("res://scenes/texture_rect.tscn")
	Score.score = 0
