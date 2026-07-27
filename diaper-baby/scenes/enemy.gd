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



func _on_side_body_entered(body):
	if body.name == "CharacterBody2D":
			body.queue_free()
			get_tree().change_scene_to_file("res://scenes/try_again.tscn")


func _on_top_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		Score.score += 25
		visible = false
		side_collision.set_deferred("disabled", true)
		top_collision.set_deferred("disabled", true)
		collision.set_deferred("disabled", true)
		set_physics_process(false)
		set_process(false)
		
		await get_tree().create_timer(3.0).timeout
		
		global_position = spawn_position
		
		visible = true
		side_collision.disabled = false
		top_collision.disabled = false
		collision.disabled = false
		set_physics_process(false)
		set_process(true)
		
