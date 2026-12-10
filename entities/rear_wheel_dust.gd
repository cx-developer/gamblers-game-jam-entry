extends GPUParticles3D

const PlayerController = preload("res://entities/player.gd")

@export var start_speed := 0.8
@export_range(0.0, 1.0) var max_amount_ratio := 1.0

@onready var wheel := get_parent() as VehicleWheel3D
@onready var car := wheel.get_parent() as PlayerController
@onready var wheel_side := signf(wheel.position.x)
@onready var motion := process_material as ParticleProcessMaterial
@onready var base_scale_min := motion.scale_min
@onready var base_scale_max := motion.scale_max


func _physics_process(delta: float) -> void:
	if car.forward_speed < 0.0 or not wheel.is_in_contact():
		emitting = false
		return

	var normal := wheel.get_contact_normal().normalized()
	var ground_velocity := car.linear_velocity.slide(normal)
	var speed := ground_velocity.length()
	if speed <= start_speed:
		emitting = false
		return

	var travel_direction := ground_velocity.normalized()
	var outward := car.global_basis.x.slide(normal).normalized() * wheel_side
	var slide := car.dust_slide_strength
	var plume := car.dust_plume_strength
	# At speed the widening spray angles into the truck's wake.
	var kick := normal + outward * lerpf(0.10, -0.32, plume) - travel_direction * 0.85
	global_basis = Basis.looking_at(travel_direction, normal)
	motion.direction = global_basis.inverse() * kick.normalized()
	motion.spread = lerpf(7.0, 26.0, plume) + 4.0 * slide
	motion.scale_max = lerpf(base_scale_max, 3.95, plume)
	motion.scale_min = lerpf(base_scale_min, 3.0, plume)

	# Distribute births along the ground covered in this physics step.
	var half_step := speed * delta * 0.5
	motion.emission_box_extents = Vector3(0.10, 0.025, half_step)
	global_position = wheel.get_contact_point() + normal * 0.12 - travel_direction * (0.16 + half_step)
	# Keep the growth and fade within the camera's view even at racing speed.
	speed_scale = maxf(1.0, speed / 24.0)
	var puffs_per_second := (12.0 + speed * 6.0) * lerpf(1.0, 1.55, slide)
	amount_ratio = minf(puffs_per_second * lifetime / (amount * speed_scale), max_amount_ratio)
	emitting = true
