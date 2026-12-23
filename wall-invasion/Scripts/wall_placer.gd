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
var og_zoom: Vector2
var camera: Camera2D
var og_camera_position: Vector2


func _ready() -> void:
	bounce_wall_container = $"..".bounce_wall_container
	camera =                $"..".camera as Camera2D

	
	if bounce_wall_container == null:
		print("ERROR: no asigned bounce wall container in scene. 
		Please asign a bounce wall container in the CreatureRat node.")
	
	if camera == null:
		print("ERROR: no assigned camera in scene. 
		Please asign a camera in the CreatureRat node")
	else:
		og_camera_position = camera.position
		print(camera.position)
		og_zoom =            camera.zoom


func camera_zoom(zoom_in: bool) -> void:
	var tween = get_tree().create_tween()
	tween.set_parallel(true)
	
	var camera_destination: Vector2
	var zoom_destination: Vector2
	var vector_ratio: float = 1 - (og_zoom.x / $"..".zoom)
	var camera_to_rat: Vector2 = global_position - og_camera_position
	
	if zoom_in:
		camera_destination = og_camera_position + camera_to_rat * vector_ratio
		zoom_destination = Vector2($"..".zoom, $"..".zoom)
	else:
		camera_destination = og_camera_position
		zoom_destination = og_zoom
	
	
	tween.tween_property(camera, "zoom", zoom_destination, $"..".zoom_time)
	tween.tween_property(camera, "position", camera_destination, $"..".zoom_time)



func enter_wall_placement() -> void:
	move_ghost_wall()
	$MenuSfx.pitch_scale = 1
	$MenuSfx.play()
	camera_zoom(true)
	is_in_wall_placer =  true
	$".".visible =       true
	Engine.time_scale =  $"..".slow_down


func exit_wall_placement() -> void:
	camera_zoom(false)
	is_in_wall_placer =  false
	$".".visible =       false
	Engine.time_scale =  1


func wall_placement() -> void:
	if Input.is_action_just_pressed("place_wall"):
		var overlapping_walls = $GhostWall.overlapping_walls as Array[Node2D]
		if overlapping_walls.size() == 0:
			can_place_wall = $"..".walls > 0 and $GhostWall.correct_place
			
			if can_place_wall:
				$WallPlaceSfx.play()
				bounce_wall_container.add_child($GhostWall.placed_wall())
				$"..".walls -= 1
				exit_wall_placement()
			elif $"..".walls <= 0:
				$OutaWalls.play()
		else:
			for wall in overlapping_walls:
				wall.queue_free()
			$PickUpSfx.play()
			$"..".walls += overlapping_walls.size()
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
			$MenuSfx.pitch_scale = 0.7
			$MenuSfx.play()
			exit_wall_placement()
	else:
		if Input.is_action_just_pressed("toggle_wall_placing"):
			enter_wall_placement()
