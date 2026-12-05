class_name themole_hud
extends main_hud

@onready var heal_potion_button: Button = $HealPotion_Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".TheMole.life.connect($".".update_label_life)
	$"../..".TheMole.weapon_used.connect($".".update_label_weapon)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
