extends CharacterBody2D

@export var marker_wall : Array[Marker2D]   #Tableaux des marqueurs pour l'ouverture/fermeture de la porte
@onready var door_close_2: AudioStreamPlayer = $"../AudioListener2D/DoorClose2"

var current_index_marker : int = 0
var speed_wall : int = 500 #Vitesse d'ouverture/fermeture de la porte

func _physics_process(delta: float) -> void:
	check_inputs()
	# Ouverture/fermeture de la porte : 
	var coordinate_to_reach : Vector2 = get_marker_coordinate()
	global_position = global_position.move_toward(coordinate_to_reach, delta * speed_wall)

func check_inputs() -> void : #Fonction input pour changer de marqueur pour ouvrir/fermer la porte
	if (Input.is_action_just_pressed("ChangeTarget")):
		(current_index_marker) = (current_index_marker + 1)  % marker_wall.size()
		door_close_2.play()
		
		
func get_marker_coordinate() -> Vector2 : #Fonction pour récuperer les coordonnées du marqueur à atteindre
	var current_marker_to_reach : Node2D = marker_wall[current_index_marker]
	return current_marker_to_reach.global_position

	move_and_slide()
