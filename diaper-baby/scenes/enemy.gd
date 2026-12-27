extends CharacterBody2D
@onready var side_collision: CollisionShape2D = $side/CollisionShape2D
@onready var top_collision: CollisionShape2D = $top/CollisionShape2D
@onready var collision: CollisionShape2D = $CollisionShape2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var spawn_position: Vector2

func _ready() -> void:
	spawn_position = global_position

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta







func _on_eating_side_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.queue_free()
		get_tree().change_scene_to_file("res://scenes/try_again.tscn")
