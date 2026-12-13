@tool
extends Node

var mouse_world_position : Vector3
var props : Array[PackedScene] = [
	preload("res://environment/props/billboard.tscn"),
	preload("res://environment/props/carwreck1.tscn"),
	preload("res://environment/props/carwreck2.tscn"),
	preload("res://environment/props/pylon.tscn"),
	preload("res://environment/props/rock_1.tscn"),
	preload("res://environment/props/rock_2.tscn"),
	preload("res://environment/props/rock_3.tscn"),
	preload("res://environment/props/rock_4.tscn"),
	preload("res://scenes/shop_area.tscn")
	]

var props_weight : Array[float] = [
	0.1,
	0.1,
	0.1, 
	0.1,
	0.15,
	0.15,
	0.15,
	0.1,
	0.05
]

func is_in_range(value: float, min_value: float, max_value: float) -> bool:
	return value >= min_value and value <= max_value

func get_random_prop() -> PackedScene:
	var rng : RandomNumberGenerator = RandomNumberGenerator.new()
	return props[rng.rand_weighted(props_weight)]
