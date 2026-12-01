extends Area2D

var full_size = 1.0
@onready var picture = $picture
@onready var light = $PointLight2D

func _ready():
	scale = Vector2(0.05, 0.05)
	picture.play("wave")
	picture.modulate.a = 0.28
	var grow_tween = create_tween()
	grow_tween.tween_property(self, "scale", Vector2.ONE * full_size, 0.5)
	var fade_tween = create_tween()
	fade_tween.tween_property(picture, "modulate:a", 0.0, 0.5)
	var light_tween = create_tween()
	light_tween.tween_property(light, "energy", 0.0, 3.0)
	light_tween.tween_callback(queue_free)
