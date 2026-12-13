class_name Player
extends VehicleBody3D

@export var steer : float = 0.7
@export var max_power : float = 100
@export var max_rpm : int:
	set(value):
		max_rpm = clamp(value, 1000, 2000)
@export var max_torque : int
@export var steering_speed:float = 1.5
@export var wheel_left : VehicleWheel3D
@export var wheel_right : VehicleWheel3D
@export var weapon_scenes: Dictionary[String, PackedScene]
@export var weapon_slots: Dictionary[String, Marker3D]

var power : int
var max_health: int
var current_health: int
var can_interact: bool = false
var current_interactable: Interactable
var installed_weapons: Dictionary[String, Node3D] = {}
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

@onready var prompt_ui: Control = $CanvasLayer/PromptUI
@onready var prompt_label: Label = $CanvasLayer/PromptUI/PanelContainer/VBoxContainer/PromptLabel
@onready var shop_ui: Control = $CanvasLayer/ShopUI
@export var bullet:PackedScene

@export_category("Nodes")
@export var place_ctx:PlaceContext
@export var weapon_barrel:Node3D
@export var weapon_direction:Node3D
@export var bullet_node : Node3D

func _ready() -> void:
	update_values()
	current_health = max_health
	GameState.values_changed.connect(update_values)
	GameState.weapon_added.connect(install_weapon)
	GameState.weapon_removed.connect(uninstall_weapon)
	
	for weapon_id in GameState.owned_weapons:
		if GameState.get_weapon_ownership(weapon_id):
			install_weapon(weapon_id)
	
	selected_weapon = weapon_slots[weapon_ui_slot[1]].get_children()[0]

func _unhandled_key_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact"):
		global_position.x = 1000
		print(global_position)
		if !can_interact:
			return
		
		current_interactable.interact(shop_ui)

func _process(delta : float) -> void:
	handle_weapon_selection()
	var camera : Camera3D = place_ctx.camera
	var mouse_pos := get_viewport().get_mouse_position()
	var origin := camera.project_ray_origin(mouse_pos)
	var end := origin + camera.project_ray_normal(mouse_pos) * 2000
	
	var hit := get_world_3d().direct_space_state.intersect_ray(
		PhysicsRayQueryParameters3D.create(origin, end)
	)
	
	if hit: Global.mouse_world_position = hit.position

func hurt(hurtbox : Hurtbox) -> void:
	if hurtbox.health <= 0:
		get_tree().change_scene_to_file("res://scenes/died.tscn")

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
	var force : float = Input.get_action_strength("move_forward") - Input.get_action_strength("move_back")
	var rpm : float = (abs(wheel_right.get_rpm()) + abs(wheel_left.get_rpm())) / 2.
	var torque : float = force * max_torque * (1.0 - rpm / max_rpm)
	engine_force = torque
	#if engine_force < 0:
		#engine_force = Input.get_axis("move_back", "move_forward") * power/3
	#if engine_force > max_power: engine_force = max_power
	
	#if Input.is_action_just_pressed("shoot"):
		#var new_bullet:Bullet = bullet.instantiate()
		#place_ctx.bullets.add_child(new_bullet)
		#new_bullet.global_position = weapon_barrel.global_position
		#new_bullet.rotation = rotation
		#var dir:Vector3 = (weapon_direction.global_position - weapon_barrel.global_position).normalized()
		#new_bullet.fire(dir)
	#print(linear_velocity)
#
#func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	#print(linear_velocity.length())
	#state.linear_velocity = state.linear_velocity.limit_length(max_speed)

func update_values() -> void:
	max_rpm = GameState.get_engine_power()
	max_health = GameState.get_health()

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


func _on_interact_area_3d_area_entered(area: Interactable) -> void:
	if area is Interactable:
		current_interactable = area
		
		prompt_label.text = area.prompt_message
		prompt_ui.visible = true
		can_interact = true


func _on_interact_area_3d_area_exited(area: Interactable) -> void:
	if area is Interactable:
		prompt_ui.visible = false
		shop_ui.visible = false
		can_interact = false
		
		current_interactable = null
