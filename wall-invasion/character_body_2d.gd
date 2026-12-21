extends CharacterBody2D


@export var speed := 200
@export var jump_force := 600
@export var jump_release_ratio := 2

var can_jump = true

enum CollisionState {GROUND, JUMP, JUMP_MID}
enum SpriteState {IDLE, WALK, JUMP_UP, JUMP_MID, FALL, IMPACT}

@export var walls := 3

@export var ground_hitbox: CollisionShape2D
@export var jump_hitbox: CollisionShape2D
@export var jump_mid_hitbox: CollisionShape2D
@export var max_cayote_time: float = 0.1
var current_cayote_time: float = 0.1


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func jump(delta: float) -> void:
	if is_on_floor():
		current_cayote_time = max_cayote_time
	else:
		if can_jump:
			current_cayote_time -= delta
		velocity += get_gravity() * delta
	
	can_jump = current_cayote_time > 0
	
	if Input.is_action_just_pressed("Jump") and can_jump:
		can_jump = false
		velocity.y = -jump_force
	
	if velocity.y < 0 and Input.is_action_just_released("Jump"):
		if -velocity.y >= jump_force / 3.0:
			velocity.y = -jump_force / (3.0 * jump_release_ratio)
		else:
			velocity.y = velocity.y / jump_release_ratio


func move() -> void:
	var direction := Input.get_axis("Move Left", "Move Right")
	
	if direction != 0:
		animated_sprite.flip_h = direction < 0
	
	if Input.is_action_pressed("Slow Down") and is_on_floor():
		speed = 100
	elif Input.is_action_just_released("Slow Down") or not is_on_floor():
		
		speed = 200
	if is_on_floor() and direction == 0: 
		animated_sprite.play("Idle")
	elif is_on_floor() and direction != 0:
		animated_sprite.play("Walk")
	elif not is_on_floor():
		animated_sprite.play("Fall")
	
	
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	move_and_slide()


func set_collision() -> void:
	match CollisionState:
		CollisionState.GROUND:
			ground_hitbox.disabled =   false
			jump_hitbox.disabled =     true
			jump_mid_hitbox.disabled = true
		CollisionState.JUMP:
			ground_hitbox.disabled =   true
			jump_hitbox.disabled =     false
			jump_mid_hitbox.disabled = true
		CollisionState.JUMP_MID:
			ground_hitbox.disabled =   true
			jump_hitbox.disabled =     true
			jump_mid_hitbox.disabled = false


func set_animation() -> void:
	pass


func _physics_process(delta: float) -> void:
	jump(delta)
	move()
	set_collision()
	
	#set the collisionstate enum to correct
