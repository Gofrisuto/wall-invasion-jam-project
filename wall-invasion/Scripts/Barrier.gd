extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var barrier_barrier: CollisionShape2D = $"Barrier Barrier"



# Called when the node enters the scene tree for the first time.

func _process(delta: float) -> void:
	var catCount = $".".get_child_count()
	
	if catCount == 5:
		$AnimationPlayer.play("Barrier dies")


	
	
	
