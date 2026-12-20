extends Area2D
class_name brutus

@export var speed = 50
@export var scene_level_finished : PackedScene

var sword: weapon = weapon.new(weapon.weapontype.SWORD)
var Brutus: character = character.new("Brutus", 300, 300, sword)


func _ready() -> void:
	Brutus.display_stat()



func _process(delta: float) -> void:
	Brutus.life.emit(Brutus.current_health)
	Brutus.weapon_used.emit(sword.weapon_name)
	Brutus.name.emit(Brutus.char_name)
	
		# patrouille de haut en bas
	position += Vector2(0,2) * speed * delta
	if global_position.y > 630 : 
		speed = -50
		rotation = -90
	if global_position.y <25 : 
		speed = 50
		rotation = 90
		
func on_being_catched(instanceID: int):
	# Identifie l'id en contact pour l'associer au signal on_collision_entered
	if (get_instance_id() != instanceID):
		return
	
	Brutus.current_health -= 50
	if (Brutus.current_health <= 0):
		set_physics_process(false)
		visible = false

	
		queue_free()
		get_tree().change_scene_to_packed(scene_level_finished)
		print("Niveau terminé")
