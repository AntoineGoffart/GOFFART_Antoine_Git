extends Sprite2D

@onready var green_character: Sprite2D = $"green_character"


@export var speed = 10

# Variables TP sur manipulation des variables
var health : int = 100
var current_index : int




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_green_character() #Déplacement green_character
	look_at(get_global_mouse_position()) #Regarde vers la souris
	#if (Input.is_action_just_pressed("ui_accept")): #Enlève 10 de dégat à chaque touche "espace"
	#	health = take_damage(health)

#func take_damage(current_health,damage = 10) -> int :
#	current_health -= damage
#	if current_health < 0:
#		current_health = 0
#		print ("Game Over")
##		print (current_health)
#	else :
#		print("Not Dead Yet ?")
#		print(current_health)
#	return  current_health
func move_green_character() -> void:
	if (Input.is_action_pressed("ui_left")):
		position = position + Vector2(-1,0) * speed
	if (Input.is_action_pressed("ui_right")):
		position = position + Vector2(1,0) * speed
	if (Input.is_action_pressed("ui_up")):
		position = position + Vector2(0,-1) * speed
	if (Input.is_action_pressed("ui_down")):
		position = position + Vector2(0,1) * speed
