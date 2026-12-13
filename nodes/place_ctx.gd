class_name PlaceContext
extends Node3D

@export_category("Nodes")
@export var bullets:Node3D
@export var player:Player
@export var camera:Camera3D
@export var enemy_container : Node3D

var enemies : Array[PackedScene] = [
	preload("res://entities/swarmer.tscn"),
	preload("res://entities/charger.tscn"),
	preload("res://entities/mother.tscn")
]

var enemy_weight : Array[float] = [
	0.8,
	0.15,
	0.05
]

var passed_seconds : float

func _ready() -> void:
	for i in range(15):
		_on_enemy_spawn_timeout()

func _process(delta: float) -> void:
	passed_seconds += delta

func _on_enemy_spawn_timeout() -> void:
	var rng : RandomNumberGenerator = RandomNumberGenerator.new()
	var enemy : NewEnemy = enemies[rng.rand_weighted(enemy_weight)].instantiate()
	enemy_container.add_child(enemy)
	var dir : int = randi_range(0, 3)
	if dir == 0:
		enemy.global_position = Vector3(player.global_position.x + randi_range(50, 500), 1, player.global_position.z + randi_range(50, 500))
	elif dir == 1:
		enemy.global_position = Vector3(player.global_position.x + randi_range(-50, -500), 1, player.global_position.z + randi_range(-50, -500))
	elif dir == 2:
		enemy.global_position = Vector3(player.global_position.x + randi_range(50, 500), 1, player.global_position.z + randi_range(-50, -500))
	elif dir == 3:
		enemy.global_position = Vector3(player.global_position.x + randi_range(-50, -500), 1, player.global_position.z + randi_range(50, 500))
