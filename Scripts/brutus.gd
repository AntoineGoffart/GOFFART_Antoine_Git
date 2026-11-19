extends CharacterBody2D

var speed = 50
@onready var red_character: CharacterBody2D = $"."

func _physics_process(delta: float) -> void:
	
	position += Vector2(0,2) * speed * delta
	
	
	# patrouille de haut en bas
	if global_position.y > 620 : 
		speed = -50
		rotation = -90
	if global_position.y <35 : 
		speed = 50
		rotation = 90
		
	move_and_collide(Vector2())
	
func _ready() -> void:
		#Création des personnages avec appel de class
	var Brutus: character = character.new("Brutus", 300,300)
	var sword: weapon = weapon.new(weapon.weapontype.BAREHAND)
	Brutus.display_stat()
	sword.display_stat_weapon()
