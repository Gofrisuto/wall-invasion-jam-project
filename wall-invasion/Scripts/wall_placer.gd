extends Node2D


@export_subgroup("circle options")
@export var radius: float
@export var circle_color: Color
@export var filled: bool
@export var edge_size: float

var mouse_position: Vector2
var mouse_direction: Vector2
var max_ghost_position: Vector2

var bounce_wall_container: Node2D

var can_place_wall: bool
var is_in_wall_placer := false
var walls: int


func _ready() -> void:
	bounce_wall_container = $"..".bounce_wall_container
	walls = $"..".walls
	
	if bounce_wall_container == null:
		print("ERROR: no bounce wall container in scene")


func enter_wall_placement() -> void:
	move_ghost_wall()
	is_in_wall_placer =  true
	$".".visible =       true


func exit_wall_placement() -> void:
	is_in_wall_placer =  false
	$".".visible =       false


func wall_placement() -> void:
	if Input.is_action_just_pressed("place_wall"):
		var overlapping_walls = $GhostWall.overlapping_walls as Array[Node2D]
		if overlapping_walls.size() == 0:
			can_place_wall = walls > 0 and $GhostWall.correct_place
			
			if can_place_wall:
				bounce_wall_container.add_child($GhostWall.placed_wall())
				walls -= 1
				exit_wall_placement()
				#print(walls)
		else:
			for wall in overlapping_walls:
				wall.queue_free()
			walls += overlapping_walls.size()
			exit_wall_placement()


func move_ghost_wall() -> void:
	mouse_position = get_global_mouse_position()
	mouse_direction = mouse_position - global_position
	max_ghost_position = mouse_direction.normalized() * radius
	
	if mouse_direction.length_squared() > radius * radius:
		$GhostWall.position = max_ghost_position
	else:
		$GhostWall.position = mouse_direction


func _process(_delta: float) -> void:
	if is_in_wall_placer:
		move_ghost_wall()
		wall_placement()
		if Input.is_action_just_pressed("toggle_wall_placing"):
			exit_wall_placement()
	else:
		if Input.is_action_just_pressed("toggle_wall_placing"):
			enter_wall_placement()
