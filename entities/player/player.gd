class_name PlayerDeprecated
extends VehicleBody3D

@export var default_steer : float = 0.7
@export var overdrive_steer : float = 0.2
@export var default_steering_speed:float = 1.5
@export var overdrive_steering_speed:float = 7
@export var overdrive_friction_slip:float = 21
@export var overdrive_mass_addition:float = -150
@export var overdrive_about_to_end_flashes = 2 * 4
@export var weapon_scenes: Dictionary[String, PackedScene]
@export var weapon_slots: Dictionary[String, Marker3D]

var power : int
var steering_speed:float
var steer:float
var default_friction_slip:float
var max_health: int
var current_health: int
var can_interact: bool = false
var current_interactable: Interactable
var installed_weapons: Dictionary[String, Node3D] = {}
var default_mass:float
var weapon_ui_slot : Dictionary[int, String] = {
	1:"",
	2:"",
	3:"",
	4:"",
	5:""
}
var selected_weapon : BaseWeapon:
	set(value):
		if selected_weapon: 
			selected_weapon.set_process(false)
		selected_weapon = value
		selected_weapon.set_process(true)

@export_category("Nodes - UI")
@export var prompt_ui: Control
@export var prompt_label: Label
@export var shop_ui: Control
@export var overdrive_progress:ProgressBar
@export var overdrive_lbl:Label

@export_category("Nodes")
@export var wheels:Array[VehicleWheel3D]
@export var bullet:PackedScene
@export var weapon_barrel:Node3D
@export var weapon_direction:Node3D
@export var bullet_node : Node3D
@export var place_ctx:PlaceContext

func _ready() -> void:
	default_mass = mass
	default_friction_slip = wheels[0].wheel_friction_slip
	steering_speed = default_steering_speed
	steer = default_steer
	update_values()
	current_health = max_health
	GameState.values_changed.connect(update_values)
	GameState.weapon_added.connect(install_weapon)
	GameState.weapon_removed.connect(uninstall_weapon)
	overdrive_progress.max_value = GameState.enemy_kill_count_to_overdrive
	GameState.ovedrive_about_to_end.connect(overdrive_about_to_end)
	
	GameState.current_enemy_kill_count_to_overdrive = 19
	GameState.enemy_killed()
	
	for weapon_id in GameState.owned_weapons:
		if GameState.get_weapon_ownership(weapon_id):
			install_weapon(weapon_id)
	
	selected_weapon = weapon_slots[weapon_ui_slot[1]].get_children()[0]

func _unhandled_key_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact"):
		if !can_interact:
			return
		
		current_interactable.interact(shop_ui)

func _process(_delta : float) -> void:
	handle_weapon_selection()
	var camera : Camera3D = place_ctx.camera
	var mouse_pos := get_viewport().get_mouse_position()
	var origin := camera.project_ray_origin(mouse_pos)
	var end := origin + camera.project_ray_normal(mouse_pos) * 2000
	
	var hit := get_world_3d().direct_space_state.intersect_ray(
		PhysicsRayQueryParameters3D.create(origin, end)
	)
	
	if hit: Global.mouse_world_position = hit.position

func handle_weapon_selection() -> void:
	if Input.is_action_just_pressed("1") && weapon_ui_slot[1] != "":
		selected_weapon = weapon_slots[weapon_ui_slot[1]].get_children()[0]
	if Input.is_action_just_pressed("2") && weapon_ui_slot[2] != "":
		selected_weapon = weapon_slots[weapon_ui_slot[2]].get_children()[0]
	if Input.is_action_just_pressed("3") && weapon_ui_slot[3] != "":
		selected_weapon = weapon_slots[weapon_ui_slot[3]].get_children()[0]
	if Input.is_action_just_pressed("4") && weapon_ui_slot[4] != "":
		selected_weapon = weapon_slots[weapon_ui_slot[4]].get_children()[0]
	if Input.is_action_just_pressed("5") && weapon_ui_slot[5] != "":
		selected_weapon = weapon_slots[weapon_ui_slot[5]].get_children()[0]

func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("turn_right", "turn_left") * steer, delta * steering_speed)
	engine_force = Input.get_axis("move_back", "move_forward") * power
	print(engine_force)
	#if Input.is_action_just_pressed("shoot"):
		#var new_bullet:Bullet = bullet.instantiate()
		#place_ctx.bullets.add_child(new_bullet)
		#new_bullet.global_position = weapon_barrel.global_position
		#new_bullet.rotation = rotation
		#var dir:Vector3 = (weapon_direction.global_position - weapon_barrel.global_position).normalized()
		#new_bullet.fire(dir)
	#print(linear_velocity)

var last_overdrive = false
func update_values() -> void:
	power = GameState.get_engine_power()
	max_health = GameState.get_health()
	update_ovedrive_ui(GameState.overdrive)
	if last_overdrive == GameState.overdrive: return
	mass = default_mass + overdrive_mass_addition if GameState.overdrive else default_mass
	for wheel:VehicleWheel3D in wheels:
		wheel.wheel_friction_slip = overdrive_friction_slip if GameState.overdrive else default_friction_slip
	# maybe change wheels suspension travel (from 0.1 to 1.0)?
	steering_speed = overdrive_steering_speed if GameState.overdrive else default_steering_speed
	steer = overdrive_steer if GameState.overdrive else default_steer


func install_weapon(weapon_id: String) -> void:
	if !GameState.get_weapon_ownership(weapon_id):
		return
	
	if installed_weapons.has(weapon_id):
		return
	
	var weapon_scene: PackedScene = weapon_scenes[weapon_id]
	var weapon_slot: Marker3D = weapon_slots[weapon_id]
	var weapon: Node3D = weapon_scene.instantiate()
	
	weapon_slot.add_child(weapon)
	weapon.bullets = bullet_node
	weapon.player = self
	weapon.set_process(false)
	
	installed_weapons[weapon_id] = weapon
	for key in weapon_ui_slot.keys():
		if weapon_ui_slot[key] == "":
			weapon_ui_slot[key] = weapon_id
			break

func uninstall_weapon(weapon_id: String) -> void:
	if GameState.get_weapon_ownership(weapon_id):
		return
	
	if !installed_weapons.has(weapon_id):
		return
	
	var weapon: Node3D = installed_weapons[weapon_id]
	
	weapon.queue_free()
	installed_weapons.erase(weapon_id)


func _on_interact_area_3d_area_entered(area: Area3D) -> void:
	if area is Interactable:
		current_interactable = area
		
		prompt_label.text = area.prompt_message
		prompt_ui.visible = true
		can_interact = true


func _on_interact_area_3d_area_exited(area: Area3D) -> void:
	if area is Interactable:
		prompt_ui.visible = false
		shop_ui.visible = false
		can_interact = false
		
		current_interactable = null

func update_ovedrive_ui(overdrive:bool) -> void:
	overdrive_progress.value = GameState.current_enemy_kill_count_to_overdrive
	overdrive_lbl.text = str(GameState.current_enemy_kill_count_to_overdrive) if not overdrive else "OVEDRIVE!"
	if overdrive_lbl.has_theme_color_override("font_color"): overdrive_lbl.remove_theme_color_override("font_color")
	overdrive_lbl.label_settings.font_color = Color.from_rgba8(186,186,186) if GameState.current_enemy_kill_count_to_overdrive < GameState.enemy_kill_count_to_overdrive else (Color.from_rgba8(255, 255, 255) if not overdrive else Color.from_rgba8(255, 0, 0))
	overdrive_lbl.label_settings.outline_size = 0 if not overdrive else 3
	overdrive_progress.get_theme_stylebox("fill").set("bg_color",Color.from_rgba8(255,0,0) if overdrive else Color.from_rgba8(255,255,255))

func overdrive_about_to_end() -> void:
	var overdrive = GameState.overdrive
	for x in range(overdrive_about_to_end_flashes+1):
		overdrive = not overdrive
		overdrive_progress.get_theme_stylebox("fill").set("bg_color",Color.from_rgba8(255, 0, 0, 129) if not overdrive else Color.from_rgba8(255, 0, 0, 255))
		await get_tree().create_timer(GameState.overdrive_about_to_end_duration/overdrive_about_to_end_flashes).timeout
