extends Node2D

# Variables pour exporter les scenes dans l'inspecteur
@export var red_character_scene : PackedScene
@export var purple_character_scene : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(5):
		spawn_red_character()  #Fait apparaitre 5 red_character
	spawn_purple_character()   #Fait apparaitre 1 purple_character
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_red_character():
	# Create a new instance of the Mob scene.
	var red_character = red_character_scene.instantiate()

	# Choose a random location on Path2D.
	var red_character_spawn_location = $Path2D/PathFollow2D
	red_character_spawn_location.progress_ratio = randf()
	
	# Set the mob's position to the random location.
	red_character.position = red_character_spawn_location.position
	
	add_child(red_character)
	
func spawn_purple_character():
	# Create a new instance of the Mob scene.
	var purple_character = purple_character_scene.instantiate()

	# Choose a random location on Path2D.
	var purple_character_spawn_location = $Path2D/PathFollow2D
	purple_character_spawn_location.progress_ratio = randf()
	
	# Set the mob's position to the random location.
	purple_character.position = purple_character_spawn_location.position
	
	add_child(purple_character)
	

	
