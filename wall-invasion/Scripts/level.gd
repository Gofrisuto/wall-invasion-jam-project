extends Node2D

@export var start: Node2D
@export var end: Node2D
@export var path_to_itself: String
@export var restart_time := 0.3
@export var is_tutorial := false
var is_menu = false

var start_pos: Vector2
var end_pos: Vector2


func _ready() -> void:
	if is_tutorial:
		Global.changed_to_tutorial()
	else:
		Global.changed_to_default()
	if start == null:
		print("ERROR: no assigned start node in level")
	else:
		start_pos = start.global_position
		$CreatureRat.position = start_pos
	
	if end == null:
		print("ERROR: no assigned end node in level")
	else:
		end_pos = end.global_position
	
	if path_to_itself.is_empty():
		print("ERROR: level's path wasn't assigned to. 
		Restart won't work")


func restart(_body: Node2D = null) -> void:
	$UI.restart(path_to_itself, restart_time)
	
