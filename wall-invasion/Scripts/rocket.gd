extends RigidBody2D

@export var speed: int
var direction := Vector2.RIGHT
var death: Signal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(direction * speed * delta)
	if collision:
		var collided = collision.get_collider()
		
		if collided.is_in_group("bounceWall"):
			bouncing(collision)
		
	elif $WallCollision.disabled:
		$WallCollision.disabled = false


func bouncing(collision: KinematicCollision2D) -> void:
	$WallCollision.disabled = true
	
	var normal = collision.get_normal()
	direction = direction.bounce(normal)
	
	var distace_from_object: Vector2 = collision.get_position() - position
	var displacement = distace_from_object + distace_from_object.bounce(normal)
	
	#position += displacement
	move_and_collide(displacement)
	rotation = direction.angle()
	
