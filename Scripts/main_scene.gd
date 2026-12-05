extends Node2D


# Variables pour exporter les scenes dans l'inspecteur pour la fonction spawn"
@export var Meatboy_scene : PackedScene
@export var Brutus_scene : PackedScene

var TheMole : themole
@onready var label_finish: Label = $CanvasLayer/HUD/Label_finish



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Spawn les 5 Meatboy et 1 Brutus
	for i in range(5):
		spawn_Meatboy()  #Fait apparaitre 5 Meatboy
	spawn_Brutus()   #Fait apparaitre Brutus
	print("Il y a 5 Meatboy")
	
	# On parcourt tous les enfants de la scène pour connecter les signaux 
	# vers et depuis les gouttes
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
	
	
