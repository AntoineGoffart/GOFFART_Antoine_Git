extends CharacterBody2D

@export var speed = 10

func _physics_process(delta: float) -> void:

	#Regarde vers la souris
	look_at(get_global_mouse_position()) 
	#Déplacement du personnage
	move_green_character(delta) 
	#Collision avec les autres sprites
	move_and_collide(Vector2()) 
	#Imprime le nombre de point de dégat par attaque
	amount_attack() 
	#Animation de marche
	var velocity : Vector2 = move_green_character(delta)
	if velocity != move_green_character(delta):
		$AnimatedSprite2D.play("walking")
	#Animation d'attaque au marteau
	if (Input.is_action_pressed("Attack")):
		$AnimatedSprite2D.play("Hammer_attack")

	#Permet de bouger le character avec ZQSD
func move_green_character(delta : float) -> Vector2:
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
func amount_attack(amount_damage : int = 30) -> void:
	var amount_crit : int = amount_damage * 2
	if (Input.is_action_just_pressed("Attack")):
		print(amount_damage)
