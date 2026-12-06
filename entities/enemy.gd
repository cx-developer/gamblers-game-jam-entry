class_name Enemy
extends CharacterBody3D

@export var speed = 5
@export_category("Nodes")
@export var ground_ray_cast:RayCast3D
@export var nav_agent:NavigationAgent3D
## timer that updates target position in nav agent - started here in script (no need for autostart)
@export var nav_agent_update_timer:Timer
@export var target:Node3D

var fall_time:float

func _ready() -> void:
	nav_agent_update_timer.timeout.connect(func(): nav_agent.target_position = target.global_position)
	nav_agent_update_timer.start()

func _physics_process(dt: float) -> void:
	var dir = (nav_agent.get_next_path_position() - global_position).normalized()
	velocity = dir * speed
	if ground_ray_cast.is_colliding(): fall_time = 0
	else:
		fall_time += dt
		velocity.y = ProjectSettings.get_setting("physics/3d/default_gravity") * -fall_time
	move_and_slide()
