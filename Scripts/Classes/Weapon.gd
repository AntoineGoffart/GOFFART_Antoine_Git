class_name weapon

enum weapontype{HAMMER,SWORD,KNIFE,BAREHAND}

var weapon_type : weapontype
var weapon_name : String = "Rien"
var weapon_damage : int = 5

func _init(_weapon_type: weapontype) -> void:
	match _weapon_type:
		weapontype.HAMMER:
			weapon_name = "Le marteau"
			weapon_damage = 50
		weapontype.SWORD:
			weapon_name = "L'épée"
			weapon_damage = 40
		weapontype.KNIFE:
			weapon_name = "Le couteau"
			weapon_damage = 15
		weapontype.BAREHAND:
			weapon_name = "Les poings"
			weapon_damage = 60
		_:
			weapon_name = "Rien"
			weapon_damage = 5


func display_stat_weapon()-> void :
	var message_to_print : String = "{0} fait {1} point de dégat".format([weapon_name,weapon_damage])
	print(message_to_print)
