extends CharacterBody2D

@export var speed = 10

func _physics_process(delta: float) -> void:

	look_at(get_global_mouse_position()) #Regarde vers la souris
	move_green_character()
	move_and_collide(Vector2())
	if speed != 0 : 
		$AnimatedSprite2D.animation = "walking"
func move_green_character() -> void:
	if (Input.is_action_pressed("ui_left")):
		position = position + Vector2(-1,0) * speed
	if (Input.is_action_pressed("ui_right")):
		position = position + Vector2(1,0) * speed
	if (Input.is_action_pressed("ui_up")):
		position = position + Vector2(0,-1) * speed
	if (Input.is_action_pressed("ui_down")):
		position = position + Vector2(0,1) * speed
