extends Node2D

var speed = 50
var knife: weapon = weapon.new(weapon.weapontype.KNIFE)
var Meatboy : meatboy = meatboy.new("meatboy", 50, 50)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Meatboy.display_stat()
	Meatboy.go_to_player()
	knife.display_stat_weapon()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position += Vector2(0,2) * speed * delta
	
	
	# patrouille de haut en bas et effectue une rotation
	if global_position.y > 620 : 
		speed = -50
		rotation = -90
	if global_position.y <35 : 
		speed = 50
		rotation = 90
