extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var footstep_audio: AudioStreamPlayer = $"../AudioListener2D/Footstep02"
@onready var attack_audio: AudioStreamPlayer = $"../AudioListener2D/DrawKnife2"


# Variable exportée
@export var speed : int = 50



func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	#Regarde vers la souris
	look_at(get_global_mouse_position()) 
	#Déplacement du personnage
	move_theMole(delta) 
	#Animation de marche et d'attaque
	walk_animation(delta)
	attack_animation()

	#Collision avec les autres sprites
	move_and_collide(Vector2())
	
	#Permet de bouger le character avec ZQSD
func move_theMole(delta : float) -> Vector2:
	if (Input.is_action_pressed("ui_left")):
		position += Vector2(-1,0).normalized() * speed * delta
	if (Input.is_action_pressed("ui_right")):
		position += Vector2(1,0).normalized() * speed * delta
	if (Input.is_action_pressed("ui_up")):
		position += Vector2(0,-1).normalized() * speed * delta
	if (Input.is_action_pressed("ui_down")):
		position += Vector2(0,1).normalized() * speed * delta
	return position
	
	#Animation de marche
func walk_animation(delta : float)-> void:
	var velocity : Vector2 = move_theMole(delta)
	if velocity != move_theMole(delta):
		$AnimatedSprite2D.play("walking")
	else : 
		$AnimatedSprite2D.stop()

	#Animation d'attaque au marteau
func attack_animation()-> void:
	if (Input.is_action_just_pressed("Attack")):
		$AnimatedSprite2D.play("Hammer_attack")
		attack_audio.play()
		
	
