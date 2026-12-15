class_name themole_hud
extends main_hud

@onready var kill_count: Label = $Kill_count
@onready var the_mole: themole = $"../.."
@onready var scene_1: Node2D = $"../../.."



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".TheMole.life.connect($".".update_label_life)
	$"../..".TheMole.weapon_used.connect($".".update_label_weapon)
	$"../..".TheMole.name.connect($".".update_name)
	scene_1.number_of_meatboy.connect($".".meatboy_count)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func meatboy_count(value : int)-> void:
	kill_count.text = "meatboy : %d" % value
