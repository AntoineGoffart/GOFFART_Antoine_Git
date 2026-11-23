extends Node2D

signal life(actual_life : int)
signal weapon_used(actual_weapon : String)


var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)
var TheMole : themole = themole.new("TheMole", 50, 100, Marteau)

func _ready() -> void:
	TheMole.display_stat()

	
func _process(delta: float) -> void:
	life.emit(TheMole.current_health)
	weapon_used.emit(Marteau.weapon_name)
	#Apelle la fonction heal (class_name character) avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		TheMole.heal(30)
	#Imprime le nombre de point de dégat par attaque
	TheMole.amount_attack(50) 
