extends Area2D
signal caught

var speed = 40
@onready var wave = $wave

func _physics_process(delta: float) -> void:
	position.y -= speed * delta 

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		caught.emit()

func _ready():
	var sway = create_tween().set_loops()
	sway.tween_property(wave, "position:x", -45.0, 2.0).set_trans(Tween.TRANS_SINE)
	sway.tween_property(wave, "position:x", -5.0, 2.0).set_trans(Tween.TRANS_SINE)
