extends Area2D

@export var next_scene_path: String
@export var credits := false
@export var credits_path: String

var rocket_is_through := false


func _ready() -> void:
	if next_scene_path.is_empty():
		print("ERROR: no next scene definedin end node . Won't be able to progress.")


func _on_body_entered(_body: Node2D) -> void:
	#print("body entered")
	if not rocket_is_through:
		$PlayerStopper/PlayerStopperCollision.set_deferred("disabled", true)
		rocket_is_through = true
		print("rocket got through")
	elif not credits:
		$"../UI".restart(next_scene_path, $"..".restart_time)
	else:
		get_tree().change_scene_to_file(credits_path)
