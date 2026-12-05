extends Node2D

@export var speed = 50
var sword: weapon = weapon.new(weapon.weapontype.SWORD)
var Brutus: character = character.new("Brutus", 300, 300, sword)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Brutus.display_stat()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Brutus.life.emit(Brutus.current_health)
	Brutus.weapon_used.emit(sword.weapon_name)
	
		# patrouille de haut en bas
	position += Vector2(0,2) * speed * delta
	if global_position.y > 630 : 
		speed = -50
		rotation = -90
	if global_position.y <25 : 
		speed = 50
		rotation = 90
