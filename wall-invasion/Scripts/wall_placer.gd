extends Node2D

@export var radius: float
@export var circle_color: Color
@export var filled: bool
@export var edge_size: float

var ghost_direction: Vector2
var mouse_position: Vector2
var max_ghost_position: Vector2

var bounce_wall_container: Node2D

var can_place_wall: bool
var walls: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bounce_wall_container = get_tree().get_first_node_in_group("bounceWallContainer")
	walls = $".".owner.walls
	
	if bounce_wall_container == null:
		print("ERROR: no bounce wall container in scene")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	mouse_position = get_global_mouse_position()
	ghost_direction = mouse_position - global_position
	max_ghost_position = ghost_direction.limit_length(radius)
	
	$GhostWall.global_position = max_ghost_position
	
	can_place_wall = Input.is_action_just_pressed("place_wall") and $GhostWall.correct_place
	
	if can_place_wall and walls > 0:
		bounce_wall_container.add_child($GhostWall.placed_wall())
		walls -= 1
		print(walls)
