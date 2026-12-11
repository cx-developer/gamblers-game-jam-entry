extends BaseWeapon

func _fire(bullet_node : Bullet, dir : Vector3) -> void:
	var fire_pos : Vector3 = Global.mouse_world_position
	fire_pos.y = 0
	bullet_node.fire(dir)
