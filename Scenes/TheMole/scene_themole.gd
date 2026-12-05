extends Node2D

var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)
var TheMole : character = character.new("TheMole", 50, 100, Marteau)


func _ready() -> void:
	TheMole.display_stat()
	
	
func _process(delta: float) -> void:
	#Renvoie le signal de la vie et l'arme utilisée dans le HUD de Themole
	TheMole.life.emit(TheMole.current_health)
	TheMole.weapon_used.emit(Marteau.weapon_name)
	
	#Apelle la fonction heal du character TheMole avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		heal(30)
	# Apelle la fonction amount_attack du character TheMole et imprime le nombre de point de dégat par attaque
	if(Input.is_action_just_pressed('Attack')):
		amount_attack(50)

	#Permet de printer "Vie max" si la fonction heal est appelée et que la vie est au max selon le perso"
func heal(amount : int)-> void:
	TheMole.current_health += amount
	print("Je me soigne")
	if TheMole.current_health >= TheMole.max_health:
		TheMole.current_health = TheMole.max_health
		print("Vie max")
		
func print_health() -> void:
	return print("Le Hero nommé ",TheMole.char_name," a ", TheMole.max_health, " points de vie.")


	#Imprime le nombre de point de dégat par attaque
func amount_attack(amount_damage : int) -> void:
	if (Input.is_action_just_pressed("Attack")):
		print(TheMole.char_name, " a fait ", amount_damage, " point de dégat")
		
