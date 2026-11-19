extends CharacterBody2D

	#Variables exportées
@export var speed = 10

	#Création des personnages avec appel de class
var TheMole: character = character.new("TheMole", 100,100)
var Marteau : weapon = weapon.new(weapon.weapontype.HAMMER)

func _ready() -> void:
	TheMole.display_stat()
	Marteau.display_stat_weapon()

	
		
func _physics_process(delta: float) -> void:
	#Regarde vers la souris
	look_at(get_global_mouse_position()) 
	#Déplacement du personnage
	move_TheMole(delta) 
	#Collision avec les autres sprites
	move_and_collide(Vector2()) 
	#Imprime le nombre de point de dégat par attaque
	amount_attack(50) 
	#Animation de marche et d'attaque
	walk_animation(delta)
	attack_animation()
	#Apelle la fonction heal (class_name character) avec le clic droit de la souris
	if(Input.is_action_just_pressed('Heal')):
		TheMole.heal(30)

	#Animation de marche
func walk_animation(delta : float)-> void:
	var velocity : Vector2 = move_TheMole(delta)
	if velocity != move_TheMole(delta):
		$AnimatedSprite2D.play("walking")
	#Animation d'attaque au marteau
func attack_animation()-> void:
	if (Input.is_action_pressed("Attack")):
		$AnimatedSprite2D.play("Hammer_attack")

	#Permet de bouger le character avec ZQSD
func move_TheMole(delta : float) -> Vector2:
	if (Input.is_action_pressed("ui_left")):
		position += Vector2(-1,0) * speed 
	if (Input.is_action_pressed("ui_right")):
		position += Vector2(1,0) * speed
	if (Input.is_action_pressed("ui_up")):
		position += Vector2(0,-1) * speed
	if (Input.is_action_pressed("ui_down")):
		position += Vector2(0,1) * speed
	return position
	
	#Imprime le nombre de point de dégat par attaque
func amount_attack(amount_damage : int) -> void:
	var amount_crit : int = amount_damage * 2   #Variable pas encore implantée
	if (Input.is_action_just_pressed("Attack")):
		print(TheMole.char_name, " a fait ", amount_damage, " point de dégat")
