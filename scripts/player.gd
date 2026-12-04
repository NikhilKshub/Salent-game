extends CharacterBody2D

signal landed
var gravity = 1500
var bounce_speed = 883
var spring_speed = 1249
var steer_speed = 300
var on_spring = false
var landing_time = 0
var touch_direction = 0.0
var active_touch_index = -1

@onready var picture = $picture

func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed:
			if active_touch_index == -1:
				active_touch_index = event.index
				update_touch_direction(event.position.x)
		elif event.index == active_touch_index:
			active_touch_index = -1
			touch_direction = 0.0

	elif event is InputEventScreenDrag:
		if event.index == active_touch_index:
			update_touch_direction(event.position.x)


func update_touch_direction(touch_x):
	var midpoint = get_viewport().get_visible_rect().size.x / 2.0
	touch_direction = -1.0 if touch_x < midpoint else 1.0


func _physics_process(delta):
	landing_time -= delta
	velocity.y += gravity * delta
	var direction = Input.get_axis("move_left", "move_right")
	if active_touch_index != -1:
		direction = touch_direction
	velocity.x = direction * steer_speed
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
