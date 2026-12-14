extends CharacterBody2D

@export var speed = 200.0
var is_dead = false

func _physics_process(delta):
	if is_dead:
		velocity.x = 0
		velocity.y = 500
		move_and_slide()
		return;
		
	position.x = clamp(position.x, 0, 790)
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
		
		
	

	velocity = direction.normalized() * speed
	move_and_slide()
func die():
	is_dead = true;
