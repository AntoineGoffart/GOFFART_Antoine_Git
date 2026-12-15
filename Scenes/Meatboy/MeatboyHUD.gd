class_name meatboy_hud
extends main_hud



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"..".Meatboy.life.connect($".".update_label_life)
	$"..".Meatboy.weapon_used.connect($".".update_label_weapon)
	$"..".Meatboy.name.connect($".".update_name)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
