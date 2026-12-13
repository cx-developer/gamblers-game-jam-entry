class_name Hurtbox
extends Area3D


@export var max_health : float = 100
@export var health:float = 100:
	set(value):
		if value < health && value != 0:
			_hurt()
		health = clampf(value, -1., max_health)
		if get_parent() && get_parent().name == "Player":
			GameState.set_health(health)
		if health == 0:
			_die()

signal hit

func set_health_in_range(new_health:float) -> void:
	health = new_health

func add_health_and_keep_in_range(addition:float) -> void:
	health += addition
	#print(health)

func _die() -> void:
	pass

func _hurt() -> void:
	if !get_parent(): return
	if get_parent().has_method("hurt"):
		get_parent().hurt(self)

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	pass

func _on_area_entered(area: Area3D) -> void:
	if area is Hitbox:
		area.process_hit(self)
		hit.emit()
