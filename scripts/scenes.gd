extends Node

func restart():
	get_tree().paused = false
	get_tree().reload_current_scene()

func go_to_menu():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/title.tscn")

func go_to_game():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/game.tscn")
