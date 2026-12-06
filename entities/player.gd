extends VehicleBody3D

@export var steer : float = 0.7
@export var steering_speed:float = 1.5

var power : int


func _ready() -> void:
	power = GameState.get_engine_power()


func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("turn_right", "turn_left") * steer, delta * steering_speed)
	engine_force = Input.get_axis("move_back", "move_forward") * power
