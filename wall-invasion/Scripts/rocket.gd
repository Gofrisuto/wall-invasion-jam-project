extends RigidBody2D

@export var speed: int
@export var bounce_speed: float = 4
@export var squash: float = 0.5
var direction := Vector2.RIGHT
var can_die := false


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(direction * speed * delta)
	if collision:
		var collided = collision.get_collider()
		
		if collided.is_in_group("bounceWall"):
			bouncing(collision)


func bouncing(collision: KinematicCollision2D) -> void:
	$WallCollisionNose.disabled = true
	$WallCollisionHilt.disabled = true
	$HitScan.set_deferred("monitoring", false)
	var tween = get_tree().create_tween()
	tween.finished.connect(bounce_ended)
	
	var normal = collision.get_normal()
	direction = direction.bounce(normal)
	
	var distace_from_object: Vector2 = collision.get_position() - position
	var time = distace_from_object.length() / (speed * bounce_speed)
	var to_bouncewall = collision.get_position()
	var off_bouncewall = to_bouncewall + distace_from_object.bounce(normal)
	
	tween.tween_property($".", "position", to_bouncewall, time)
	tween.parallel().tween_property($AnimatedSprite2D, "scale", Vector2(squash, 1), time)
	
	tween.tween_property($".", "rotation", direction.angle(), 0)
	
	tween.tween_property($".", "position", off_bouncewall, time)
	tween.parallel().tween_property($AnimatedSprite2D, "scale", Vector2(1, 1), time)


func bounce_ended() -> void:
	$WallCollisionNose.disabled = false
	$WallCollisionHilt.disabled = false
	$HitScan.set_deferred("monitoring", true)


func somethings_in_the_way(body: Node2D) -> void:
	#print("something was in the way")
	if body is TileMapLayer or body.get_collision_layer() != 16:
	
		rocket_explodes()
	else:
		print(body.get_collision_layer())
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
	if can_die:
		$".".owner.restart()
