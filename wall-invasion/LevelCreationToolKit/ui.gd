extends CanvasLayer

@export var BounceSpriteScene: PackedScene
@export var player: Node2D
var displayedWalls

func _ready() -> void:
	if true:
		after_restart()
	_reDraw()

func _process(delta: float) -> void:
	if player.walls != displayedWalls:
		_reDraw()

func after_restart() -> void:
	var old_rect_pos = Vector2(0, 650)
	$RestartAnimation.position = Vector2.ZERO
	$RestartAnimation.visible = true
	
	var time = $".".owner.restart_time
	
	var tween = get_tree().create_tween()
	tween.tween_property($RestartAnimation, "position", old_rect_pos, time)
	tween.tween_property($RestartAnimation, "visible", false, 0)
	Global.just_died = false


func restart(path: String, time: float) -> void:
	print("restart called")
	$RestartAnimation.visible = true
	var tween = get_tree().create_tween()
	tween.finished.connect(restart_finished.bind(path))
	tween.tween_property($RestartAnimation, "position", Vector2.ZERO, time)


func restart_finished(path: String) -> void:
	Global.just_died = true
	get_tree().change_scene_to_file(path)
	
	
func _reDraw()->void:
	
	for child in $Control/Rods.get_children():
		child.queue_free()
	displayedWalls = player.walls
	for walls in player.walls:
		var BounceSprite = BounceSpriteScene.instantiate()
		$Control/Rods.add_child(BounceSprite)
