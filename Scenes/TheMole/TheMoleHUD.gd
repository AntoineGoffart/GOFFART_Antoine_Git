class_name themole_hud
extends main_hud

@onready var label_finish: Label = $Label_finish


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".TheMole.life.connect($".".update_label_life)
	$"../..".TheMole.weapon_used.connect($".".update_label_weapon)
	$"../..".TheMole.name.connect($".".update_name)
	display_label_finish(true)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func display_label_finish(get_visible : bool)-> void:
	label_finish.visible = true
