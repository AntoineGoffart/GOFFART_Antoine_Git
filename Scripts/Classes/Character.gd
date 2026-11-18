class_name character
extends RefCounted

#Les variables
var char_name : String = "TheMole"
var max_health : int = 300:
	set(value):
		max_health = clampi(value,0,300)
	get : 
		return max_health
var current_health : int = 100 :
	set(value):
		current_health = clampi(value,0,max_health)
	get : 
		return current_health
var weapon_damage : int = 50
var weapon : String = "hammer"


func print_health() -> void:
	return print("Le Hero nommé ",char_name," a ", max_health, " points de vie.")
	
	#Permet de printer "Mort" si la fonction take_damage est appelée et que la vie est à 0"
func take_damage(amount : int)-> void:
	current_health -= amount
	if current_health <= 0:
		current_health = 0
		print("Mort")
		
	#Permet de printer "Vie max" si la fonction heal est appelée et que la vie est au max selon le perso"
func heal(amount : int)-> void:
	current_health += amount
	if current_health >= max_health:
		current_health = max_health
		print("Vie max")
	
	#Permet de décrire chaque personnage
func display_stat()-> void:
	var message_to_print : String = "{0} a {1}/{2} point de vie, possède un {3} qui fait {4} point de dégat"\
	.format([char_name, current_health, max_health, weapon, weapon_damage])
	print(message_to_print)
	
	
func _init(new_char_name : String, new_current_health : int, new_max_health : int, new_weapon : String, new_weapon_damage : int) -> void:
	char_name = new_char_name
	current_health = new_current_health
	max_health = new_max_health
	weapon = new_weapon
	weapon_damage = new_weapon_damage
	
	
