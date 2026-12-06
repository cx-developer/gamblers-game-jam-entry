extends Node


var scrap: int = 0 # Scrap is the currency used to buy upgrades
var engine_power: int = 4000
var player_health: int = 100


# Scrap functions

func add_scrap(amount: int) -> void:
	scrap += amount


func subtract_scrap(amount: int) -> void:
	scrap -= amount


func set_scrap_amount(value: int) -> void:
	scrap = value


func get_scrap_amount() -> int:
	return scrap


# Engine power functions

func add_engine_power(amount: int) -> void:
	engine_power += amount


func subtract_engine_power(amount: int) -> void:
	engine_power -= amount


func set_engine_power(value: int) -> void:
	engine_power = value


func get_engine_power() -> int:
	return engine_power


# Player health functions

func add_health(amount: int) -> void:
	player_health += amount


func subtract_health(amount: int) -> void:
	player_health -= amount


func set_health(value: int) -> void:
	player_health = value


func get_health() -> int:
	return player_health
