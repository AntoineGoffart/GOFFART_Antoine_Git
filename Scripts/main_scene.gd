extends Node2D


# Variables pour exporter les scenes dans l'inspecteur pour la fonction spawn"
@export var Meatboy_scene : PackedScene
@export var Brutus_scene : PackedScene

@onready var the_mole: Node2D = $TheMole
@onready var wall_door: Node2D = $wall_door
@onready var collision_shape_2d: CollisionShape2D = $wall_door/Wall_2_CharacterBody2D/CollisionShape2D
@onready var Meatboy: Node2D = $Meatboy



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Spawn les 5 Meatboy et 1 Brutus
	for i in range(5):
		spawn_Meatboy()  #Fait apparaitre 5 Meatboy
	spawn_Brutus()   #Fait apparaitre Brutus
	print("Il y a 5 Meatboy")
	
	the_mole.area_detected.connect(Meatboy.when_touched_by_character)

	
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
	
