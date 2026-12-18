extends Node2D

func _draw() -> void:
	draw_circle(
		Vector2.ZERO,
		$"..".radius,
		$"..".circle_color,
		$"..".filled,
		$"..".edge_size)
