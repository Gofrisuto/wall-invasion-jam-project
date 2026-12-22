extends RigidBody2D

@export var speed: int
var direction := Vector2.RIGHT
var can_die := false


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


func somethings_in_the_way(body: Node2D) -> void:
	#print("something was in the way")
	if body is TileMapLayer:
		rocket_explodes()
	else:
		body.da_cat_explodes()


func rocket_explodes() -> void:
	#print("explosion started")
	speed = 0
	$HitScan.set_deferred("monitoring", false)
	$AnimatedSprite2D.position = Vector2.ZERO #rocket animation needs it to be at y=7.5
	$AnimatedSprite2D.play("explosion")
	$Sfx/ExplosionSfx.play()
	can_die = true


func rocket_dies() -> void:
	print("can die:")
	print(can_die)
	if can_die:
		$".".owner.restart()
