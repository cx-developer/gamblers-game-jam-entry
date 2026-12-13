class_name PlaceContext
extends Node3D

@export_category("Nodes")
@export var bullets:Node3D
@export var player:Player
@export var camera:Camera3D

var passed_seconds : float

func _process(delta: float) -> void:
	passed_seconds += delta
