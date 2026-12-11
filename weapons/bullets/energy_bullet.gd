extends Bullet

func _on_hit(hurtbox : Hurtbox) -> void:
	if !hurtbox.get_parent() is Enemy:
		return
	var enemy : Enemy = hurtbox.get_parent() as Enemy
	print(enemy.name)
	enemy.nearest_enemy.electric_hit(hitbox.damage)
