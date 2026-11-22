extends Control

@onready var label_life: Label = $Label_life
@onready var heal_potion_button: Button = $HealPotion_Button
var counter = 0


func on_button_pressed()-> void:
	pass
	
func update_label_life(value : int)-> void:
	label_life.text = "Vie = %d" % value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
