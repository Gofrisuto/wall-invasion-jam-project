extends RigidBody2D

@export var speed: int
@export var bounce_speed: float = 4
@export var squash: float = 0.5
var direction := Vector2.RIGHT
var can_die := false
var player_mounted := false
var player


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(direction * speed * delta)
	if collision:
		var collided = collision.get_collider()
		
		if collided.is_in_group("bounceWall"):
			bouncing(collision)


func _process(_delta: float) -> void:
	pass


func bouncing(collision: KinematicCollision2D) -> void:
	player_unmount(player)
	$WallCollisionNose.disabled = true
	$WallCollisionHilt.disabled = true
	$EnvironmentScan.set_deferred("monitoring", false)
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
	$EnvironmentScan.set_deferred("monitoring", true)


func rocket_explodes(_body: Node2D) -> void:
	#print("explosion started")
	speed = 0
	$EnvironmentScan.set_deferred("monitoring", false)
	$AnimatedSprite2D.position = Vector2.ZERO #rocket animation needs it to be at y=7.5
	$AnimatedSprite2D.play("explosion")
	$Sfx/ExplosionSfx.play()
	$".".owner.restart()
	can_die = true


func hit_enemy(body: Node2D) -> void:
	body.da_cat_explodes()


func player_mount(body: Node2D) -> void:
	print("premount")
	if player == null:
		player = body.get_parent()
	var rat_is_above = body.position.y < position.y
	var rocket_is_vertical = direction.y == 0
	if rat_is_above and rocket_is_vertical:
		player.position = $Vizelvalaszto/PlayerMounter/MountPosition.global_position
		$Vizelvalaszto/PlayerMounter/PlayerGround/RocketBack.set_deferred("disabled", false)
		print("mounted")
		player.call_deferred("reparent", $Vizelvalaszto/PlayerMounter)
		$Vizelvalaszto/PlayerMounter/InMount.start()


func player_unmount(_body: Node2D) -> void:
	#print(_body.name)
	if (player_mounted or direction.y != 0) and player != null:
		player_mounted = false
		player.call_deferred("reparent", $".".owner)
		$Vizelvalaszto/PlayerMounter/PlayerGround/RocketBack.set_deferred("disabled", true)
		print("unmounted")


func can_unmount() -> void:
	player_mounted = true
