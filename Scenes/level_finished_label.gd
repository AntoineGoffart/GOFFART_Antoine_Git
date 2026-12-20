extends Label

@export var end_animation: CompressedTexture2D
@onready var level_finished_label: Label = $"."
@onready var animated_sprite_2d: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var music_level_finished: AudioStreamPlayer = $"../AudioListener2D/JdSherbertMinigameMusicPackDigitalWaves"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music_level_finished.play()
	level_finished_label.visible = false
	$"../AnimatedSprite2D".play("Level_finished")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label_visible()

func label_visible()-> void:
	if animated_sprite_2d.get_frame() == 20:
		level_finished_label.visible = true
	
	
