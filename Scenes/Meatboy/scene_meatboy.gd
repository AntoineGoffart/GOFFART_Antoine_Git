extends Node2D

var speed = 50
var knife: weapon = weapon.new(weapon.weapontype.KNIFE)
var Meatboy : meatboy = meatboy.new("meatboy", 50, 50, knife)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Meatboy.display_stat()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Renvoie la vie et l'arme utilisée par les Meatboy
	Meatboy.life.emit(Meatboy.current_health)
	Meatboy.weapon_used.emit(knife.weapon_name)
	# patrouille de haut en bas et effectue une rotation
	position += Vector2(0,2) * speed * delta
	if global_position.y > 630 : 
		speed = -50
		global_rotation = -90
	if global_position.y <25 : 
		speed = 50
		global_rotation = 90
		
	
func when_touched_by_character(InstanceID : int)-> void : 
	if (get_instance_id() != InstanceID):
		return
		
	set_physics_process(false)
	visible = false
	
	queue_free()
