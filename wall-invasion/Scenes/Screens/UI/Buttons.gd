extends Control

@export var main_menu_path: String
@export var game_path: String
@export var controls_path: String
@export var options_path: String


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		print("what")
		get_tree().change_scene_to_file(game_path)
		


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(game_path)

func _on_options_pressed() ->void:
	get_tree().change_scene_to_file(options_path)

func _on_controls_pressed() ->void:
	get_tree().change_scene_to_file(controls_path)
	
func _on_ToMainMenu_pressed() ->void:
	get_tree().change_scene_to_file(main_menu_path)
	
func _on_exit() ->void:
	get_tree().quit()
