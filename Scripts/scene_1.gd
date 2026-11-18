extends Node2D

#TP Classes



# Variables pour exporter les scenes dans l'inspecteur pour la fonction spawn"
@export var Meatboy_scene : PackedScene
@export var Brutus_scene : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(5):
		spawn_Meatboy()  #Fait apparaitre 5 Meatboy
	spawn_Brutus()   #Fait apparaitre Brutus
	
	#Création des personnages avec appel de class
	var Brutus: character = character.new("Brutus", 200,300, "sword", 40)
	var Meatboy: character = character.new("Le Meatboy", 50,50, "knife", 15)
	Brutus.display_stat()
	Meatboy.display_stat()


func _process(delta: float) -> void:
	pass

func spawn_Meatboy():
	# Create a new instance of the Mob scene.
	var Meatboy = Meatboy_scene.instantiate()

	# Choose a random location on Path2D.
	var Meatboy_spawn_location = $Path2D/PathFollow2D
	Meatboy_spawn_location.progress_ratio = randf()
	
	# Set the mob's position to the random location.
	Meatboy.position = Meatboy_spawn_location.position
	
	add_child(Meatboy)
	
func spawn_Brutus():
	# Create a new instance of the Mob scene.
	var Brutus = Brutus_scene.instantiate()

	# Choose a random location on Path2D.
	var Brutus_spawn_location = $Path2D/PathFollow2D
	Brutus_spawn_location.progress_ratio = randf()
	
	# Set the mob's position to the random location.
	Brutus.position = Brutus_spawn_location.position
	
	add_child(Brutus)
	




	
