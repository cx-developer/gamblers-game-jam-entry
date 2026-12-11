class_name Bullet
extends RigidBody3D

@export var speed:float = 1
@export_category("Nodes")
@export var hitbox:Hitbox
@export var self_destruction:Timer

func _ready() -> void:
	hitbox.hit.connect(queue_free)
	self_destruction.timeout.connect(queue_free)

func fire(dir:Vector3) -> void:
	dir = dir.normalized()
	dir.y = 0
	apply_impulse(speed * dir)

func _process(delta: float) -> void:
	print(global_position)
