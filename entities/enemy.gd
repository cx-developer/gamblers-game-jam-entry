class_name Enemy
extends CharacterBody3D

@export var speed = 5
@export_category("Nodes")
@export var ground_ray_cast:RayCast3D
@export var nav_agent:NavigationAgent3D
@export var anim_player : AnimationPlayer
## timer that updates target position in nav agent - started here in script (no need for autostart)
@export var nav_agent_update_timer:Timer
@export var target:Node3D
@export var hurtbox : Hurtbox

var nearest_enemy : Enemy # actually it's not the nearest

var fall_time:float

func _ready() -> void:
	nav_agent_update_timer.timeout.connect(func(): nav_agent.target_position = target.global_position)
	nav_agent_update_timer.start()

func _physics_process(dt: float) -> void:
	var dir = (nav_agent.get_next_path_position() - global_position).normalized()
	velocity = dir * speed
	velocity.y = ProjectSettings.get_setting("physics/3d/default_gravity") * -fall_time
	if ground_ray_cast.is_colliding(): fall_time = 0
	else: fall_time += dt
	move_and_slide()

func electric_hit(damage : int) -> void:
	hurtbox.health -= damage
	anim_player.play("hurt_electric")

func _on_near_enemy_area_entered(area: Area3D) -> void:
	if !area.get_parent() is Enemy:
		return
	nearest_enemy = area.get_parent() as Enemy

func _on_near_enemy_area_exited(area: Area3D) -> void:
	var parent : Enemy = area.get_parent() as Enemy
	if parent == null:
		return
	if parent == nearest_enemy:
		nearest_enemy = null
