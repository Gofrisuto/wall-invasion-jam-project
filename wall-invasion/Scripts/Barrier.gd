extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var barrier_barrier: CollisionShape2D = $"Barrier Barrier"

var has_not_played_sound := true

# Called when the node enters the scene tree for the first time.

func _process(_delta: float) -> void:
	var catCount = $".".get_child_count()
	
	if catCount == 6 and has_not_played_sound:
		$AnimationPlayer.play("Barrier dies")
		has_not_played_sound = false
		$AudioStreamPlayer.play()
