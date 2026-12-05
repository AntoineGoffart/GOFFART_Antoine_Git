extends Area2D

# Zone de dégat
@onready var hammer_damage_area: CollisionShape2D = $CollisionShape2D
# Signal pour détecter la zone de dégat
signal on_collision_entered(instanceID : int)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(on_collision_with_something)
	print(hammer_damage_area.get_instance_id())
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func on_collision_with_something(area : Area2D)-> void:
	on_collision_entered.emit(area.get_instance_id())
