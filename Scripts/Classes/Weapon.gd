class_name weapon

enum weapontype{HAMMER,SWORD,KNIFE}

var weapon_type : weapontype
var weapon_name : String = "A main nue"
var weapon_damage : int = 5

func _init(_weapon_type: weapontype) -> void:
	match _weapon_type:
		weapontype.HAMMER:
			weapon_name = "Marteau"
			weapon_damage = 50
		weapontype.SWORD:
			weapon_name = "Epée"
			weapon_damage = 40
		weapontype.KNIFE:
			weapon_name = "Couteau"
			weapon_damage = 15
		_:
			weapon_name = "A main nue"
			weapon_damage = 5

func display_stat_weapon()-> void :
	var message_to_print : String = "{0} fait {1} point de dégat".format([weapon_name,weapon_damage])
	print(message_to_print)
