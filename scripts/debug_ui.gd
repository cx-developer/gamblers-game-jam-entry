extends Control


var weapon_index_list: Dictionary[String, int]


@onready var scrap_label: Label = $PanelContainer/VBoxContainer/ScrapLabel
@onready var power_label: Label = $PanelContainer/VBoxContainer/PowerLabel
@onready var health_label: Label = $PanelContainer/VBoxContainer/HealthLabel
@onready var weapon_label: Label = $PanelContainer/VBoxContainer/WeaponLabel


func _ready() -> void:
	update_values()
	add_starting_weapons_to_list()
	GameState.values_changed.connect(update_values)
	GameState.weapon_added.connect(add_weapon_to_list)
	GameState.weapon_removed.connect(remove_weapon_from_list)


func update_values() -> void:
	scrap_label.text = "Scrap: " + str(GameState.get_scrap_amount())
	power_label.text = "Current Power: " + str(GameState.get_engine_power())
	health_label.text = "Current Health: " + str(GameState.get_health())


func add_weapon_to_list(weapon_id: String) -> void:
	var weapon_name: String = GameState.get_weapon_name(weapon_id)
	
	weapon_label.text = weapon_label.text + "\n- " + weapon_name + ", id " + weapon_id


func remove_weapon_from_list(weapon_id: String) -> void:
	var weapon_name: String = GameState.get_weapon_name(weapon_id)
	var text_lines: PackedStringArray = weapon_label.text.split("\n")
	
	for line in range(text_lines.size()):
		if text_lines[line] == "- " + weapon_name + ", id " + weapon_id:
			text_lines.remove_at(line)
			break
	
	weapon_label.text = "\n".join(text_lines)


func add_starting_weapons_to_list() -> void:
	var weapon_ids: Array[String]
	
	for key in GameState.owned_weapons.keys():
		if GameState.owned_weapons[key]:
			weapon_ids.append(key)
	
	for weapon_id in weapon_ids:
		add_weapon_to_list(weapon_id)
