class_name NewEnemy extends CharacterBody3D

@export var speed : float = 20
@export var turn_speed : float = 10
@export var firerate : Timer
@export var player : Player
@export var nav_agent : NavigationAgent3D
@export var bullet : PackedScene
@export var anim_player : AnimationPlayer

var target_dir : Vector3

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func hurt(hurtbox : Hurtbox) -> void:
	#print("health: ", hurtbox.health)
	anim_player.play("hurt")
	if hurtbox.health <= 0.1:
		set_physics_process(false)
		anim_player.play("death")
		await anim_player.animation_finished
		if has_node("Charger"):
			GameState.add_scrap(5)
		elif has_node("Swarmer"):
			GameState.add_scrap(1)
		elif has_node("Mother"):
			GameState.add_scrap(10)
		queue_free()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	nav_agent.target_position = player.global_position
	target_dir = nav_agent.get_next_path_position()
	look_at(player.global_position)
	#print(nav_agent.distance_to_target())
	
	velocity = (target_dir - global_position).normalized() * speed
	
	if velocity != Vector3.ZERO:
		anim_player.play("run")
	else:
		anim_player.stop()
	
	if Global.is_in_range(nav_agent.distance_to_target(), 15, 45):
		if firerate.is_stopped():
			_shoot()
			firerate.start()
	
	if nav_agent.distance_to_target() > 30.:
		move_and_slide()

func _shoot() -> void:
	var bullet_node : Bullet = bullet.instantiate()
	add_child(bullet_node)
	bullet_node.global_position = global_position
	#print("added")
	bullet_node.fire((nav_agent.target_position - global_position).normalized())
	anim_player.play("web_shoot")
	#print(bullet_node.global_position)
