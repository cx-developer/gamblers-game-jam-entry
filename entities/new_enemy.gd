extends CharacterBody3D

@export var speed : float = 5.0
@export var turn_speed : float = 10
@export var player : Player
@export var forward_ray : RayCast3D
@export var nav_agent : NavigationAgent3D
@export var left_ray : RayCast3D
@export var right_ray : RayCast3D

var target_dir : Vector3

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	nav_agent.target_position = player.global_position
	target_dir = nav_agent.get_next_path_position()
	
	velocity = (target_dir - global_position).normalized() * speed
	
	move_and_slide()

	
	
	#var to_player := player.global_position - global_position
	
	#if forward_ray.is_colliding():
		#var n := forward_ray.get_collision_normal()
		#var wall_dir := Vector3(n.x, 0, n.z).cross(Vector3.UP).normalized()
		#if wall_dir.dot(to_player) < 0.0:
			#wall_dir = -wall_dir
		#var target_yaw := atan2(-wall_dir.x, -wall_dir.z)
		#rotation.y = lerp_angle(rotation.y, target_yaw, delta * 15)
	#else:
		#look_at(player.global_position)
	
