extends CharacterBody2D

var speed = 50

func _physics_process(delta: float) -> void:
	
	position= position + Vector2(0,2) * speed * delta
	
	# patrouille de haut en bas
	if global_position.y > 620 : 
		speed = -50
	if global_position.y <35 : 
		speed = 50
		

	move_and_slide()
