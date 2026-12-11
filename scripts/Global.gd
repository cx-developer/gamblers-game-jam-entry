extends Node

var mouse_world_position : Vector3

func is_in_range(value: float, min_value: float, max_value: float) -> bool:
	return value >= min_value and value <= max_value
