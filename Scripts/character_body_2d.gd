extends CharacterBody2D

@export var speed = 10

func _physics_process(delta: float) -> void:

	look_at(get_global_mouse_position()) #Regarde vers la souris
	move_green_character(delta)
	move_and_collide(Vector2())
	var velocity : Vector2 = move_green_character(delta)
	if velocity != move_green_character(delta):
		$AnimatedSprite2D.play("walking")
	if (Input.is_action_pressed("Attack")):
		$AnimatedSprite2D.play("Hammer_attack")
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
