extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func da_cat_explodes() -> void:
	var explosion_anim_displacement = -16
	animated_sprite_2d.position.y = explosion_anim_displacement
	animated_sprite_2d.play("Explosion")
	$ExplosionSfx.pitch_scale = 1.5 + randf() / 2
	$ExplosionSfx.play()


func then_fucking_dies() -> void:
	call_deferred("queue_free")
