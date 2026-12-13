extends CanvasLayer

@export var car: VehicleBody3D
@export var needle: Control

@export var max_speed: float = 25.0
@export var min_angle: float = -110.0
@export var max_angle: float = 110.0

func _process(_delta: float) -> void:
	if car == null or needle == null:
		return
	
	var speed_ratio := clampf(car.linear_velocity.length() / max_speed, 0.0, 1.0)
	needle.rotation_degrees = lerpf(min_angle, max_angle, speed_ratio)
