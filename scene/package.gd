extends CharacterBody2D

const SPEED = 150.0
const GRAVITY = 1500.0

var rotationspeed = randf_range(-100, 100)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity.y = 100.0


func _physics_process(delta: float) -> void:
	rotation += rotationspeed * delta * 0.3
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()

	if global_position.y > 700.0:
		queue_free()
