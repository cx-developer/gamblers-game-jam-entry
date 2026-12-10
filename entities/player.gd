extends VehicleBody3D

@export var steer : float = 0.9
@export var power : int = 400
@export_range(0.01, 5.0) var drift_dust_build_time := 0.9
@export_range(0.01, 5.0) var drift_dust_release_time := 1.15

var forward_speed := 0.0

# Shared by both rear wheels, so their bursts build and settle together.
var drift_intensity := 0.0
var dust_plume_strength := 0.0

func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("turn_right", "turn_left") * steer, delta * 10)
	engine_force = Input.get_axis("move_back", "move_forward") * power
	# The pickup's nose points along its local +Z axis.
	forward_speed = linear_velocity.dot(global_basis.z.normalized())

	var lateral_speed := absf(linear_velocity.dot(global_basis.x))
	var yaw_rate := absf(angular_velocity.dot(global_basis.y))
	var ground_speed := linear_velocity.slide(global_basis.y).length()
	var slide := smoothstep(0.8, 4.5, lateral_speed)
	var steering_load := smoothstep(0.25, 0.8, absf(steering))
	var turn := maxf(steering_load, smoothstep(0.3, 1.4, yaw_rate)) * smoothstep(2.0, 8.0, ground_speed)
	var drift_target := maxf(slide, turn)
	var ramp_time := drift_dust_build_time if drift_target > drift_intensity else drift_dust_release_time
	drift_intensity = move_toward(drift_intensity, drift_target, delta / ramp_time)
	dust_plume_strength = maxf(smoothstep(26.0, 46.0, ground_speed), drift_intensity)
