extends CharacterBody3D

@export var speed : float = 20
@export var turn_speed : float = 10
@export var player : Player
@export var nav_agent : NavigationAgent3D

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
	
