class_name themole_hud
extends main_hud

@onready var kill_count: Label = $Kill_count
@onready var the_mole: themole = $"../.."
@onready var scene_1: Node2D = $"../../.."
@onready var heal_button: Button = $heal_Button
@onready var life_full_label: Label = $Label



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".TheMole.life.connect($".".update_label_life)
	$"../..".TheMole.weapon_used.connect($".".update_label_weapon)
	$"../..".TheMole.name.connect($".".update_name)
	scene_1.number_of_meatboy.connect($".".meatboy_count)
	heal_button.pressed.connect(on_heal_button_pressed)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_heal_button_pressed()-> void:
	$"../..".TheMole.current_health += 10
	if ($"../..".TheMole.current_health >= $"../..".TheMole.max_health):
		$"../..".TheMole.current_health = $"../..".TheMole.max_health
		life_full_label.visible = true

func meatboy_count(value : int)-> void:
	kill_count.text = "meatboy : %d" % value
