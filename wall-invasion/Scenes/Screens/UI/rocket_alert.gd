extends AnimatedSprite2D


@export var WaitTime = 4


func _ready() -> void:
	$Timer.wait_time = WaitTime
	
	$Timer.start()

func _on_timer_timeout() -> void:
	queue_free()
