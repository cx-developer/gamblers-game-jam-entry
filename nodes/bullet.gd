class_name Bullet
extends RigidBody3D

@export var speed:float = 1
@export_category("Nodes")
@export var hitbox:Hitbox
@export var self_destruction:Timer

func _ready() -> void:
	hitbox.hit.connect(_on_hit)
	self_destruction.timeout.connect(queue_free)

func _on_hit(hurtbox : Hurtbox) -> void:
	queue_free()

func fire(dir:Vector3) -> void:
	dir = dir.normalized()
	dir.y = 0
	apply_impulse(speed * dir)
