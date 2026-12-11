class_name Hitbox
extends Area3D

@export var damage:float

signal hit(hurtbox : Hurtbox)

func process_hit(hurtbox:Hurtbox) -> void:
	hurtbox.add_health_and_keep_in_range(-damage)
	print("shot")
	hit.emit()
