extends Node2D

var speed = 50
var sword: weapon = weapon.new(weapon.weapontype.SWORD)
var Brutus: character = character.new("Brutus", 300,300, sword)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Brutus.display_stat()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2(0,2) * speed * delta
	# patrouille de haut en bas
	if global_position.y > 620 : 
		speed = -50
		rotation = -90
	if global_position.y <35 : 
		speed = 50
		rotation = 90
