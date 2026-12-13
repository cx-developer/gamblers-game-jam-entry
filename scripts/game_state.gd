extends Node

signal values_changed
signal weapon_added(weapon_id: String)
signal weapon_removed(weapon_id: String)
signal ovedrive_about_to_end

# These are the default values used when the game starts

var scrap: int = 500 # Scrap is the currency used to buy upgrades

const min_engine_power: int = 6000
const max_engine_power: int = 8000
var engine_power: int = min_engine_power

const ovedrive_engine_power_addition:int = 6000 * 2

var min_player_health: int = 100
var max_player_health: int = 500
var player_health: int = 100

const enemy_kill_count_to_overdrive:int = 20
var current_enemy_kill_count_to_overdrive:int = 0
var overdrive:bool = false
## (with overdrive_about_to_end_duration)
const overdrive_duration:float = 11
## (part of overdrive_duration)
const overdrive_about_to_end_duration:float = 2

var min_weapon_count: int = 1
var max_weapon_count: int = 5
var owned_weapons_count: int = 1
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

var weapon_names: Dictionary[String, String] = {
	"weapon1": "Pistol",
	"weapon2": "Grenade launcher",
	"weapon3": "Heavy machine gun",
	"weapon4": "Incendiary weapon",
	"weapon5": "Rocket launcher",
	"weapon6": "Shotgun",
	"weapon7": "Sniper rifle",
	"weapon8": "Submachine gun",
	"weapon9": "Tar gun",
	"weapon10": "Tow harpoon",
	"weapon11": "Energy Weapon" #TODO Replace with weapon name when it gets added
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
	return engine_power if not overdrive else engine_power + ovedrive_engine_power_addition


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


func get_weapon_name(weapon_id: String) -> String:
	return weapon_names.get(weapon_id)


func add_weapon(weapon_id: String) -> void:
	if get_weapon_ownership(weapon_id):
		return
	
	owned_weapons.set(weapon_id, true)
	owned_weapons_count += 1
	emit_signal("weapon_added", weapon_id)


func remove_weapon(weapon_id: String) -> void:
	if !get_weapon_ownership(weapon_id):
		return
	
	owned_weapons.set(weapon_id, false)
	owned_weapons_count -= 1
	emit_signal("weapon_removed", weapon_id)


# Enemy Functions

func enemy_killed() -> void:
	current_enemy_kill_count_to_overdrive += 1
	if current_enemy_kill_count_to_overdrive >= enemy_kill_count_to_overdrive:
		overdrive = true
		get_tree().create_timer(overdrive_duration - overdrive_about_to_end_duration).timeout.connect(func():
			ovedrive_about_to_end.emit()
			await get_tree().create_timer(overdrive_about_to_end_duration).timeout
			overdrive = false
			current_enemy_kill_count_to_overdrive = 0
			values_changed.emit()
			return
		)
	
	values_changed.emit()
