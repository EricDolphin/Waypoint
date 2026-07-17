extends CharacterBody2D


const SPEED = 300
var dir : Vector2

func _physics_process(delta: float):
	velocity = dir * SPEED
	move_and_slide()

func _unhandled_input(event: InputEvent):
	dir.x = Input.get_axis("left", "right")
	dir.y = Input.get_axis("up", "down")
	dir = dir.normalized()

