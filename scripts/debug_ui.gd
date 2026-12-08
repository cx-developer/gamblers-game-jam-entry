extends Control


@onready var scrap_label: Label = $PanelContainer/VBoxContainer/ScrapLabel
@onready var power_label: Label = $PanelContainer/VBoxContainer/PowerLabel
@onready var health_label: Label = $PanelContainer/VBoxContainer/HealthLabel
@onready var weapon_label: Label = $PanelContainer/VBoxContainer/WeaponLabel


func _ready() -> void:
	update_values()
	GameState.values_changed.connect(update_values)


func update_values() -> void:
	scrap_label.text = "Scrap: " + str(GameState.get_scrap_amount())
	power_label.text = "Current Power: " + str(GameState.get_engine_power())
	health_label.text = "Current Health: " + str(GameState.get_health())
	#TODO Weapon label
