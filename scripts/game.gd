extends Node2D

var platform_scene = preload("res://scenes/platform.tscn")
var ring_scene = preload("res://scenes/ring.tscn")
var spring_scene = preload("res://scenes/spring.tscn")
var spring_chance = 0.15
var top_y = 680
var last_x = 640
var min_gap = 80
var max_gap = 170
var max_step = 200
var extra_chance = 0.5
var scale_steps = [0, 2, 4, 7, 9]
var noise = 0
var noise_gain = 6
var noise_fade = 5
var base_speed = 56
var speed_factor = 1.0
var height_speed = 0.0045
var max_lead = 700
var spring_noise = 35
var spring_jump_count = 0
var spring_speed_bonus = 0.0
var survival_time = 90.0
var game_finished = false

@onready var note_player = $note_player
@onready var camera = $Camera2D
@onready var player = $player
@onready var monster = $monster
@onready var debug_label = $ui/debug_label
@onready var spring_player = $spring_player
@onready var game_over = $game_over
@onready var growl_player = $growl_player
@onready var roar_player = $roar_player
@onready var monster_eyes = $Camera2D/monster_eyes
@onready var survival_timer = $ui/survival_timer
@onready var game_win = $game_win
@onready var win_menu_button = $game_win/menu_button

func add_platform(x, y):
	var platform_to_add = platform_scene
	if randf() < spring_chance:
		platform_to_add = spring_scene
	var new_platform = platform_to_add.instantiate()
	new_platform.position = Vector2(x, y)
	add_child(new_platform)
	
func make_platform():
	var new_y = top_y - randf_range(min_gap, max_gap)
	var left_limit = max(200, last_x - max_step)
	var right_limit = min(1080, last_x + max_step)
	var new_x = randf_range(left_limit, right_limit)
	add_platform(new_x, new_y)
	top_y = new_y
	last_x = new_x
	
	if randf() < extra_chance:
		var extra_x = randf_range(200, 1080)
		if abs(extra_x - new_x) > 250:
			add_platform(extra_x, new_y)
	
func make_ring():
	var new_ring = ring_scene.instantiate()
	new_ring.position = player.position
	new_ring.full_size = 1.25
	if player.on_spring:
		new_ring.full_size = 1.8
	add_child(new_ring)
	
func _process(delta):
	if not game_finished:
		survival_time = max(survival_time - delta, 0.0)
		survival_timer.text = str(int(ceil(survival_time)))
		if survival_time <=0:
			finish_run()
			return
	noise = max(noise - noise_fade * delta, 0)
	monster.speed = base_speed + (680 - camera.best_y) * height_speed + noise * speed_factor + spring_speed_bonus
	monster.position.y = min(monster.position.y, camera.best_y + max_lead)
	while top_y > camera.position.y - 600:
		make_platform()
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	debug_label.text = "noise: " + str(int(noise)) + " speed: " + str(int(monster.speed)) + " gap: " + str(int(monster.position.y - player.position.y))
	
func play_note():
	var height = 680 - player.position.y
	var index = int(height / 100) % 10
	var degree = index % 5
	var octave = int(index / 5.0)
	var semitones = scale_steps[degree] + 12 * octave
	note_player.pitch_scale = pow(2, semitones / 12.0)
	note_player.play()
	
func play_spring():
	if player.on_spring:
		spring_player.play()

func play_monster_cue():
	if not player.on_spring:
		return
	spring_jump_count += 1
	if spring_jump_count == 1:
		growl_player.play()
		spring_speed_bonus += 2
	elif spring_jump_count == 5:
		roar_player.play()
		reveal_monster_eyes()
		spring_speed_bonus += 6

func _ready():
	player.landed.connect(make_ring)
	player.landed.connect(play_note)
	player.landed.connect(add_noise)
	monster.caught.connect(on_caught)
	player.landed.connect(play_spring)
	player.landed.connect(play_monster_cue)
	survival_timer.text = "90"
	win_menu_button.pressed.connect(go_to_menu)
	
func on_caught():
	game_over.call_deferred("play")
	
func add_noise():
	if player.on_spring:
		noise = min(noise + spring_noise, 100)
	else:
		noise = min(noise + noise_gain, 100)
		
func reveal_monster_eyes():
	monster_eyes.visible = true
	monster_eyes.modulate.a = 0.0
	monster_eyes.play("reveal")
	var reveal_tween = create_tween()
	reveal_tween.tween_property(monster_eyes, "modulate:a", 1.0, 0.5)
	await get_tree().create_timer(4.0).timeout
	var hide_tween = create_tween()
	hide_tween.tween_property(monster_eyes, "modulate:a", 0.0, 1.0)
	await hide_tween.finished
	monster_eyes.visible = false

func finish_run():
	game_finished = true
	game_win.visible = true
	get_tree().paused = true
	
func go_to_menu():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title.tscn")
