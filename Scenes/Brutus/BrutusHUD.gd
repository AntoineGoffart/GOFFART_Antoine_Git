class_name brutus_hud
extends main_hud

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"..".Brutus.life.connect($".".update_label_life)
	$"..".Brutus.weapon_used.connect($".".update_label_weapon)
	$"..".Brutus.name.connect($".".update_name)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
