class_name main_hud
extends Control

@onready var label_life: Label = $Label_life
@onready var label_weapon: Label = $Label_weapon
@onready var label_name: Label = $Label_name



func on_button_pressed()-> void:
	pass
	
func update_label_life(value : int)-> void:
	label_life.text = "Vie = %d" % value

func update_label_weapon(weapon)-> void:
	label_weapon.text = "%s" % weapon

func update_name(name : String)-> void:
	label_name.text = "%s" % name

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
