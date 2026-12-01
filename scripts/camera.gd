extends Camera2D

@export var player: Node2D
@onready var far = $far
@onready var walls = $walls

var best_y = 360
var fall_zone = 300
var max_drop = 800

func _process(_delta):
	if player.position.y < position.y:
		position.y = player.position.y
		best_y = position.y
	if player.position.y > position.y + fall_zone:
		position.y = player.position.y - fall_zone 
	position.y = min(position.y, best_y + max_drop)
	
	far.region_rect = Rect2(0, position.y * 0.25, 1280, 720)
	walls.region_rect = Rect2(0, position.y * 1.0, 1280, 720)
