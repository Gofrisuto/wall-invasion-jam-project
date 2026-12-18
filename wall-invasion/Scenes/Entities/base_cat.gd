extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func death():
	animated_sprite_2d.play("Explosion")
	queue_free()
