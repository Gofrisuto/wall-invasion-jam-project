extends Area2D

@export var bounce_wall_scene: PackedScene
@export var rotate_at_all := true
@export var scroll_rotate: bool
@export var rotate_per_scroll: float

var correct_place := true
var overlapping_walls: Array[Node2D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if bounce_wall_scene == null:
		print("ERROR: no bounce wall reference in ghost_wall")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if rotate_at_all:
		if scroll_rotate:
			scroll_rotation()
		else:
			press_rotation()
	
	overlapping_walls = $BounceWallChecker.get_overlapping_bodies()


func _on_body_entered(_body: Node2D) -> void:
	$Sprite2D.modulate = Color.RED
	correct_place = false


func _on_body_exited(_body: Node2D) -> void:
	$Sprite2D.modulate = Color.WHITE
	correct_place = true


func scroll_rotation() -> void:
	if Input.is_action_just_pressed("scroll_rotate_right"):
		rotate(-deg_to_rad(rotate_per_scroll))
	
	if Input.is_action_just_pressed("scroll_rotate_left"):
		rotate(deg_to_rad(rotate_per_scroll))


func press_rotation() -> void:
	if Input.is_action_just_pressed("press_rotate"):
		rotate(deg_to_rad(45))


func placed_wall() -> StaticBody2D:
	var bounce_wall = bounce_wall_scene.instantiate() as StaticBody2D
	bounce_wall.global_position = global_position
	bounce_wall.global_rotation = global_rotation
	return bounce_wall
