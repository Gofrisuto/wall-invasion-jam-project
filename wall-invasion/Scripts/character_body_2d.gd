extends CharacterBody2D


@export var walls := 3

@export_subgroup("movement options")
@export var set_speed := 200
var speed: float = set_speed
@export var jump_force := 600
@export var jump_release_ratio := 2
@export var ground_pound_scale := 2
var fall_scale := 1
@export var max_cayote_time: float = 0.1
var current_cayote_time: float = 0.1
var can_jump = true

enum CollisionStates {GROUND, JUMP, JUMP_MID}
var collision_state: CollisionStates
var in_impact :=  false
var was_in_air := true

@export_subgroup("references")
@export var bounce_wall_container: Node2D
@export var camera: Camera2D
@export var ground_hitbox: CollisionShape2D
@export var jump_hitbox: CollisionShape2D
@export var jump_mid_hitbox: CollisionShape2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var has_played_walk_sfx := false

@export_subgroup("other options")
@export var midair_velocity_range: int = 50
@export var slow_down: float = 0.5
@export var zoom: float
#@export var zoom_distance: float
@export var zoom_time: float = 0.5


func jump(delta: float) -> void:
	#managing timer for cayote time
	if is_on_floor():
		current_cayote_time = max_cayote_time
	else:
		if can_jump:
			current_cayote_time -= delta
		velocity += get_gravity() * delta * fall_scale
	
	can_jump = current_cayote_time > 0
	
	#code for jummp
	if Input.is_action_just_pressed("jump") and can_jump:
		can_jump = false
		velocity.y = -jump_force
		$Sfx/JumpSfx.play()
	
	#apply variable jump height by deviding velocity upon release of button
	if velocity.y < 0 and Input.is_action_just_released("jump"):
		if -velocity.y >= jump_force / 3.0:
			velocity.y = -jump_force / (3.0 * jump_release_ratio)
		else:
			velocity.y = velocity.y / jump_release_ratio


func move() -> void:
	#getting the directions
	var direction := Input.get_axis("move_left", "move_right")
	
	#turning the sprite into the right direction
	if direction != 0:
		sprite.flip_h = direction < 0
	
	#slowing down and ground pound code
	if Input.is_action_pressed("slow_down"):
		speed = set_speed / 2.0
		
		#ground pound
		if not is_on_floor():
			fall_scale = ground_pound_scale
		else:
			fall_scale = 1
	else:
		speed = set_speed
	
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	move_and_slide()


func set_state_on_floor() -> void:
	collision_state = CollisionStates.GROUND
	
	if was_in_air:
		was_in_air = false
		in_impact = true
		sprite.play("Impact")
		$Sfx/LandSfx.play()
		$Timers/ImpactTimer.start()
	elif velocity.x == 0:
		sprite.play("Idle")
	else:
		sprite.play("Walk")


func set_state_in_air() -> void:
	was_in_air = true
	if abs(velocity.y) <= midair_velocity_range:
		collision_state = CollisionStates.JUMP_MID
		sprite.play("Middle of Jump")
	else:
		collision_state = CollisionStates.JUMP
		if velocity.y < 0:
			sprite.play("Up Jump")
		else:
			sprite.play("Fall")


func set_state() -> void:
	if in_impact:
		sprite.play("Impact")
		collision_state = CollisionStates.GROUND
	else:
		if is_on_floor():
			set_state_on_floor()
		else:
			set_state_in_air()


func impact_ended() -> void:
	in_impact = false


func set_collision() -> void:
	match collision_state:
		CollisionStates.GROUND:
			ground_hitbox.disabled =   false
			jump_hitbox.disabled =     true
			jump_mid_hitbox.disabled = true
		CollisionStates.JUMP:
			ground_hitbox.disabled =   true
			jump_hitbox.disabled =     false
			jump_mid_hitbox.disabled = true
		CollisionStates.JUMP_MID:
			ground_hitbox.disabled =   true
			jump_hitbox.disabled =     true
			jump_mid_hitbox.disabled = false


func _physics_process(delta: float) -> void:
	jump(delta)
	move()


func _process(_delta: float) -> void:
	set_collision()
	set_state()
	
	var can_play_walk_sfx = velocity.x != 0 and not has_played_walk_sfx and is_on_floor()
	
	if can_play_walk_sfx:
		$Sfx/WalkSfx.pitch_scale = randf() + 0.5
		$Sfx/WalkSfx.play()
		has_played_walk_sfx = true
		$Timers/WalkSfxTimer.start()


func walk_sfx_timer() -> void:
	has_played_walk_sfx = false


func hit_rocket(body: Node2D) -> void:
	print("premount")
	var rat_is_above = position.y < body.position.y
	var rocket_is_vertical = (body.rotation == PI) or (body.rotation == 0)
	if rat_is_above and rocket_is_vertical:
		print("mount")
		$".".call_deferred("reparent", body)
