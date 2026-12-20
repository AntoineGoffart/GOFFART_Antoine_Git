extends Node2D


# Variables pour exporter les scenes dans l'inspecteur pour la fonction spawn"
@export var Meatboy_scene : PackedScene
@export var Brutus_scene : PackedScene

# Array pour récuperer le nombre d'instance de meatboy créée par la func spawn_meatboy
var Enemy_array : Array[PackedScene]
# Signal pour indiquer le nombre de Meatboy présent dans la scène dans le HUD
signal number_of_meatboy(number : int)

@onready var music: AudioStreamPlayer = $AudioListener2D/JdSherbertMinigameMusicPackCorruptedCircuitry

var TheMole : themole


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music.play()
	#Spawn les 5 Meatboy et 1 Brutus
	for i in range(5):
		spawn_Meatboy()  #Fait apparaitre 5 Meatboy
		get_number_of_meatboy() 
	spawn_Brutus()   #Fait apparaitre Brutus
	# Print le nombre de meatboy présent dans la scène
	print("Il y a : ", Enemy_array.count(Meatboy_scene)," meatboy")
	
	# Créée une variable afin d'obtenir un int = nombre de meatboy présent et l'envoyer en tant que signal
	var meatboy_number : int = Enemy_array.count(Meatboy_scene)
	number_of_meatboy.emit(meatboy_number)
	
	# On parcourt tous les enfants de la scène pour connecter les signaux 
	for child in get_children():
		if (child is meatboy):
			$TheMole/characterbody_2D/Damage_area.on_collision_entered.connect(child.on_being_catched)
		if (child is brutus) :
			$TheMole/characterbody_2D/Damage_area.on_collision_entered.connect(child.on_being_catched)
			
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

# Créée un Array avec le nombre de Meatboy présent dans la scène	
func get_number_of_meatboy()-> void : 
		Enemy_array.append(Meatboy_scene)
		Enemy_array.count(Meatboy_scene)
