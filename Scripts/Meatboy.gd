extends CharacterBody2D

var speed = 50
@onready var red_character: CharacterBody2D = $"."

func _physics_process(delta: float) -> void:
	
	position += Vector2(0,2) * speed * delta
	
	
	# patrouille de haut en bas et effectue une rotation
	if global_position.y > 620 : 
		speed = -50
		rotation = -90
	if global_position.y <35 : 
		speed = 50
		rotation = 90
		
	move_and_collide(Vector2())

func _ready() -> void:
		#Création des personnages avec appel de class
	var Meatboy: character = character.new("Le Meatboy", 50,50)
	var knife: weapon = weapon.new(weapon.weapontype.KNIFE)
	Meatboy.display_stat()
	knife.display_stat_weapon()
