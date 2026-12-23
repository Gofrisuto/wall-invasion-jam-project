extends ColorRect

@export var main_menu_path: String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if main_menu_path.is_empty():
		print("ERROR: no main menu path defined. 
		Pause menu's main menu button won't work.")
	visible = false
	$"TextureRect/Main Menu".disabled = true
	get_tree().paused = false


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("slow_down") and get_tree().paused:
		get_tree().paused = false
		visible = false
		to_main_menu()

func _input(_event: InputEvent) -> void:
	if  Input.is_action_just_pressed("Pause"):
		var is_paused: bool = not get_tree().paused
		get_tree().paused = is_paused
		visible = is_paused
		$"TextureRect/Main Menu".disabled = not is_paused


func to_main_menu() -> void:
	get_tree().change_scene_to_file(main_menu_path)
