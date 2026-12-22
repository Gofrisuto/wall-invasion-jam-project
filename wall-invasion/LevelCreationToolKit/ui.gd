extends CanvasLayer


func _ready() -> void:
	if Global.just_died:
		after_restart()


func after_restart() -> void:
	var old_rect_pos = $RestartAnimation.position
	$RestartAnimation.position = Vector2.ZERO
	$RestartAnimation.visible = true
	
	var time = $".".owner.restart_time
	
	var tween = get_tree().create_tween()
	tween.tween_property($RestartAnimation, "position", old_rect_pos, time)
	tween.tween_property($RestartAnimation, "visible", false, 0)
	Global.just_died = false


func restart(path: String, time: float) -> void:
	$RestartAnimation.visible = true
	var tween = get_tree().create_tween()
	tween.finished.connect(restart_finished.bind(path))
	tween.tween_property($RestartAnimation, "position", Vector2.ZERO, time)


func restart_finished(path: String) -> void:
	Global.just_died = true
	get_tree().change_scene_to_file(path)
