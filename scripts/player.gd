extends CharacterBody2D

signal landed
var gravity = 1500
var bounce_speed = 883
var spring_speed = 1249
var steer_speed = 300
var on_spring = false
var landing_time = 0

@onready var picture = $picture

func _physics_process(delta):
	landing_time -= delta
	velocity.y += gravity * delta
	velocity.x = Input.get_axis("move_left", "move_right") * steer_speed
	move_and_slide()
	position.x = clampf(position.x, 130, 1150)
	if is_on_floor():
		var landed_platform = get_last_slide_collision().get_collider()
		on_spring = landed_platform.is_in_group("springs")
		landing_time = 0.1
		landed.emit()
		if on_spring:
			landed_platform.get_node("picture").play("spring_stretch")
			velocity.y = -spring_speed
		else:
			velocity.y = -bounce_speed
	if landing_time > 0:
		picture.play("landing")
	elif velocity.y < 0:
		if on_spring:
			picture.play("spin")
		else:
			picture.play("jump")
	else:
		picture.play("idle")
	if picture.animation == "spin":
		picture.rotation += 8 * delta
	else:
		picture.rotation = 0
	if velocity.x != 0:
		picture.flip_h = velocity.x < 0 
