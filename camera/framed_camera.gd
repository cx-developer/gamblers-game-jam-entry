extends Camera3D

@export var follow_target : VehicleBody3D
@export_range(0, 1) var frame_width : float
@export_range(0, 1) var frame_height : float

var follow_speed : Vector2
var height_coords : Vector2
var width_coords : Vector2

func _ready() -> void:
	height_coords = Vector2(get_window().size.y*(1-frame_height), get_window().size.y*frame_height)
	width_coords = Vector2(get_window().size.x*(1-frame_width), get_window().size.x*frame_width)
	print("height: ", height_coords)
	print("width: ", width_coords)

func _process(delta: float) -> void:
	var target_screen_pos : Vector2 = unproject_position(follow_target.global_position)
	follow_speed.x = abs(follow_target.linear_velocity.x)
	follow_speed.y = abs(follow_target.linear_velocity.z)
	
	if !is_in_range(target_screen_pos.y, height_coords.x, height_coords.y):
		global_position.z = move_toward(global_position.z, follow_target.position.z, delta * follow_speed.x)
	if !is_in_range(target_screen_pos.x, width_coords.x, width_coords.y):
		print("moving x")
		print(target_screen_pos)
		if target_screen_pos.x < get_window().size.x:
			global_position.x += move_toward(global_position.x, follow_target.global_position.x, delta * 8)
		else:
			global_position.x -= move_toward(global_position.x, follow_target.global_position.x, delta * 8)

func is_in_range(value: float, min_value: float, max_value: float) -> bool:
	return value >= min_value and value <= max_value
