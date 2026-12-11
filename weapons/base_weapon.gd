class_name BaseWeapon
extends Node3D

## Bullets spawn as a child of the container and spawn at the position of it
@export var bullet_container : Node3D
@export var head : Node3D
@export var bullet : PackedScene
@export var rotation_limit : Vector2i
## Cooldown after overheating
@export var cooldown_timer : Timer
## Firerate in seconds
@export var firerate_timer : Timer
## How many seconds the weapon takes to break from overheating.
@export_range(0, 20, 1) var max_heat : float

var bullets : Node3D
var player : Player

var shooting : bool = false

var heat : int:
	set(value):
		heat = value
		if heat >= max_heat:
			_overheat()

func _ready() -> void:
	cooldown_timer.connect("timeout", _on_cooldown_timeout)
	firerate_timer.connect("timeout", _on_firerate_timeout)
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	shooting = Input.is_action_pressed("shoot")
	var look_at_pos : Vector3 = Global.mouse_world_position
	look_at_pos.y = head.global_position.y
	head.look_at(look_at_pos, Vector3.UP)
	if rotation_limit:
		head.rotation.y = clampf(wrapf(head.rotation.y, -PI, PI), deg_to_rad(rotation_limit.x), deg_to_rad(rotation_limit.y))
	if !shooting:
		return
	heat += delta
	if firerate_timer.is_stopped():
		shoot()
	#if shooting:
		#return
	#_initiate_fire(delta)
	#firerate_timer.start()
	#await firerate_timer.timeout
	#if !shooting:
		#return
	#_initiate_fire(delta)

func _initiate_fire() -> void:
	var bullet_node : Bullet = bullet.instantiate() as Bullet
	bullets.add_child(bullet_node)
	bullet_node.global_position = bullet_container.global_position
	#head.add_child(bullet_node)
	#bullet_node.global_position = head.global_position
	await get_tree().physics_frame
	_fire(bullet_node, head.global_basis.z.normalized()*-1)

@warning_ignore("unused_parameter")
func _fire(bullet_node : Bullet, dir : Vector3) -> void:
	pass

func shoot() -> void:
	_initiate_fire()
	firerate_timer.start()

func _on_firerate_timeout() -> void:
	if !shooting:
		return
	_initiate_fire()
	firerate_timer.start()

func _overheat() -> void:
	cooldown_timer.start()
	set_process(false)

func _on_cooldown_timeout() -> void:
	heat = 0
	set_process(true)
