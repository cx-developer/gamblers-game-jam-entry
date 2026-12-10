extends Node3D

@export var player : VehicleBody3D
@export var camera_accel:float = 4
@export var camera_speed:float = 0.1
@export var max_length:float = 10
@export var frame:bool = false

var velocity:Vector2 = Vector2.ZERO

func _ready() -> void:
	set_process(!frame)

func _on_frame_area_entered(area: Area3D) -> void:
	if !area.name == "PlayerArea":
		return
	set_process(!frame)

func _on_frame_area_exited(area: Area3D) -> void:
	if !area.name == "PlayerArea":
		return
	set_process(true)

func _process(delta: float) -> void:
	var pos_dt = player.global_position - global_position
	#var t:Vector3
	#if pos_dt.length() > max_length: t = 
	#	else: t = (clampf(camera_speed,0,pos_dt.length())) * pos_dt.normalized() / delta
	velocity = velocity.lerp(
		Vector2(pos_dt.x,pos_dt.z)/max_length,
		camera_accel * delta
	)
	global_position += Vector3(velocity.x, 0, velocity.y)

#@export var delta_pos_coef:float = 1.0I 
#@export var plr_linear_vel_coef:float = 1.0/100
#@export var delta_treshold:float = 5
#@export var camera_mov_add:float = 0.1
#func test1(delta:float) -> void:
#	var t = player.linear_velocity.length() * (player.global_position - global_position).normalized()
#	velocity = velocity.lerp(
#		Vector2(
#			#abs(player.global_position.x - global_position.x) * delta_pos_coef * max(abs(player.linear_velocity.x) * plr_linear_vel_coef,1),
#			#abs(player.global_position.z - global_position.z) * delta_pos_coef * max(abs(player.linear_velocity.z) * plr_linear_vel_coef,1)
#			t.x,
#			t.z
#			#abs(player.linear_velocity.x),
#			#abs(player.linear_velocity.z)
#		),
#		camera_accel * delta
#	)
#	#velocity = velocity.lerp(
#	#	Vector2(
#	#		abs(player.global_position.x - global_position.x) * delta_pos_coef * 100,
#	#		abs(player.global_position.z - global_position.z) * delta_pos_coef * 100
#	#		#abs(player.linear_velocity.x),
#	#		#abs(player.linear_velocity.z)
#	#	),
#	#	camera_accel * delta
#	#)
#	print(velocity)
#	global_position += Vector3(velocity.x * delta, 0, velocity.y * delta)
#	##global_position = Vector3(
#	##	move_toward(global_position.x,player.global_position.x,delta * velocity.x),
#	##	global_position.y,
#	##	move_toward(global_position.z,player.global_position.z,delta * velocity.y),
#	##)
#	#global_position = Vector3(
#	#		max(global_position.x + velocity.x * delta, player.global_position.x) if player.global_position.x < 0 else min(global_position.x + velocity.x * delta, player.global_position.x),
#	#	global_position.y,                              
#	#		max(global_position.z + velocity.y * delta, player.global_position.z) if player.global_position.z < 0 else min(global_position.z + velocity.y * delta, player.global_position.z),
#	#)
#
#func test2(delta:float) -> void:
#	global_position = global_position.lerp(player.global_position,camera_accel * delta) if (player.global_position - global_position).length() < delta_treshold else Vector3(
#			move_toward(global_position.x, player.global_position.x, delta),
#			move_toward(global_position.x, player.global_position.x, delta),
#			move_toward(global_position.x, player.global_position.x, delta),
#		)
