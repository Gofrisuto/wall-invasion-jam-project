extends CharacterBody2D


var SPEED = 200.0
var CANTJUMP = false
const JUMP_VELOCITY = -600.0
var HASJUMPED = false
@onready var timer: Timer = $Timer


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if is_on_floor():
		CANTJUMP = false
		HASJUMPED = false
		if Input.is_action_just_pressed("Jump"):
			
			HASJUMPED = true
			velocity.y = JUMP_VELOCITY
		
		
		
	else:
		$"Timer".start()
		
		if Input.is_action_just_pressed("Jump") and not CANTJUMP and not HASJUMPED:
			
			HASJUMPED = true
			velocity.y = JUMP_VELOCITY
		
		velocity += get_gravity() * delta
	

	# Handle jump.
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Move Left", "Move Right")
	
	
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	if Input.is_action_pressed("Slow Down") and is_on_floor():
		SPEED = 100
	elif Input.is_action_just_released("Slow Down") or not is_on_floor():
		
		SPEED = 200
	if is_on_floor() and direction == 0: 
		animated_sprite.play("Idle")
	elif is_on_floor() and direction != 0:
		animated_sprite.play("Walk")
	elif not is_on_floor():
		animated_sprite.play("Fall")
	
		
	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_timer_timeout():
	CANTJUMP = true
	 
