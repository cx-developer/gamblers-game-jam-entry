extends Node3D

@export var player : VehicleBody3D

func _ready() -> void:
	set_process(false)

func _on_frame_area_entered(area: Area3D) -> void:
	if !area.name == "PlayerArea":
		return
	set_process(false)

func _on_frame_area_exited(area: Area3D) -> void:
	if !area.name == "PlayerArea":
		return
	set_process(true)

func _process(delta: float) -> void:
	global_position = Vector3(
		move_toward(global_position.x,player.global_position.x, delta * abs(player.linear_velocity.x)),
		global_position.y,
		move_toward(global_position.z, player.global_position.z, delta * abs(player.linear_velocity.z))
	)
