extends Node2D

@export var start: Node2D
@export var end: Node2D

var start_pos: Vector2
var end_pos: Vector2


func _ready() -> void:
	if start == null:
		print("ERROR: no start node in level")
	else:
		start_pos = start.global_position
		$CreatureRat.position = start_pos
	
	if end == null:
		print("ERROR: no end node in level")
	else:
		end_pos = end.global_position
	
