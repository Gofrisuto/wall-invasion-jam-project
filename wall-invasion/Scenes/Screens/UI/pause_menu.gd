extends CanvasLayer

@export var main_menu_path: String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if main_menu_path.is_empty():
		print("ERROR: no main menu path defined. 
		Pause menu's main menu button won't work.")
	visible = false
	get_tree().paused = false

func _input(_event: InputEvent) -> void:
	if  Input.is_action_just_pressed("Pause"):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused
		#Global.pause_change(get_tree().paused)


func to_main_menu() -> void:
	get_tree().change_scene_to_file(main_menu_path)
