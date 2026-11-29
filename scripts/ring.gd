extends Area2D

var full_size = 1.0


func _ready():
	scale = Vector2(0.05, 0.05)
	var grow_tween = create_tween()
	grow_tween.tween_property(self, "scale", Vector2.ONE * full_size, 0.5)
	grow_tween.tween_callback(queue_free)
	var fade_tween = create_tween()
	fade_tween.tween_property(self, "modulate:a", 0.0, 0.5)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("platforms"):
		body.light_up()
