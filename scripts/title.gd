extends Node2D

@onready var cursor_light = $cursor_light
@onready var play_button = $play_button
@onready var mute_button = $mute_button
@onready var click_player = $click_player

func _ready():
	play_button.mouse_entered.connect(button_hover)
	play_button.mouse_exited.connect(button_exit)
	mute_button.mouse_entered.connect(button_hover)
	mute_button.mouse_exited.connect(button_exit)
	play_button.pressed.connect(click_sound)
	mute_button.pressed.connect(click_sound)
	play_button.pressed.connect(start_game)
	mute_button.pressed.connect(toggle_sound)
	
func button_hover():
	cursor_light.energy = 2.2
	
func button_exit():
	cursor_light.energy = 1.2
	
func click_sound():
	click_player.pitch_scale = 1.5
	click_player.play()

func start_game():
	get_tree().create_timer(0.25).timeout.connect(go_to_game)

func go_to_game():
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	

func toggle_sound():
	AudioServer.set_bus_mute(0, not AudioServer.is_bus_mute(0))
	if AudioServer.is_bus_mute(0):
		mute_button.text = "Sound: off"
	else:
		mute_button.text = "Sound: on"

func _process(delta: float) -> void:
	cursor_light.position = get_global_mouse_position()
