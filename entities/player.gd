extends VehicleBody3D


@export var steer : float = 0.7
@export var steering_speed:float = 1.5

var power : int
var health: int
var can_interact: bool = false
var current_interactable: Interactable

@onready var prompt_ui: Control = $CanvasLayer/PromptUI
@onready var prompt_label: Label = $CanvasLayer/PromptUI/PanelContainer/VBoxContainer/PromptLabel
@onready var shop_ui: Control = $CanvasLayer/ShopUI


func _ready() -> void:
	update_values()
	GameState.values_changed.connect(update_values)


func _unhandled_key_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact"):
		if !can_interact:
			return
		
		current_interactable.interact(shop_ui)


func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("turn_right", "turn_left") * steer, delta * steering_speed)
	engine_force = Input.get_axis("move_back", "move_forward") * power
	#print(linear_velocity)


func update_values() -> void:
	power = GameState.get_engine_power()
	health = GameState.get_health()


func _on_interact_area_3d_area_entered(area: Interactable) -> void:
	if area is Interactable:
		current_interactable = area
		
		prompt_label.text = area.prompt_message
		prompt_ui.visible = true
		can_interact = true


func _on_interact_area_3d_area_exited(area: Interactable) -> void:
	if area is Interactable:
		prompt_ui.visible = false
		shop_ui.visible = false
		can_interact = false
		
		current_interactable = null
