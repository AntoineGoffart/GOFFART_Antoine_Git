extends Node2D

var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)
var TheMole : themole = themole.new("TheMole", 50, 100, Marteau)

# Variable pour afficher les dégats fait à l'écran
@onready var label_attack: Label = $CanvasLayer/HUD/Label_Attack
# Zone de dégat
@onready var hammer_damage_area: CollisionShape2D = $characterbody_2D/CollisionShape2D2
# Signal pour détecter la zone de dégat
signal area_detected(damage_area : CollisionShape2D)



	
func _ready() -> void:
	TheMole.display_stat()
	
	
func _process(delta: float) -> void:
	#Renvoie le signal de la vie et l'arme utilisée dans le HUD de Themole
	TheMole.life.emit(TheMole.current_health)
	TheMole.weapon_used.emit(Marteau.weapon_name)
	
	#Apelle la fonction heal du character TheMole avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		TheMole.heal(30)
	# Apelle la fonction amount_attack du character TheMole et imprime le nombre de point de dégat par attaque
	if(Input.is_action_just_pressed('Attack')):
		TheMole.amount_attack(50)
		on_collision_with_something(hammer_damage_area)
		area_detected.connect(on_collision_with_something)
		
func on_collision_with_something(node : CollisionShape2D):
	hammer_damage_area.disabled = true
	print(hammer_damage_area.disabled)
	# Envoie le signal d'activation de la zone de dégat
	#area_detected.emit(hammer_damage_area.disabled)
	# Quand on a collisionné, on émet un signal avec l'instance ID de ce avec quoi on a collisionné
	area_detected.emit(hammer_damage_area.get_instance_id())
