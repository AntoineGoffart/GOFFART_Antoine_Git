extends Sprite2D

var speed = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position= position + Vector2(0,2) * speed * delta
	
	# patrouille de haut en bas
	if position.y > 650 :
		speed = -100
	if position.y <0 : 
		speed = 100
