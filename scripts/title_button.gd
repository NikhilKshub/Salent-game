extends Button


func _ready():
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)


func _on_mouse_entered():
	create_tween().tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)


func _on_mouse_exited():
	create_tween().tween_property(self, "scale", Vector2.ONE, 0.1)


func _on_button_down():
	create_tween().tween_property(self, "scale", Vector2(1.2, 0.85), 0.06)


func _on_button_up():
	create_tween().tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)
