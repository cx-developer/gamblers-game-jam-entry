@tool
class_name Grid extends GridMap

@export var prop_node : Node3D
@export var min_props_per_cell : int
@export var max_props_per_cell : int

@export var clear_all : bool = false:
	set(value):
		clear_all = value
		if clear_all:
			_clear_all()
			clear_all = false

@export var run : bool = false:
	set(value):
		run = value
		if run:
			_test()
			run = false

@export var place_props : bool = false:
	set(value):
		place_props = value
		if place_props:
			_place_props()
			place_props = false


func _test() -> void:
	if Engine.is_editor_hint():
		for i in range(0, 15):
			for k in range(0, 15):
				set_cell_item(Vector3i(i, 0, k),0)
				set_cell_item(Vector3i(-i, 0, k),0)
				set_cell_item(Vector3i(-i, 0, -k),0)
				set_cell_item(Vector3i(i, 0, -k),0)
				

func _place_props() -> void:
	if Engine.is_editor_hint():
		for i in range(-4, 4):
			for k in range(-4, 4):
				var cell : Vector3i = Vector3i(i, 0, k)
				var local_cell_coord : Vector3 = map_to_local(cell)
				for j in range(min_props_per_cell, randi_range(max_props_per_cell - 2, max_props_per_cell)):
					var prop_pos : Vector3 = Vector3(randi_range(-110, 110), 0, randi_range(-110, 110))
					prop_pos += map_to_local(cell)
					var prop : Node3D = GlobalTool.get_random_prop().instantiate()
					prop_node.add_child(prop)
					prop.owner = get_tree().edited_scene_root
					prop.global_position = prop_pos
					prop.global_rotation.y = randf_range(-PI, PI)
					if prop.name == "billboard":
						global_rotation_degrees.y = randf_range(-90, -20)

func _clear_all() -> void:
	if Engine.is_editor_hint():
		clear()
