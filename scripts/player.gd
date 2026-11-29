extends CharacterBody2D

signal landed
var gravity = 1500
var bounce_speed = 883
var spring_speed = 1249
var steer_speed = 300
var on_spring = false

func _physics_process(delta):
	velocity.y += gravity * delta
	velocity.x = Input.get_axis("move_left", "move_right") * steer_speed
	move_and_slide()
	position.x = wrapf(position.x, 0, 1280)
	if is_on_floor():
		var landed_platform = get_last_slide_collision().get_collider()
		on_spring = landed_platform.is_in_group("springs")
		landed.emit()
		if on_spring:
			landed_platform.get_node("picture").play("spring_stretch")
			velocity.y = -spring_speed
		else:
			velocity.y = -bounce_speed
