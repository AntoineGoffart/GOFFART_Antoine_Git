extends Node2D


var TheMole: themole = themole.new("TheMole", 100,100)
var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)

func _ready() -> void:
	TheMole.display_stat()
	Marteau.display_stat_weapon()


func _process(delta: float) -> void:
	#Apelle la fonction heal (class_name character) avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		TheMole.heal(30)
	#Imprime le nombre de point de dégat par attaque
	amount_attack(50) 


	
	#Imprime le nombre de point de dégat par attaque
func amount_attack(amount_damage : int) -> void:
	var amount_crit : int = amount_damage * 2   #Variable pas encore implantée
	if (Input.is_action_just_pressed("Attack")):
		print(TheMole.char_name, " a fait ", amount_damage, " point de dégat")
