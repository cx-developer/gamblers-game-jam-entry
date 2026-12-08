class_name Player
extends VehicleBody3D

@export var steer : float = 0.7
@export var steering_speed:float = 1.5
@export var power : int = 400

@export var bullet:PackedScene

@export_category("Nodes")
@export var place_ctx:PlaceContext
@export var weapon_barrel:Node3D
@export var weapon_direction:Node3D

func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("turn_right", "turn_left") * steer, delta * steering_speed)
	engine_force = Input.get_axis("move_back", "move_forward") * power
	if Input.is_action_just_pressed("shoot"):
		var new_bullet:Bullet = bullet.instantiate()
		place_ctx.bullets.add_child(new_bullet)
		new_bullet.global_position = weapon_barrel.global_position
		new_bullet.rotation = rotation
		var dir:Vector3 = (weapon_direction.global_position - weapon_barrel.global_position).normalized()
		new_bullet.fire(dir)
	#print(linear_velocity)
