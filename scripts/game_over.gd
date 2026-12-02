extends CanvasLayer

@onready var shade = $shade
@onready var face = $face
@onready var drone = $drone
@onready var restart_button = $restart_button
@onready var menu_button = $menu_button

var open_face = preload("res://assets/art/monstereyeopen.png")
var grin_face = preload("res://assets/art/monsternew.png")


func _ready():
	restart_button.pressed.connect(restart)
	menu_button.pressed.connect(go_to_menu)


func play():
	visible = true
	get_tree().paused = true
	drone.play()
	var fade = create_tween()
	fade.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	fade.set_parallel(true)
	fade.tween_property(shade, "color:a", 0.85, 0.4)
	fade.tween_property(face, "modulate:a", 1.0, 0.4)
	await get_tree().create_timer(0.3, true).timeout
	face.texture = open_face
	await get_tree().create_timer(0.3, true).timeout
	face.texture = grin_face
	var pop = create_tween()
	pop.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	pop.tween_property(face, "scale", Vector2(2.0, 2.0), 0.075)
	pop.tween_property(face, "scale", Vector2(1.8, 1.8), 0.075)
	await get_tree().create_timer(0.3, true).timeout
	restart_button.visible = true
	menu_button.visible = true

func restart():
	get_tree().paused = false
	get_tree().reload_current_scene()
	
func go_to_menu():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title.tscn")
	
func _process(_delta):
	if visible and Input.is_action_just_pressed("restart"):
		restart()
