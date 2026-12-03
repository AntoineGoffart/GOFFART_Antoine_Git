extends Node2D


# Variables pour exporter les scenes dans l'inspecteur pour la fonction spawn"
@export var Meatboy_scene : PackedScene
@export var Brutus_scene : PackedScene
@onready var the_mole: Node2D = $TheMole

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$TheMole.TheMole.life.connect($TheMole/CanvasLayer/HUD.update_label_life)
	#$TheMole.TheMole.weapon_used.connect($TheMole/CanvasLayer/HUD.update_label_weapon)

	
	for i in range(5):
		spawn_Meatboy()  #Fait apparaitre 5 Meatboy
	spawn_Brutus()   #Fait apparaitre Brutus
	print("Il y a 5 Meatboy")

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
	
#func spawn_TheMole():
	# Create a new instance of the Mob scene.
	#var TheMole = TheMole_scene.instantiate()
	# Choose a random location on Path2D.
	#var TheMole_spawn_location = $Marker2D
	# Set the mob's position to the fixed location.
	#TheMole.position = TheMole_spawn_location.position
	
	#add_child(TheMole)


	
