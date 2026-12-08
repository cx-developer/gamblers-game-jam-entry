extends Node

signal values_changed
signal weapon_added(weapon_id: String)
signal weapon_removed(weapon_id: String)


# These are the default values used when the game starts

var scrap: int = 500 # Scrap is the currency used to buy upgrades
var engine_power: int = 4000
var player_health: int = 100

var owned_weapons: Dictionary[String, bool] = {
	"weapon1": true,
	"weapon2": false,
	"weapon3": false,
	"weapon4": false,
	"weapon5": false,
	"weapon6": false,
	"weapon7": false,
	"weapon8": false,
	"weapon9": false,
	"weapon10": false,
	"weapon11": false
}


# Scrap functions

func add_scrap(amount: int) -> void:
	scrap += amount
	emit_signal("values_changed")


func subtract_scrap(amount: int) -> void:
	scrap -= amount
	emit_signal("values_changed")


func set_scrap_amount(value: int) -> void:
	scrap = value
	emit_signal("values_changed")


func get_scrap_amount() -> int:
	return scrap


# Engine power functions

func add_engine_power(amount: int) -> void:
	engine_power += amount
	emit_signal("values_changed")


func subtract_engine_power(amount: int) -> void:
	engine_power -= amount
	emit_signal("values_changed")


func set_engine_power(value: int) -> void:
	engine_power = value
	emit_signal("values_changed")


func get_engine_power() -> int:
	return engine_power


# Player health functions

func add_health(amount: int) -> void:
	player_health += amount
	emit_signal("values_changed")


func subtract_health(amount: int) -> void:
	player_health -= amount
	emit_signal("values_changed")


func set_health(value: int) -> void:
	player_health = value
	emit_signal("values_changed")


func get_health() -> int:
	return player_health


# Weapon functions

func get_weapon_ownership(weapon_id: String) -> bool:
	return owned_weapons.get(weapon_id)


func add_weapon(weapon_id: String) -> void:
	if get_weapon_ownership(weapon_id):
		return
	
	owned_weapons.set(weapon_id, true)
	emit_signal("weapon_added", weapon_id)


func remove_weapon(weapon_id: String) -> void:
	if !get_weapon_ownership(weapon_id):
		return
	
	owned_weapons.set(weapon_id, false)
	emit_signal("weapon_removed", weapon_id)
