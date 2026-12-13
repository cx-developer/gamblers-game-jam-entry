extends Node3D

@export var floor_gridmap : GridMap
@export var nav_region : NavigationRegion3D
@export var prop_node : Node3D
@export var min_props_per_cell : int
## Warning: Don't do too many ( > 5) or else the props are likely to be placed inside each other
@export var max_props_per_cell : int
var player : Player

var occupied_cells : Array[Vector3i]
var placed_cells : Array[Vector3i]

func _ready() -> void:
	floor_gridmap.clear()
	player = get_tree().get_first_node_in_group("Player")
	_update_cells()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update_cells() -> void:
	occupied_cells.clear()
	var player_cell : Vector3i = floor_gridmap.local_to_map(player.global_position)
	occupied_cells.append(player_cell)
	# not built for scaling (only works correctly with range 1, 3 )
	for i in range(1, 3):
		occupied_cells.append(player_cell + Vector3i(-i, 0, 0))
		occupied_cells.append(player_cell + Vector3i(i, 0, 0))
		occupied_cells.append(player_cell + Vector3i(0, 0, -i))
		occupied_cells.append(player_cell + Vector3i(0, 0, i))
		occupied_cells.append(player_cell + Vector3i(i, 0, i))
		occupied_cells.append(player_cell + Vector3i(i, 0, -i))
		occupied_cells.append(player_cell + Vector3i(-i, 0, i))
		occupied_cells.append(player_cell + Vector3i(-i, 0, -i))
	_reload_cells()

func _reload_cells() -> void:
	var used : Array[Vector3i] = floor_gridmap.get_used_cells()
	
	for cell in used:
		if !occupied_cells.has(cell):
			floor_gridmap.set_cell_item(cell, -1)
			placed_cells.erase(cell)
	
	for cell in occupied_cells:
		#if floor_gridmap.get_used_cells().has(cell):
			#return
		floor_gridmap.set_cell_item(cell, 0)
		_place_props(cell)

func _place_props(cell : Vector3i) -> void:
	if placed_cells.has(cell): return
	
	var local_cell_coord : Vector3 = floor_gridmap.map_to_local(cell)
	for i in range(min_props_per_cell, randi_range(max_props_per_cell - 2, max_props_per_cell)):
		var prop_pos : Vector3 = Vector3(randi_range(-110, 110), 0, randi_range(-110, 110))
		prop_pos += floor_gridmap.map_to_local(cell)
		#print("test")
		var prop : Node3D = Global.get_random_prop().instantiate()
		nav_region.add_child(prop)
		#await prop.tree_entered
		prop.global_position = prop_pos
		prop.global_rotation.y = randf_range(-PI, PI)
		if prop.name == "billboard":
			global_rotation_degrees.y = randf_range(-90, -20)
	
	placed_cells.append(cell)
	_update_navigation()

func _update_navigation() -> void:
	nav_region.bake_navigation_mesh(true)
