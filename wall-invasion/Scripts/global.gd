extends Node

@export var menu_song: AudioStream
@export var tutorial_song: AudioStream
@export var default_song: AudioStream
@onready var normal_music_volume = $Music.volume_db
@export var pause_music_volume: float

var just_died := false
var was_menu := false
var was_tutorial := false


func _process(_delta: float) -> void:
	if get_tree().paused:
		$Music.volume_db = pause_music_volume
	else:
		$Music.volume_db = normal_music_volume


func changed_to_menu() -> void:
	if $Music.stream != menu_song:
		$Music.stream = menu_song
		$Music.play()


func changed_to_tutorial() -> void:
	if $Music.stream != tutorial_song:
		$Music.stream = tutorial_song
		$Music.play()
		


func changed_to_default() -> void:
	if $Music.stream != default_song:
		$Music.stream = default_song
		$Music.play()


func pause_change(paused := true) -> void:
	print("pause sent")
	if paused:
		$Music.volume_db = pause_music_volume
	else:
		$Music.volume_db = normal_music_volume
