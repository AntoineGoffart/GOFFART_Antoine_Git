class_name character
extends RefCounted

signal life(actual_life : int)
signal weapon_used(actual_weapon : String)
signal name(actual_name : String)

#Les variables
var equiped_weapon = weapon
var char_name : String = "Inconnu"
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


func _init(new_char_name : String, new_current_health : int, new_max_health : int, new_equiped_weapon : weapon) -> void:
	char_name = new_char_name
	current_health = new_current_health
	max_health = new_max_health
	equiped_weapon = new_equiped_weapon
	


	
	#Permet de printer "Mort" si la fonction take_damage est appelée et que la vie est à 0"
func take_damage(amount : int)-> void:
	current_health -= amount
	if current_health <= 0:
		current_health = 0
		print("Mort")


	#Permet de décrire chaque personnage
func display_stat()-> void:
	var message_to_print : String = "{0} a {1}/{2} point de vie et possède {3}"\
	.format([char_name, current_health, max_health, equiped_weapon.weapon_name])
	print(message_to_print)
	
	
