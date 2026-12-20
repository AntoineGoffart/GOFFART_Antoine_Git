extends Node2D
class_name themole

var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)
var TheMole : character = character.new("TheMole", 50, 100, Marteau)
@onready var life_full_label: Label = $CanvasLayer/HUD/Label

# Variable pour activer/désactiver le monitoring de la zone de dégat du marteau de TheMole
@onready var damage_area: Area2D = $characterbody_2D/Damage_area

func _ready() -> void:
	TheMole.display_stat()
	
	
func _process(delta: float) -> void:
	#Renvoie le signal de la vie et l'arme utilisée dans le HUD de Themole
	TheMole.life.emit(TheMole.current_health)
	TheMole.weapon_used.emit(Marteau.weapon_name)
	TheMole.name.emit(TheMole.char_name)

	#Apelle la fonction heal du character TheMole avec le clic droit de la souris
	heal(10)
	# Apelle la fonction amount_attack du character TheMole et imprime le nombre de point de dégat par attaque
	amount_attack(50)

	#Permet de se soigner et de printer "Vie max" si la fonction heal est appelée et que la vie est au max selon le perso"
func heal(amount : int)-> void:
	if(Input.is_action_just_pressed('Heal')):
		TheMole.current_health += amount
		print("Je me soigne")
		if TheMole.current_health >= TheMole.max_health:
			TheMole.current_health = TheMole.max_health
			life_full_label.visible = true
			print("Vie max")
		
func print_health() -> void:
	return print("Le Hero nommé ",TheMole.char_name," a ", TheMole.max_health, " points de vie.")


	#Imprime le nombre de point de dégat par attaque
func amount_attack(amount_attack : int) -> void:
	if (Input.is_action_just_pressed("Attack")):
		print(TheMole.char_name, " a fait ", amount_attack, " point de dégat")
		# Si true, la zone de dégat s'active, le signal on_collision_entered peut détruire les cibles
		damage_area.monitoring = true
		print(damage_area.monitoring)
	if(Input.is_action_just_released("Attack")):
		# dès que la touche est relachée, remet en false le monitoring, désactivant le signal
		damage_area.monitoring = false
		print(damage_area.monitoring)
