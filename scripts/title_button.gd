extends Button

var tween: Tween

func _ready():
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)
	
func scale_to(size: Vector2, seconds: float):
	if tween and tween.is_running():
		tween.kill()
	tween = create_tween()
	tween.tween_property(self, "scale", size, seconds)
	
func _on_mouse_entered():
	scale_to(Vector2(1.1, 1.1), 0.1)
	
func _on_mouse_exited():
	scale_to(Vector2.ONE, 0.1)
	
func _on_button_down():
	scale_to(Vector2(1.2, 0.85), 0.06)
	
func _on_button_up():
	scale_to(Vector2(1.1, 1.1), 0.1)
