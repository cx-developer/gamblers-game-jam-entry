extends VehicleBody3D

func _physics_process(delta: float) -> void:
	engine_force = Input.get_axis("move_back", "move_forward") * 600.0
	var turn := Input.get_axis("turn_right", "turn_left")
	steering = move_toward(steering, turn * 0.9, 10.0 * delta)

	# smoke/dust trail
	var forward_speed := to_local(global_position + linear_velocity).z
	$LeftDust.emitting = forward_speed > 1.0 and $VehicleWheel3D4.is_in_contact()
	$RightDust.emitting = forward_speed > 1.0 and $VehicleWheel3D3.is_in_contact()
	
	var dust_ratio := 0.75
	if linear_velocity.length() > 12.0:
		dust_ratio = 1.0
	$LeftDust.amount_ratio = dust_ratio
	$RightDust.amount_ratio = dust_ratio
	$LeftTrack.emitting = linear_velocity.length() > 1.0 and $VehicleWheel3D4.is_in_contact()
	$RightTrack.emitting = linear_velocity.length() > 1.0 and $VehicleWheel3D4.is_in_contact()
	
	$Camera3D.global_position = global_position + Vector3(-14, 14, -14)
