extends Area2D


# Signal pour détecter la zone de dégat
signal on_collision_entered(instanceID : int)



func _ready() -> void:
	area_entered.connect(on_collision_with_something)

func _process(delta: float) -> void:
	pass

	# Emet le signal pour détecter la zone de dégat
func on_collision_with_something(area : Area2D)-> void:
	on_collision_entered.emit(area.get_instance_id())
