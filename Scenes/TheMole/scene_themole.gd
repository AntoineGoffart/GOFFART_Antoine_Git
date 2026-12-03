extends Node2D


# Variable pour afficher les dégats fait à l'écran
@onready var label_attack: Label = $CanvasLayer/HUD/Label_Attack
# Signal associé à la variable
signal damage_amount(number_of_damage)

var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)
var TheMole : themole = themole.new("TheMole", 50, 100, Marteau)

signal damage_visible_on_hit(display_damage : int)


func _ready() -> void:
	TheMole.display_stat()

	
func _process(delta: float) -> void:
	#Renvoie la vie et l'arme utilisée dans le HUD de Themole
	TheMole.life.emit(TheMole.current_health)
	TheMole.weapon_used.emit(Marteau.weapon_name)
	#Apelle la fonction heal (class_name character) avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		TheMole.heal(30)
	#Imprime le nombre de point de dégat par attaque
	if(Input.is_action_just_pressed('Attack')):
		TheMole.amount_attack(50)
		TheMole.damage_amount.emit(Marteau.weapon_damage)
