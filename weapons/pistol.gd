extends BaseWeapon

func _fire(bullet : Bullet) -> void:
	var fire_pos : Vector3 = Global.mouse_world_position
	fire_pos.y = 0
	bullet.fire(fire_pos)
