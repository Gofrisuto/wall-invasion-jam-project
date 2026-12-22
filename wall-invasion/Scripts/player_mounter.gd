extends Area2D

func _ready() -> void:
	monitoring = true

func _process(_delta: float) -> void:
	global_position = $"../..".global_position
