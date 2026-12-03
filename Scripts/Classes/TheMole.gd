class_name themole
extends character


var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)



	#Permet de printer "Vie max" si la fonction heal est appelée et que la vie est au max selon le perso"
func heal(amount : int)-> void:
	current_health += amount
	print("Je me soigne")
	if current_health >= max_health:
		current_health = max_health
		print("Vie max")
		
func print_health() -> void:
	return print("Le Hero nommé ",char_name," a ", max_health, " points de vie.")


	#Imprime le nombre de point de dégat par attaque
func amount_attack(amount_damage : int) -> void:
	if (Input.is_action_just_pressed("Attack")):
		print(char_name, " a fait ", amount_damage, " point de dégat")
		
	var amount_crit : int = amount_damage * 2   #Variable pas encore implantée
