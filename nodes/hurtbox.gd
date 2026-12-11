class_name Hurtbox
extends Area3D

@export var health:float = 100

signal hit

func set_health_in_range(new_health:float) -> void:
	health = clampf(new_health,0.0,100.0)

func add_health_and_keep_in_range(addition:float) -> void:
	health = clampf(health + addition,0.0,100.0)

func _ready() -> void:
	#area_entered.connect(on_area_entered)
	pass

func _on_area_entered(area: Area3D) -> void:
	if area is Hitbox:
		area.process_hit(self)
		hit.emit()
