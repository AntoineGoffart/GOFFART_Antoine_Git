extends Sprite2D

var speed = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position= position + Vector2(0,2) * speed * delta
	
	# patrouille de haut en bas
	if global_position.y > 640 : 
		speed = -50
	if global_position.y <0 : 
		speed = 50
		
	
