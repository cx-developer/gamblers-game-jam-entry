extends VehicleBody3D

@export var left_dust: GPUParticles3D
@export var right_dust: GPUParticles3D
@export var left_track: GPUParticles3D
@export var right_track: GPUParticles3D

func _physics_process(delta: float) -> void:
	engine_force = Input.get_axis("move_back", "move_forward") * 600.0
	var turn := Input.get_axis("turn_right", "turn_left")
	steering = move_toward(steering, turn * 0.9, 10.0 * delta)


	#smoke/dust trail
	var forward_speed := to_local(global_position + linear_velocity).z
	left_dust.emitting = forward_speed > 1.0 and $VehicleWheel3D4.is_in_contact()
	right_dust.emitting = forward_speed > 1.0 and $VehicleWheel3D3.is_in_contact()
	
	var dust_ratio := 0.75
	if linear_velocity.length() > 12.0:
		dust_ratio = 1.0
	left_dust.amount_ratio = dust_ratio
	right_dust.amount_ratio = dust_ratio

	var puff_size := clampf(forward_speed * 0.04, 0.2, 1.15)
	right_dust.draw_pass_1.size = Vector2(puff_size, puff_size)

	left_track.emitting = linear_velocity.length() > 1.0 and $VehicleWheel3D4.is_in_contact()
	right_track.emitting = linear_velocity.length() > 1.0 and $VehicleWheel3D3.is_in_contact()
	
	
	$Camera3D.global_position = global_position + Vector3(-14, 14, -14)
