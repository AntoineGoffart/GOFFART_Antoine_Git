extends Button
class_name startbutton

@export var main_scene : PackedScene
@onready var music_startmenu: AudioStreamPlayer = $"../AudioListener2D/JdSherbertMinigameMusicPackBeachVibes"



# Called when the node enters the scene tree for the first time.
func on_pressed()-> void : 
	get_tree().change_scene_to_packed(main_scene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	music_startmenu.play()
	pressed.connect(on_pressed)
